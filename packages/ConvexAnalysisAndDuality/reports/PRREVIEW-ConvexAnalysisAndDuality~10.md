# Review of ConvexAnalysisAndDuality (pull request #8982 at 29bf8e5)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 119 changed lines since `aae12c3`. Accepted, with no finding: the two supplier additions at the end of Layer 1 are true as stated. They are §1.5, Fourier–Motzkin elimination along a finite-dimensional factor with images, sums and the affine form, and §1.6, the pieces of a convex set with interior cut by finitely many nonconstant affine functions. Both proof routes were rederived and every Check recomputed; the elaborated Lean types match the prose; the consumer's uses in ActivationOfProjectedProductsPartII 3.10 and 3.11(a) are covered by the hypotheses; and neither statement is already in the pinned libraries or in another roadmap. There are four small corrections (one of them on untouched text) and no format note, none blocking; nothing is left for a human to decide.

## C01 — The description does not say which sections the pull request adds to ConvexAnalysisAndDuality

A reader of the description learns that the pull request revises ConvexAnalysisAndDuality, but not that it adds two headline theorems to it. The only sentence on it reads "Supplier additions: `TauCetiRoadmap/ConvexAnalysisAndDuality` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)", and neither the title nor the summary block names the sections. Something like this would be right: "Supplier additions to ConvexAnalysisAndDuality, at the end of its Layer 1: §1.5 Fourier–Motzkin elimination (`exists_nonneg_combination_projection_eq`) and §1.6 Cuts of a convex body by hyperplanes (`interior_cut_eq_and_iUnion_cut_eq`); nothing else in that folder changes."

## C02 — Two other open pull requests also add a §1.5 to this roadmap

#8496 and #8975 each add a §1.5 to this README, titled "Alternatives for convex sets", a different statement; both conflict with this pull request in the README. The second to merge renumbers its addition and its citations. If this pull request merges after them, that means §1.5 and §1.6 here, and their citations in ActivationOfProjectedProductsPartII (3.10, 3.11, its Dependencies paragraph and its supplier contracts).

## C03 — The closedness of P in §1.6 is not needed, so the supplier states less than it could

A consumer with a convex region that is not closed (a half-open sector, an open cell) would have to close it before using §1.6, although the conclusion holds as it is. The interior formula never uses closedness. For the cover: the union of the pieces with nonempty interior is the intersection of P with a finite union of closed sets, and it contains the interior of P minus the hyperplanes. That set is dense in P, since `Convex.closure_interior_eq_closure_of_nonempty_interior` (Mathlib, `Analysis/Convex/Topology.lean`) gives `P ⊆ closure (interior P)` without closedness. So the closed union contains P. For example, P = (−1, 1) with g(x) = x gives the pieces (−1, 0] and [0, 1), with interiors (−1, 0) and (0, 1), and their union is P. If the author wants the general form, dropping `IsClosed P` from the statement (and `hPc` from the Lean) and saying in the route "relatively closed in P" instead of "closed" would give it. Keeping closedness as part of "convex body" is equally possible.

## C04 — Untouched text: README §§1.3 and 1.4, the opening paragraph on what the libraries lack, and the matching statements of `Suggested.lean`: the pinned Tau Ceti now proves both headlines of 1.3 and Farkas' lemma of 1.4

A reader is told that neither library has "the Minkowski–Weyl theorem for polyhedra, Farkas' lemma", and implementers are pointed at two targets that are already proved. At the Tau Ceti pin, `TauCeti.isConvexPolyhedron_iff_convexHull_add_hull` (in `TauCeti/Analysis/Convex/Polyhedron/MinkowskiWeyl.lean`, for finite-dimensional real topological vector spaces) and `TauCeti.isConvexPolyhedron_and_isBounded_iff_convexHull` (same file, normed spaces) give both conjuncts of 1.3. `Matrix.exists_nonneg_mulVec_eq_iff` (in `TauCeti/Geometry/Convex/Cone/Farkas.lean`, over any linearly ordered field) gives 1.4 with the same locators. In a separate pull request, the statements would stay as they are, each item would gain an `*In Tau Ceti:*` line naming those declarations, the two `sorry` restatements would leave `Suggested.lean` as the record rules ask, and the two items would leave the opening's list of what neither library has.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.5 headline `exists_nonneg_combination_projection_eq` | n = 0; B = 0; A = ℝ, B = ℝ², 0 ≤ y₂ ≤ y₁ ≤ x | n = 0: both sides A, r = 0; B = 0: G = F; ℝ²: rows −y₂, y₂ − x, then −x = F₁+F₂+F₃; both sides {x ≥ 0} | holds | none |
| 1.5 headline, A of infinite dimension | A = ℝ^ℕ, B = ℝ, F₁ = y − x₀, F₂ = x₁ − y | projection {x₁ ≤ x₀}; G = F₁ + F₂ = x₁ − x₀, coefficients (1, 1), zero on {0} × ℝ | holds | none |
| 1.5 route, pair resultant | aᵢ = Fᵢ(0, b) < 0 < aⱼ | aⱼFᵢ − aᵢFⱼ at (0, b): aⱼaᵢ − aᵢaⱼ = 0; lower bound ≤ upper bound ⇔ aⱼFᵢ(z) − aᵢFⱼ(z) ≤ 0 | holds | none |
| 1.5 route, two nonnegative eliminations via `TauCeti.exists_nonneg_mul_le_iff` | along b, then −b | after step 1 no row is positive at (0, −b); step 2 keeps aᵢ = 0 rows and pairs, equal to the free elimination | holds | none |
| 1.5 images and sums | L(u, v) = u − v on the quadrant; quadrant + line {(t, −t)} | image ℝ (no forms); sum {u + v ≥ 0}: (a, b) = (a+b, 0) + (−b, b) | holds | none |
| 1.5 affine form | A = B = ℝ, y ≤ x, −y ≤ −1; A = B = 0, F = 0, b = −1 | projection {x ≥ 1} = {−x ≤ −1}, pair (F₁+F₂, b₁+b₂); infeasible: (0, −1) gives ∅ | holds | none |
| 1.5 Checks | as stated | {x : ∃ y, 0 ≤ y ≤ x} = [0, ∞); F₁ + F₂ = −x; zero-coefficient rows: none, giving ℝ | true; control separates | none |
| 1.6 interior formula | P = [−1, 1], g₁ = x, g₂ = x − 1/2; g₁ = g₂ = x | pieces [−1,0], [0,1/2], ∅, [1/2,1]; interiors equal the strict sets; repeated: piece {0}, interior ∅ = strict set ∅ | holds | none |
| 1.6 cover | same; P = V = ℝ², g = x₁, x₂ | union of pieces with interior is [−1, 1]; closed quadrants cover ℝ², as `TauCeti.Convex.closure_signCell`, `iUnion_signCell` give | holds | none |
| 1.6 without `IsClosed P` | P = (−1, 1), g = x | interior of (−1, 0] is (−1, 0) (checked in Lean); pieces (−1, 0], [0, 1) cover P | holds | C03 |
| 1.6 second bullet | P = [−1, 1]², g = x₁ | interiors (−1,0)×(−1,1), (0,1)×(−1,1) disjoint; each piece cut by five continuous affine rows | holds | none |
| 1.6 Checks | as stated | [−1, 0], [0, 1]; x − 5: P and ∅; g = 0: both pieces P, formula gives ∅ ≠ (−1, 1) | true; control refutes formula | none |
| Lean 1.5 against README | elaborated type | `Module.Dual ℝ (A × B)`, `[FiniteDimensional ℝ B]`, `0 ≤ μ` pointwise, vanishing on `(0, y)`, set equality | same generality | none |
| Lean 1.6 against README | elaborated type | i ∈ S ⇔ εᵢ = −1 ⇔ 0 ≤ gᵢ; `(g i).linear ≠ 0` ⇔ nonconstant; closed, convex, interior nonempty | same generality | none |
| Consumer 3.11(a) via §1.6 | K = [−1, 1], f = m₁; f = m₁ − 2m_∗ | g₁(s) = s: pieces [−1,0], [0,1] with interior, a split; g₁ = s − 2: piece ε = −1 empty, "all" | covered | none |
| 1.3, 1.4 against pinned Tau Ceti | declarations at the pin | `TauCeti.isConvexPolyhedron_iff_convexHull_add_hull`, `…_and_isBounded_iff_convexHull`, `Matrix.exists_nonneg_mulVec_eq_iff` cover both statements | realised | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.5 | no roadmap (Mathlib `Module.finBasis`, Tau Ceti `TauCeti.exists_nonneg_mul_le_iff`) | yes, at the pins | yes | scalar step over a linearly ordered field |
| 1.6 | no roadmap (Mathlib `Convex.closure_interior_eq_closure_of_nonempty_interior`, Tau Ceti `TauCeti.IsConvexPolyhedron`) | yes, at the pins | yes | lemma needs no closedness |
| ActivationOfProjectedProductsPartII 3.10 | ConvexAnalysisAndDuality §1.5 | yes, this head | yes | continuity of the Gⱼ is §1.5's own sentence |
| ActivationOfProjectedProductsPartII 3.11 | ConvexAnalysisAndDuality §1.6 | yes, this head | yes | sectors are compact polyhedral with interior; m = 1 |

- Locators: the change adds none. None of the fifteen sampled targets (1.3, 2.1, 2.3–2.5, 3.1, 3.5, 4.2, 4.4, 4.6, 5.1–5.4, 6.2) lies in changed or affected text.
- Library declarations opened at the pins: Tau Ceti `TauCeti.exists_nonneg_mul_le_iff` (`Analysis/Convex/FourierMotzkin.lean:74`), `TauCeti.exists_nonneg_affine_le_iff`, `TauCeti.setOf_exists_nonneg_add_smul_forall_le_eq`, `TauCeti.IsConvexPolyhedron.sweep` (`Analysis/Convex/Polyhedron/Projection.lean:82, 129, 143`), `TauCeti.IsConvexPolyhedron` (`Polyhedron/Basic.lean:63`), `TauCeti.Convex.signCell`, `isOpen_signCell`, `closure_signCell`, `signCell_disjoint`, `iUnion_signCell` (`Polyhedron/SignCell/Basic.lean:37, 133, 189, 204, 211`), `PointedCone.fg_iff_dualFG` (`Geometry/Convex/Cone/MinkowskiWeyl.lean:59`); Mathlib `Module.finBasis` (`LinearAlgebra/Dimension/Free.lean:343`), `Submodule.FG.map` (`RingTheory/Finiteness/Basic.lean:89`), `Convex.closure_interior_eq_closure_of_nonempty_interior` (`Analysis/Convex/Topology.lean:280`).
- Duplication by object: no multi-dimensional elimination with explicit nonnegative combinations in Mathlib (only the `linarith` oracle) or Tau Ceti (one parameter only); no cut of a general convex set (Tau Ceti's sign cells are on the whole space); openai/math `ANG/Polyhedron.lean` at 25d68c0 has `PolyCone.proj` stating only polyhedrality, so no Lean statement is reused.
- Placement: both sections are appended after 1.4's Checks and before Layer 1's Examples, as `###` headings like 1.4. Ids 1.5 and 1.6 are the next free ones on main, which names neither. No old line changed; no list line added; no record line; no hidden character, comment or link in the added lines; no fingerprint change; `metadata.toml` unchanged (`core = true`).
- Elaboration: `Suggested.lean` elaborates with 50 `sorry` warnings and no other diagnostic; the new theorems (lines 758 and 772) are stated outside any section with every binder explicit. Their elaborated types were compared with the README. One-tactic probe: `simp` and `aesop` close neither.
- Dependency check: `depcheck: 134 roadmaps, 651 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against aae12c333e2d (CYCLE, UNRESOLVED and HELD block)`. Supplier-gap check: no gap. The worker's checks all passed. My own run of the gate on this folder alone flagged only the three files of ActivationOfProjectedProductsPartII as outside the folder; they are the pull request's own new roadmap.
- Cross-roadmap citations resolved: ActivationOfProjectedProductsPartII 3.10, 3.11, its Dependencies paragraph and its two supplier-contract entries for §1.5 and §1.6 against this head; TensorProductCombinatorics §1.3 and ScatteringDiagrams §1.1 read on main; the §1.5 of #8496 and #8975 read at their heads.
- Filed text: none found.

Downstream use: ActivationOfProjectedProductsPartII 3.10(a), projection of a polyhedral cone of A × B (A normed, B finite-dimensional), 4 clauses: linear forms on A × B → §1.5 headline; finitely many forms → §1.5 headline; continuity of x ↦ Gⱼ(x, 0) → §1.5's continuity sentence; sweep along a → §1.5 with B = ℝ.

Downstream use: ActivationOfProjectedProductsPartII 3.10(e), the bad cone and its separating form, 3 clauses: projection along (p, q) ∈ V × V → §1.5 headline; (0, −1) outside gives some Gⱼ(0, −1) > 0 → finitely many forms of §1.5; f(m) ≤ h on bad → linearity of Gⱼ.

Downstream use: ActivationOfProjectedProductsPartII 3.11(a), splits of a sector, 4 clauses: K closed convex with interior in ℝ^ι → consumer's sector convention; g₁ = f∘dir affine and nonconstant → §1.6 hypothesis; pieces with interior cover K → §1.6 headline; disjoint interiors → §1.6 second bullet.

Overlap check: read VariationalAnalysisAndMetricRegularity, DescentSplittingAndPathFollowingMethods and NonlinearProgrammingOptimality on main, and searched the open IntegerHullsAndChvatalGomoryCuts and the roadmaps of #6810 by object. TensorProductCombinatorics §1.3 (main) asks for Fourier–Motzkin projection only as a rational adapter for its own polyhedra, so the general real elimination over an arbitrary factor A is owned here, in the layer of convex sets and cones. ScatteringDiagrams §1.1 owns cone Minkowski–Weyl and the sign-cell subdivision of polyhedra; §1.5 mentions the former only as Tau Ceti's declaration and restates neither. The §1.5 of #8496 and #8975 is a different statement (C02). Nothing else is shared.

Source independence: changed passages only: 11 passages (five parts of §1.5, four of §1.6, the two docstrings) compared with 4 texts (the module docstrings of Tau Ceti's `FourierMotzkin.lean`, `Polyhedron/Projection.lean` and `Polyhedron/SignCell/Basic.lean`; openai/math `ANG/Polyhedron.lean` at 25d68c0); none shared. The change adds no locator, so the largest share is unchanged. Contents were not compared, since no layer is added, removed or reordered.

Research link: the roadmap is the convex duality theory of Rockafellar–Wets (1998) and Boyd–Vandenberghe (2004) on which convex optimisation rests; the added §1.5 is the elimination behind the Minkowski–Weyl theorem (Ziegler 1995, Lecture 1) that 1.3 uses, and §1.6 the cut that ActivationOfProjectedProductsPartII 3.11 uses; README opening and References, consumer README.

Scope: mainstream mathematics — convex analysis and duality: Rockafellar–Wets, Springer Grundlehren 317 (1998), and Boyd–Vandenberghe, Cambridge University Press (2004, publisher confirmed on the authors' page); the additions are textbook Fourier–Motzkin elimination (Ziegler, Springer GTM 152, 1995, publisher page unavailable) and elementary convex geometry; no cited author is the pull request's author.

## Not verifiable

- Ziegler, *Lectures on Polytopes* (Lecture 1, Fourier–Motzkin elimination): no legal copy, and the publisher's page answered HTTP 503 twice. The added sections cite no locator in it, so no stated result rests on it.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
