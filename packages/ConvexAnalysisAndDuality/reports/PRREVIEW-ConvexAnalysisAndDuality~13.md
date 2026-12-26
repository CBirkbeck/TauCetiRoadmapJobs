# Review of ConvexAnalysisAndDuality (pull request #8982 at 29bf8e5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 119 changed lines since `aae12c3`. Accepted, with no finding: the two sections added at the end of Layer 1, §1.5 (Fourier–Motzkin elimination along a finite-dimensional factor, with images, sums and the affine form) and §1.6 (the pieces of a closed convex set with interior cut by finitely many nonconstant affine functions), are true as stated. Both routes were rederived, every Check recomputed, the elaborated Lean types compared with the prose, and the consumer's uses in ActivationOfProjectedProductsPartII 3.10 and 3.11(a) checked against the hypotheses; neither statement is in the pinned libraries or in another roadmap. There are three small corrections (one on untouched text) and one format note, none blocking; nothing is left for a human to decide.

## C01 — Two other open pull requests also add a §1.5 to this roadmap

#8496 and #8975 each add a §1.5 "Alternatives for convex sets" at the same place in this README, a different statement, and both conflict with this pull request in `README.md` and `Suggested.lean`. The second to merge renumbers its addition and its citations. The description already says so and gives the order (this pull request last, its sections becoming §§1.6 and 1.7); the citations to follow are those of ActivationOfProjectedProductsPartII 3.10, 3.11, its Layer 3 Dependencies paragraph, its consumer and supplier-contract entries, and the docstring of `polyhedralCone_sandwich`.

## C02 — The closedness of P in §1.6 is not needed, so the supplier states less than it could

A consumer whose convex region is not closed (an open cell, a half-open sector) would have to pass to the closure before using §1.6, although the conclusion holds as it stands. The interior formula never uses closedness. For the cover: the union of the pieces with nonempty interior is P intersected with a finite union of closed sets; that union contains the interior of P minus the hyperplanes, whose closure contains P, because Mathlib's `Convex.closure_interior_eq_closure_of_nonempty_interior` (in `Mathlib/Analysis/Convex/Topology.lean`) assumes only convexity and nonempty interior. Instance: P = (−1, 1), g(x) = x gives the pieces (−1, 0] and [0, 1), with interiors (−1, 0) and (0, 1), covering P. If the general form is wanted, `IsClosed P` would leave the statement (and `hPc` the Lean), and the route would say "closed in P" where it says "closed". Keeping closedness is equally possible.

## C03 — Untouched text: README §§1.3 and 1.4, the opening's list of what the libraries lack (lines 7 and 43), and the matching statements of `Suggested.lean`: the pinned Tau Ceti now proves both headlines of 1.3 and Farkas' lemma of 1.4

The opening says neither library has "the Minkowski–Weyl theorem for polyhedra, and Farkas' lemma", and implementers are pointed at targets that are proved. At the Tau Ceti pin, `TauCeti.isConvexPolyhedron_iff_convexHull_add_hull` and `TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull` (`TauCeti/Analysis/Convex/Polyhedron/MinkowskiWeyl.lean`) give 1.3, and `Matrix.exists_nonneg_mulVec_eq_iff` (`TauCeti/Geometry/Convex/Cone/Farkas.lean`) gives 1.4. For a separate pull request: the statements stay, each item gains an `*In Tau Ceti:*` line naming these declarations, the `sorry` restatements leave `Suggested.lean`, and the two items leave the opening's list.

## N01 — "Convex body" in the title of §1.6 usually means a compact set

The statement assumes only a closed convex set with nonempty interior, so half-spaces and the whole space are allowed (the route uses P = V). "Cuts of a convex set with interior by hyperplanes" would match the hypotheses; the id and the statement need no change.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.5 headline `exists_nonneg_combination_projection_eq` | n = 0; B = 0; A = B = ℝ with F₁ = y − x, F₂ = −y | n = 0: both sides A (r = 0); B = 0: G = F; ℝ: projection [0, ∞), G = F₁ + F₂ = −x, zero on {0} × ℝ | holds | none |
| 1.5 headline, A infinite-dimensional | A = ℝ^ℕ, B = ℝ, F₁ = y − x₀, F₂ = x₁ − y | projection {x₁ ≤ x₀}; G = F₁ + F₂ = x₁ − x₀, coefficients (1, 1) | holds | none |
| 1.5 route, pair resultant | aᵢ = Fᵢ(0, b) < 0 < aⱼ | at (0, b): aⱼaᵢ − aᵢaⱼ = 0; coefficients aⱼ > 0, −aᵢ > 0; lower ≤ upper ⇔ (aⱼFᵢ − aᵢFⱼ)(z) ≤ 0 | holds | none |
| 1.5 route, two nonnegative eliminations | along b, then −b, via `TauCeti.exists_nonneg_mul_le_iff` with dᵢ = −Fᵢ(z) | step 1 keeps aᵢ ≥ 0 rows and pairs; step 2: values −aᵢ ≤ 0 and 0, keeps aᵢ = 0 rows and pairs, no new pair | equals free elimination | none |
| 1.5 images and sums | L(u, v) = u − v on the quadrant; quadrant + line {(t, −t)} | image ℝ (no row survives); sum {u + v ≥ 0} | holds | none |
| 1.5 affine form | y ≤ x, −y ≤ −1; A = B = 0, F = 0, b = −1 | {x ≥ 1}, pair (F₁ + F₂, b₁ + b₂) = (−x, −1); infeasible: pair (0, −1), 0 ≤ −1 false, ∅ | holds | none |
| 1.5 Checks | as stated | [0, ∞); resultant −x with coefficients 1, 1; zero-slope rows alone: none, giving ℝ ≠ [0, ∞) | true; control separates | none |
| 1.6 interior formula | P = [−1, 1], g = x; g₁ = g₂ = x; m = 0 | [−1, 0], [0, 1] with interiors (−1, 0), (0, 1); mixed-sign piece {0}: interior ∅ = strict set ∅; m = 0: interior P | holds | none |
| 1.6 cover | P = [−1, 1], g = x − 5; g₁ = g₂ = x | pieces P and ∅, union P; pieces [−1, 0], [0, 1], {0}, {0}: those with interior cover P | holds | none |
| 1.6 without `IsClosed P` | P = (−1, 1), g = x | pieces (−1, 0], [0, 1); `interior_Ioc` gives (−1, 0); union P | holds | C02 |
| 1.6 second bullet | P = [−1, 1]², g = x₁ | interiors (−1, 0) × (−1, 1) and (0, 1) × (−1, 1) disjoint; each piece: four rows of P and one of g | holds | none |
| 1.6 Checks | as stated | [−1, 0], [0, 1] meet at 0; x − 5: P, ∅; g = 0: both pieces P, formula gives ∅ ≠ (−1, 1) | true; control refutes | none |
| Lean 1.5 against README | elaborated type | `Module.Dual ℝ (A × B)`, `[FiniteDimensional ℝ B]`, no topology on A, `0 ≤ μ`, `G j (0, y) = 0`, set equality | same generality | none |
| Lean 1.6 against README | elaborated type | i ∈ S ⇔ εᵢ = −1 ⇔ 0 ≤ gᵢ; `(g i).linear ≠ 0` ⇔ nonconstant; closed, convex, interior nonempty, finite-dimensional | same generality | none |
| 1.3, 1.4 against pinned Tau Ceti | declarations opened | the three declarations of C03 exist at the pin | realised | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | no roadmap (Mathlib `Module.finBasis`; Tau Ceti `TauCeti.exists_nonneg_mul_le_iff`) | yes, at the pins | yes | scalar step over any linearly ordered field, finite index |
| 1.6 | no roadmap (Mathlib `Convex.closure_interior_eq_closure_of_nonempty_interior`; Tau Ceti `TauCeti.IsConvexPolyhedron`) | yes, at the pins | yes | the Mathlib lemma needs no closedness |
| ActivationOfProjectedProductsPartII 3.10 | ConvexAnalysisAndDuality §1.5 | yes, this head | yes | continuity of the Gⱼ is §1.5's own sentence |
| ActivationOfProjectedProductsPartII 3.11 | ConvexAnalysisAndDuality §1.6 | yes, this head | yes | m = 1; disjoint interiors from the second bullet |

- Earlier review (same head): it had no finding. Its remark on the description (the added sections were not named) is repaired: the description now reads "gains two sections at the end of its Layer 1, §1.5 (Fourier–Motzkin elimination) and §1.6 (cuts of a convex body by hyperplanes)". Its other three remarks stand as C01–C03.
- Source locators: the change adds none. Of the seeded sample only 1.6 lies in changed text, and it carries no locator (its statement is derived in its route from the two declarations of its needs line); the other fourteen sampled targets are untouched and unaffected.
- Library declarations opened at the pins (14): Tau Ceti `TauCeti.exists_nonneg_mul_le_iff` (`Analysis/Convex/FourierMotzkin.lean`), `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron.sweep` (`Analysis/Convex/Polyhedron/Projection.lean`), `TauCeti.IsConvexPolyhedron` (`Polyhedron/Basic.lean`), `signCell`, `isOpen_signCell`, `closure_signCell`, `signCell_disjoint`, `iUnion_signCell` (`Polyhedron/SignCell/Basic.lean`), `PointedCone.fg_iff_dualFG` (`Geometry/Convex/Cone/MinkowskiWeyl.lean`); Mathlib `Module.finBasis`, `Submodule.FG.map`, `Convex.closure_interior_eq_closure_of_nonempty_interior`.
- Duplication by object: Tau Ceti has only the one-parameter elimination; nothing at the pins eliminates a finite-dimensional factor with explicit nonnegative combinations, and the sign cells are for the whole space only. TensorProductCombinatorics §1.3 (main) asks for a rational adapter for its own polyhedra; no roadmap, on main or open, states either section.
- Placement: both sections follow 1.4's Checks and precede Layer 1's Examples, as `###` headings like 1.4, with the next free ids; 119 insertions, 0 deletions; no list line, record line, comment, link or hidden character added; `metadata.toml` unchanged (`core = true`); no fingerprint change.
- Elaboration: `Suggested.lean` elaborates with 50 `sorry` warnings and no other diagnostic. One-tactic probe on a copy of the two statements: `simp`, `rfl`, `aesop` close neither new theorem (and `exact?` not the first).
- Automatic checks: all passed. Dependency check: `depcheck: 159 roadmaps, 835 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against aae12c333e2d (CYCLE, UNRESOLVED and HELD block)`. No supplier gap. Outside the folder the pull request changes only the three files of its own new roadmap ActivationOfProjectedProductsPartII.
- Filed text: none found.

Downstream use: ActivationOfProjectedProductsPartII 3.10(a), projection of a polyhedral cone along a finite-dimensional factor, 4 clauses: linear forms on A × B → §1.5 headline; finitely many nonnegative combinations → §1.5 headline; continuity of the Gⱼ → §1.5's continuity sentence; sweep along a → §1.5 with B = ℝ.

Downstream use: ActivationOfProjectedProductsPartII 3.11(a), splitting a sector K by f, 4 clauses: K closed convex with interior → consumer's sectors; g₁ = f∘dir affine nonconstant → §1.6 hypothesis; pieces with interior cover K → §1.6 headline; disjoint interiors → §1.6 second bullet.

Overlap check: read VariationalAnalysisAndMetricRegularity, DescentSplittingAndPathFollowingMethods and NonlinearProgrammingOptimality on main and searched the open roadmaps by object (IntegerHullsAndChvatalGomoryCuts, TensorProductCombinatorics, ScatteringDiagrams, LatticePointEnumeration); the general real elimination and the cut of a convex set are owned here; the §1.5 of #8496 and #8975 is a different statement (C01); nothing shared.

Source independence: changed passages only: 11 passages (five of §1.5, four of §1.6, two docstrings) compared with 3 texts (the Tau Ceti files `Analysis/Convex/FourierMotzkin.lean`, `Polyhedron/Projection.lean`, `Polyhedron/SignCell/Basic.lean`); none shared. The change adds no locator, so the largest share is unchanged; contents not compared, since no layer is added, removed or reordered.

Research link: the roadmap is the convex duality theory of Rockafellar–Wets (1998) and Boyd–Vandenberghe (2004) on which convex optimisation rests; the added §1.5 is the elimination behind the Minkowski–Weyl theorem (Ziegler 1995, Lecture 1) that 1.3 uses, and §1.6 the cut that ActivationOfProjectedProductsPartII 3.11 uses; README opening and References, consumer README.

Scope: mainstream mathematics — convex analysis and duality: Rockafellar–Wets, Springer Grundlehren 317 (1998), and Boyd–Vandenberghe, Cambridge University Press (2004, publisher confirmed on the authors' page); the additions are textbook Fourier–Motzkin elimination (Ziegler, Springer GTM 152, 1995, publisher page unavailable) and elementary convex geometry; no cited author is the pull request's author.

## Not verifiable

- Ziegler, *Lectures on Polytopes*, Lecture 1 (Fourier–Motzkin elimination): no legal copy was read. The added sections cite no locator in it and are derived in their routes, so no stated result rests on it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
