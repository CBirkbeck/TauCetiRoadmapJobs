# Review of TuttePolynomialAndArrangements (pull request #6060 at abb8baf)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 504 changed lines since `d091f12`. Every statement, formula and Check the change adds to Layer 3 (deletion and restriction, the two region recurrences, general position, the geometric lattice structure, the finite field method, the braid and Shi arrangements) was recomputed and holds, and every locator into Stanley's *Enumerative Combinatorics* §3.11 supports its statement. One finding blocks: the new citations of GradedPosetsAndGeometricLattices close a cycle of supply through MatroidKazhdanLusztigPolynomials, which consumes this roadmap. There are five small corrections and five format notes, none blocking; the humans are asked about one unread source and the cited formalization.

## R01 (P2) — Citing GradedPosetsAndGeometricLattices makes this roadmap a consumer of a roadmap that consumes it

No order of the three roadmaps puts every supplier before its consumer, so the revised Layer 3 cannot be placed. The change makes 3.5 need GradedPosetsAndGeometricLattices §§2.3, 2.4 and 5.3 (README line 483) and 3.7 need its §§1.2 and 4.5 (line 537). In the same pull request, the `*Needs:*` lines of GradedPosetsAndGeometricLattices §2.3 and §2.4 (its README lines 369 and 399) cite MatroidKazhdanLusztigPolynomials §0.1 for the lattice of flats. That roadmap is the new roadmap of the open pull request #5478, and at its head `a9e0efa` the `*Needs:*` lines of its §§1.1, 1.2, 2.1, 3.1 and 3.3 cite TuttePolynomialAndArrangements §2.1 and §4.1 (its README lines 117, 152, 175, 284, 349). So TuttePolynomialAndArrangements → GradedPosetsAndGeometricLattices → MatroidKazhdanLusztigPolynomials → TuttePolynomialAndArrangements. Section by section there is no circle (Layers 2 and 4 here feed #5478, whose §0.1 needs only Mathlib, and Layer 3 is the consumer), which is why it is repairable by moving ownership; the automatic dependency check prints no problem because it does not follow the edge through the open pull request.

Two repairs, the author's choice. (a) In this folder: keep 3.1–3.4 and the finite-field count of 3.6 here, and move what rests on GradedPosetsAndGeometricLattices (3.5, good reduction and the finite field method of 3.6, 3.7, 3.8) to a Part II roadmap placed after it. (b) In GradedPosetsAndGeometricLattices: have §§2.3–2.4 state what they use of the lattice of flats from Mathlib's `Matroid.IsFlat` and `Matroid.closure`, with no `*Needs:*` on MatroidKazhdanLusztigPolynomials §0.1; then this folder needs no change, but the flat lattice must keep one owner between that roadmap and #5478. (GradedPosetsAndGeometricLattices §2.3 and MobiusFunctionsOfLattices §6.3 also need each other; that is for those folders' reviews, but this roadmap now consumes both.)

## C01 — The Tau Ceti lemma on order isomorphisms is `OrderIso.mu_map`, not `IncidenceAlgebra.mu_map`

A reader who searches the pinned Tau Ceti for `IncidenceAlgebra.mu_map` finds nothing. In `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean` the theorem `mu_map (e : α ≃o β) (a b : α) : mu 𝕜 (e a) (e b) = mu 𝕜 a b` stands inside `namespace OrderIso`. Replace the name in the `*Needs:*` lines of 3.5 and 3.7 (lines 484, 538), in the Dependencies of Layer 3 (line 579) and under "From Tau Ceti" (line 868).

## C02 — The Möbius inversion lemma cited for the finite-field count needs a greatest element, which `L(A)` has only for a central arrangement

The route of the first bullet of 3.6 inverts "in `L(A)`" and its `*Needs:*` line (line 519) names `IncidenceAlgebra.moebius_inversion_top`. At the pin that lemma assumes `[OrderTop α]`: `(∀ x, g x = ∑ y ≥ x, f y) → ∀ x, f x = ∑ y ≥ x, μ x y * g y`. For the lines `x = 0`, `x = 1` of `K²`, `L(A)` has two maximal elements and no top, so an implementer cannot apply the lemma as cited. One sentence repairs it: apply it to `L(A)` with a top adjoined (the empty flat, where both functions are `0`; the Möbius values below the new top are unchanged), or say that the inversion is proved here for a finite poset.

## C03 — The description does not say that this revision gives the roadmap its first roadmap suppliers

The paragraph on TuttePolynomialAndArrangements in the description lists the generalized carrier and the new §§3.4–3.8, which the head confirms, and is silent on the suppliers. At the merge base the supplier contracts have only "From Mathlib" and "From Tau Ceti"; the head adds "From TauCetiRoadmap.GradedPosetsAndGeometricLattices" (§§1.2, 2.3, 2.4, 4.5, 5.3) and "From TauCetiRoadmap.MobiusFunctionsOfLattices" (§1.1). Add a sentence such as: "Layer 3 now takes geometric lattices, linear matroids, the partition lattice and characteristic polynomials of graded posets from GradedPosetsAndGeometricLattices and the invariance of Möbius values from MobiusFunctionsOfLattices §1.1; `Arrangement ι d` becomes `Arrangement K ι d`, and the headings of Layer 3 and 3.2 change."

## C04 — Untouched text: `README.md`, Layer 1 (1.1, 1.2) and 4.2 do not name the Tau Ceti declarations that now realise them

The pinned Tau Ceti has `Matroid.tuttePolynomial`, `Matroid.tuttePolynomial_eq_delete_add_contract`, `Matroid.tuttePolynomial_eq_X_one_mul_of_isLoop` and `Matroid.tuttePolynomial_eq_X_zero_mul_of_isColoop` in `TauCeti/Combinatorics/Matroid/TuttePolynomial.lean`, and `SimpleGraph.chromaticPolynomial` with `SimpleGraph.eval_chromaticPolynomial` in `TauCeti/Combinatorics/SimpleGraph/Coloring/ChromaticPolynomial.lean`, with the same bodies and hypotheses as 1.1, 1.2 and the first statement of 4.2. The README has no `*In Tau Ceti:*` line, and `Suggested.lean` still states these with `sorry`. For a separate pull request: name the declarations after each item and take the restatements out of `Suggested.lean`; the items stay.

## C05 — Untouched text: `README.md`, References: Stanley's Definition 3.8 is listed and cited nowhere

The list of cited items of the lecture notes (line 904) still contains Definition 3.8, which no section uses. Remove it from the list or attach it to the sentence it was meant for.

## N01 — Three names in code font in the changed text are declared nowhere

`Arrangement.ncard_relativelyBounded_eq_add` (3.3), `Arrangement.IntersectionPoset.lattice` (3.5) and `Arrangement.eventually_hasGoodReduction` (3.6) are not in `Suggested.lean`, so a reader cannot tell a proposed name from a declaration. Say that they are proposed names, or declare the first and the third, which are statable.

## N02 — Two signatures of `Suggested.lean` could be stated more plainly

`card_complement_eq_eval_charPoly` asks for `[Fintype K] [DecidableEq K]` where `[Finite K]` with `Nat.card K` says the same; `eventually_card_complement_zmod` builds its `Fact p.Prime` instance with `haveI` inside the statement, where a binder `[Fact p.Prime]` would do.

## N03 — Three changed README lines exceed 100 characters

Lines 46, 459 and 796.

## N04 — The headings of Layer 3 and of 3.2 change their words, and so their anchors

No roadmap links to the old anchors; a line `<a id="…"></a>` before each heading would keep them for outside links.

## N05 — Untouched text: the three format notes of the earlier review stand

Eight Checks report a machine run that a reader cannot repeat; line 74 of `Suggested.lean` has 104 characters; `TauCeti.Quiver.IsAcyclic` is used without importing its module by name.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.1 restriction `A^(i₀)` (definition, isomorphism onto the flats inside `H`) | `x=0, y=0, x+y=1` restricted to the third, solved for `x`; `x=0, x=1` to `x=1`; a repeated `H`; `n=1` | traces `−y=−1`, `y=0`, `χ=q−2`; trace normal `0−1·0/1=0`, dropped; repeated copy has zero trace, dropped; `K⁰`: no index, `χ=1` | holds; zero trace ⇔ normal proportional to `a_(i₀)` | none |
| 3.1 `map`, `rank`, `delete` | `Arrangement ℤ` to `ℤ/2` with normal `(2,0)`; rank of `x=0, x=1` | image normal `0`, so the hypothesis `h` is needed; rank `1` | holds | none |
| 3.2 deletion–restriction (both cases) | three generic lines; `x+y=0` twice; points `0, 1` of `K` | `(q−1)²−(q−2)=q²−3q+3`; repeated: `χ_A=q²−q=χ_(A∖i₀)`, while `q²−q−q` is wrong; `(q−1)−1=q−2` | holds; `hrep` needed | none |
| 3.3 region recurrences | three generic lines; `x=0,x=1` at `x=1`; one line; a point of `ℝ` | `7=4+3`, `1=0+1`; `3=2+1`, `b: 1=0+1` (empty arrangement of `ℝ¹`, `W=0`); rank drops, `b=0=−χ(1)`; `2=1+1` | holds; relative boundedness is affine-invariant (`R = R∩W + lineality`) | none |
| 3.3 Zaslavsky (restated with `A.rank`) | `x=0,x=1` in `ℝ²`; empty arrangement | `χ=q²−2q`, `(−1)¹χ(1)=1`; `(−1)⁰·1=1` | holds; `A.rank` unfolds to the former expression | none |
| 3.4 general position | `(m,n)=(3,2),(2,3),(0,1),(1,1)`; two equal points | `χ=q²−3q+3`, `r=7`, `b=1=C(2,2)`; `r=4`, `b=0`; `m=0`: `b=1` against `(−1)¹=−1`; `b=0=C(0,1)`; `#B=2>1` with a common point | holds; `m ≥ 1` needed for `b` | none |
| 3.5 lattice, grading, `χ_A = q^(n−r) χ_L`, signs | coordinate planes of `K³`; `x=0,x=1`; concurrent lines; three generic lines | `(q−1)³`; two maximal elements, no join; `μ=2`, `q²−3q+2`; signs `+,−,+`, rank `2` | holds | R01 (supply) |
| 3.6 count over a finite field | three lines over `ℤ/3`; `n=0`; braid `n=3` over `𝔽₂` | points `(1,1),(1,2),(2,1)`, `χ(3)=9−9+3=3`; `1=1`; `χ(2)=0`, no point with distinct coordinates | holds | C02 (route) |
| 3.6 good reduction, finite field method | points `0, 2` of `ℤ` at `p=2`; `x+y=0`, `x−y=0` at `p=2` | `L` has 2 elements against 3; the lines coincide | holds; bad primes exist | none |
| 3.7 braid arrangement | `n=0,1,3`; `ℤ/5`; orientation of the isomorphism | `1`; `q`; `q³−3q²+2q`, `(−1)³χ(−1)=6`; `5·4·3=60`; whole space ↦ discrete partition `⊥` | holds; agrees with GradedPosetsAndGeometricLattices §4.5 | none |
| 3.8 Shi arrangement | `n=1,2,3`; `𝔽₂` | `q`, `1` region, `0⁰=1`; `q(q−2)`: `3`, `1`; `q(q−3)²`: `16`, `4`; normals `e_i+e_j` distinct over `𝔽₂` | holds; `n ≥ 1` needed (`n=0`: `χ=1`) | none |
| 4.3 Check (graphic arrangement of `K_n`) | `K₃` | `q(q−1)(q−2)`, six regions; same equations as the braid arrangement up to reindexing | holds | none |
| Lean: `charPoly_eq_charPoly_delete_sub`, `ncard_regions_eq_add` | `hrep` against the README; binders | `∀ i ≠ i₀, flat {i} ≠ flat {i₀}` is "no other index has the same hyperplane"; `[Field K]`, `[Fintype ι]`, `[Fintype d]` present | agree with 3.2, 3.3 | none |
| Lean: `eventually_card_complement_zmod`, `charPoly_shiArrangement` | `d` empty; `n=1` | one point, `χ=1`; `X·(X−1)⁰=X` | agree with 3.6, 3.8 | N02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, 3.5 | GradedPosetsAndGeometricLattices §2.3 | yes (this pull request) | yes: intervals geometric; `(−1)^(ρ(t)−ρ(s)) μ(s,t) > 0` | its `*Needs:*` cites MatroidKazhdanLusztigPolynomials §0.1: R01 |
| 3.5 | GradedPosetsAndGeometricLattices §2.4 | yes | yes: linear matroid of a family over a division ring, flats `v⁻¹' W` | same edge: R01 |
| 3.5 | GradedPosetsAndGeometricLattices §5.3 | yes | yes: `Σ_t μ(⊥,t) X^(n−ρ(t))` for a finite bounded graded poset | used for central `A` only, where `L(A)` is bounded |
| 3.5 | MobiusFunctionsOfLattices §1.1 | yes (on main) | yes: order-isomorphic intervals have equal Möbius values | none |
| 3.7 | GradedPosetsAndGeometricLattices §1.2 | yes | yes: `Finpartition s` as a lattice, graded by `#s − #parts` | none |
| 3.7 | GradedPosetsAndGeometricLattices §4.5 | yes | yes: `Σ_π μ(⊥,π) X^(#π) = descPochhammer ℤ n`, also on `Finpartition s` | none |

- Earlier review (of the pull request that added the roadmap; no finding). Its correction on step (c) of the route of 3.3 is repaired: the sentence "form an arrangement whose characteristic polynomial is `P` (by 3.2)" is gone, and 3.2 and 3.3 now state the repeated case apart. Its correction on Definition 3.8 is not repaired and lies in untouched text (C05); its three format notes likewise (N05).
- Record: Layer 3 keeps its id and all items of the merge base (3.1–3.3 with every Check); its title drops "real" while real arrangements remain its subject for regions; no layer or item removed.
- Source locators read in the text: 12 into Stanley's *Enumerative Combinatorics* vol. 1, author's version (p. 327 general position, lines 15541–15545; Prop. 3.11.2, 15365; Prop. 3.11.5, 15452; Lemma 3.11.6, 15508; Prop. 3.11.8, 15546–15582; Prop. 3.11.9, 15610; Thm. 3.11.10, 15648; Examples 3.11.11–12, 15700–15713; Thm. 3.11.13, 15714; Cor. 3.11.14, 15757; the sign statement on p. 322, 15376–15380), and the erratum to Lemma 2.2, p. 14, of the lecture notes on the author's page. All support the statements.
- Library declarations opened at the pins: `OrderIso.mu_map` (Tau Ceti, Combinatorics/Enumerative/IncidenceAlgebra.lean), `IncidenceAlgebra.moebius_inversion_top`, `Module.card_eq_pow_finrank` (FieldTheory/Finiteness.lean), `Polynomial.eq_of_infinite_eval_eq` (Algebra/Polynomial/Roots.lean), `Order.height` (ℕ∞-valued), and the Tau Ceti Tutte and chromatic polynomial files. Neither pin has a hyperplane arrangement with an intersection poset or characteristic polynomial: Layer 3 is not realised.
- Dependency check output: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; the cycle of R01 was found by reading the `*Needs:*` lines of the two other roadmaps.
- Elaboration: `Suggested.lean` elaborates with 26 `sorry` warnings and nothing else. Elaborated types compared with the README: all agree; `rank`, `delete`, `traceNormal`, `restrict` and `graphicArrangement` do not carry `[Fintype …]` binders, which their types do not need.
- One-tactic probe: none of the 26 theorems closes with `rfl`, `simp` or `infer_instance`. Headlines of the change (deletion–restriction, general position, finite field count, large-prime count, braid, Shi) are stated in `Suggested.lean`.
- Pull request text read against the head: the paragraph on this roadmap is accurate; one omission (C03). No change outside the folders the pull request owns.

Overlap check: read MatroidOptimization, MatroidZetaFunctions, GraphColouring (main), MatroidKazhdanLusztigPolynomials and SwitchingGamesForestCountsAndBracedGrids (open), GradedPosetsAndGeometricLattices and MobiusFunctionsOfLattices (this pull request); nothing shared. No other roadmap, open or on main, states deletion–restriction, the finite field method, or the braid or Shi arrangement; GradedPosetsAndGeometricLattices lists them as this roadmap's. The lattice of flats of a matroid is owned by MatroidKazhdanLusztigPolynomials §0.1 and is not restated here.

Source independence: changed passages only; 8 passages compared with 1 source (Stanley's *Enumerative Combinatorics* §3.11), none shared; largest share of the README's locators Stanley's lecture notes, which could not be read; no layer added, removed or reordered, so the arrangement was not compared.

Research link: The change adds the finite field method (Crapo and Rota; Athanasiadis) and the Shi arrangement (Shi; Headley), as attributed in the Notes to Chapter 3 of Stanley, *Enumerative Combinatorics* vol. 1 (2012), beside Zaslavsky's region counts (1975); rests on the README's references and EC1 as read.

## Not verifiable

- Stanley, *An introduction to hyperplane arrangements*: the author's page links the text on another university's course page, which is not a place the sources service reads. Locators into it in changed text (`A^H`, p. 13; Lemma 2.1, p. 14; pp. 2–3) were not read; the erratum to Lemma 2.2, p. 14, on the author's page was read and says what the README says.

## Source issues

- **Error** in Stanley, *Enumerative Combinatorics* vol. 1 (2nd ed.) at Proposition 3.11.8, p. 328: the source says `b(A) = (−1)ⁿ(1 − m + … ± C(m,n))` for every `m`; it should be restricted to `m ≥ 1` (for `m = 0`, `n` odd, `b = 1` by its own p. 327, against `−1`); affects a stated result.
- **Misprint** in Stanley, *Enumerative Combinatorics* vol. 1 (2nd ed.) at §3.11.2, p. 322, the displayed expansion of `χ_A`: the source says the last term is `(−1)^(n−r) a_(n−r) x^(n−r)`; it should be `(−1)^r a_r x^(n−r)`; affects nothing.

## For the human reviewers

- Not tested: Stanley's lecture notes on arrangements carry the largest share of the README's locators and could not be read legally (README References, third entry); wording and arrangement were not compared with them.
- Licence: the References cite Axiom Math's Lean formalization (Apache-2.0, `EnumerativeCombinatorics/HyperplaneArrangement/`). Its carrier (`Arrangement L V`, `IntArrangement`) and names (`charPoly_shi`) differ from this file's; only two files there were read.
- Scope: the three roadmaps of R01 form a cycle only at the level of whole roadmaps; whether that is acceptable, or which of the two repairs is wanted, involves the author of pull request #5478.
