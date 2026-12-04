# Review of DifferentialPosets (pull request #3550 at a593cbb)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every stated identity (1.1, 1.2, 2.1–2.4, 3.1, 3.2, 4.1–4.3) was recomputed in exact integer arithmetic on Young's lattice, the Fibonacci posets `Z_1` and `Z_2` and three products, the written proofs were read as proofs, and `Suggested.lean` elaborates with `sorry` as its only warning. There is one small correction (the description and the README attach Theorem 8.9 of Stanley's second book to different results) and two format notes, none blocking. Neither of Stanley's two texts could be read through a legal channel on this run, so no source locator was checked against the text: that, and the comparison of wording and arrangement, are left to the human reviewers.

## C01 — The description cites Theorem 8.9 of Stanley's second book for chains as tableaux, the README for the two-level spectrum

A reader who follows the description to the source for 4.3 lands on a different statement from the one the README sends them to. The description's source list reads "Theorem 8.9, p. 133 (chains as standard tableaux, 4.3)". The README uses the two locators for two different things: in the Examples of Layer 3 (line 337) "3.2 is Theorem 8.9 of *Topics in Algebraic Combinatorics*", and in 4.3 (lines 422–423) the encoding of a chain by a tableau is cited as "Chapter 8 … (p. 133)" with no theorem number; the References (line 561) agree with the README. The text of the book could not be opened on this run, so which is right was not checked; the two cannot both be. The smallest change is in the description: "Theorem 8.9 (the Young case of 3.2); p. 133 (chains as standard tableaux, 4.3)", if the README is the correct one.

## N01 — Three source lines record that a proof was read

"(proof read)" in 3.1 (line 276), "proof read in full" in 3.2 (line 302) and "proof read; it takes … as clear" in 4.2 (lines 383–384) describe how the roadmap was prepared, not the mathematics. The locator alone ("EC1, proof of Theorem 3.21.12") says what a reader needs.

## N02 — One work under two titles, and a page number of a manuscript

The README calls Stanley's second book *Topics in Algebraic Combinatorics* (the online version of 1 February 2013); the docstrings of `hasseWalkCount_bot` and `isDifferential_youngDiagram` in `Suggested.lean` call it *Algebraic Combinatorics*. Use one title. The locator "p. 133" in 4.3 and in the References is a page of that online version; a reader holding the printed book finds the passage more surely by its section.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Definition `IsDifferential` (D1–D3, `encard`) | Young `Y` to rank 8, `Z_1` to 9, `Z_2` to 6, `Y×Y`, `Y×Z_1`, `Z_1×Z_2`; `B₃`; one point | (D2),(D3) hold on all six; `B₃`: ∅ has 3−0, `{0}` has 2−1; one point: 0 ≠ 0 + r | sound; `B₃` and one point excluded | none |
| 1.1 common covers unique | all pairs of equal rank in the six posets | common upper = common lower ≤ 1 in every pair; `(2)`,`(1,1)`: 1 and 1 | holds; proof by least rank read, valid | none |
| 1.2 `DU − UD = r·I` iff differential | forward: coefficient of `f v`; converse at `δ_s`; `r = 0` one point; infinitely many atoms with `r = 0` | `v = t`: `(k + r) − k = r`; `v ≠ t`: 0; infinite upper covers: `0 − k = r` impossible for `r ≥ 1`; `B₃`: 3 − 0 and 2 − 1 | holds; `hr`, `hfin`, `hgr` each supply a field of the structure | none |
| 2.1 levels finite, unique rank | rank sizes | `Y`: 1,1,2,3,5,7,11,15,22; `Z_1`: 1,1,2,3,5,8,13,21,34,55; `Z_2`: 1,2,5,12,29,70,169 | holds | none |
| 2.2 walks `⊥ → t`, length `n + 2j` | every length ≤ 8 (`Y`), 9 (`Z_1`), 6 (`Z_2`, `Y×Y`, `Y×Z_1`), 5 (`Z_1×Z_2`, `r = 3`), every endpoint; `j = 0`; wrong parity | direct count = `C(n+2j,n)(2j−1)!! rʲ e(t)` in every case; `(2,1)`, length 5: 20 = 10·1·1·2; `r = 2` closed: 1,2,12,120,1680; wrong parity: 0 | holds; recursion `a(ℓ,k−1) + r(k+1)a(ℓ,k+1) = a(ℓ+1,k)` rederived | none |
| 2.3 `∑ e² = rⁿ n!` | all ranks above | `Y`, `n = 4`: 1+9+4+9+1 = 24; `Z_2`, `n = 2`: 8 = 2²·2!; `r = 3`, `n ≤ 5` equal | holds | none |
| 2.4 `∑ e = ∑_j C(n,2j)(2j−1)!! r^{n−j}` | all ranks above; `r = 1, 2` by hand | `r = 1`: 1,1,2,4,10,26,76,232; `r = 2`: 1,2,6,20,76,312; `n = 3`: `r³ + 3r²`; `M` recursion: `k + (n+1−k−2j) + 2j = n + 1` | holds | none |
| 3.1 `p_n ≤ p_{n+1}` | six posets | all sequences weakly increase; `‖Uf‖² = ‖Df‖² + r‖f‖²` rederived | holds | none |
| 3.2 characteristic polynomial | `Y` `n ≤ 6`, `Z_1` `n ≤ 6`, `Z_2`, `Y×Y`, `Z_1×Z_2` `n ≤ 3`; `n = 0` | exact charpoly (Faddeev–LeVerrier over ℚ) equals the product in all cases; degree `p_n + p_{n+1}`; `n = 0`: `X^{r−1}(X² − r)`; `Y`, `n = 3`: `X²(X²−4)(X²−2)(X²−1)` | holds; natural subtractions are of increasing ranks, `n − s` with `s < n` | none |
| 4.1 products | `Y×Y`, `Y×Z_1`, `Z_1×Z_2` | (D2),(D3) hold with `r + s`; ranks 1,2,5,10,20,36,65 and 1,2,5,10,20,37,68; case split of (D3) rederived | holds | none |
| 4.2 Young is 1-differential | `(3,1,1)`; all diagrams to rank 7 | addable `(0,3),(1,1),(3,0)`, corners `(0,2),(2,0)`; #upper = #lower + 1 throughout; matches `isAddable_iff_rowLen` and `IsCorner` at the pin | holds | none |
| 4.3 chains = `standardCount` | `(2,1)`, `(2,2,1)`, rank 4 | `e = 2`, `5` (hook formula 120/24), `1,3,2,3,1` | holds; corner recursion at the pin has the hypothesis `0 < μ.card` the route uses | none |
| C01 | description against README lines 337, 422, 561 | description: 8.9 for 4.3; README: 8.9 for 3.2, p. 133 for 4.3 | inconsistent | description |

- Source locators checked against the text: 0 of 38 (26 into EC1, 12 into the second book); neither text was readable.
- Library declarations opened at the pins: 29 (Mathlib 18, Tau Ceti 11), all present with the statements the README gives; `Prod.mk_covBy_mk_iff`, `Set.encard_union_eq`, `Nat.choose_succ_right_eq`, `YoungDiagram.isAddable_iff_rowLen`, `TauCeti.standardCount_eq_sum_corners`, `YoungDiagram.IsCorner.card_erase` compared word for word.
- Duplication: no declaration or text on differential posets, Hasse walks or these operators in the pinned Mathlib or Tau Ceti; none in any roadmap on main or at an open head.
- Cross-roadmap citations resolved: 2 (Peck orders, symmetric chain decompositions), both on main, neither a supplier.
- Dependency check: `depcheck: 22 roadmaps, 96 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates, 11 `sorry` warnings and nothing else; no `set_option`, no sorried data; imports `Mathlib` and one existing Tau Ceti module. Elaborated types compared with the README statements: the four definitions that do not carry `[OrderBot P]` (`upOp`, `downOp`, `IsHasseWalk`, `hasseWalkCount`) do not mention `⊥`; nothing is lost.
- One-tactic probe: none of the 11 theorems closes by `rfl`, `simp` or `infer_instance`.
- Automatic checks: all passed on this head.

Downstream use: the sum of squares on Young's lattice, 3 clauses: differential structure → 4.2 `isDifferential_youngDiagram`; identity → 2.3 `finsum_chainCount_sq`; chains as tableaux → 4.3 `chainCount_youngDiagram`. Written in scratch, it elaborates with no extra hypothesis.
Downstream use: closed walks at the bottom of Young's lattice, 3 clauses: `⊥ ∈ P_0` → definition of `rankLevel` (proved by `rfl`-level term); count → 2.2 `hasseWalkCount_bot`; instance → 4.2. Elaborates.
Downstream use: chain counts in a product, 2 clauses: product structure → 4.1 `IsDifferential.prod`; identity → 2.3. Elaborates as a term.

Overlap check: read EulerianPosetsAndCdIndex, SchurWeyl, HallAlgebraOfFiniteAbelianPGroups (by search of their heads), PeckOrdersAndGaussianUnimodality, SymmetricChainDecompositions, SymmetricFunctions (scope sections on main); nothing shared. Peck orders owns the bounded lattices `L(m, n)` with rational operators and the relation `UD − DU = H`; this roadmap owns the unbounded `YoungDiagram` with integer operators.

Ownership against open pull requests was checked by searching all open heads for the objects; no second owner.

Source independence: 0 passages compared with 0 sources, since neither text could be read; largest share EC1 (Stanley, *Enumerative Combinatorics 1*, §3.21), 26 of 38 locators; contents not compared with EC1. From the README's own locators the layers are not a run of EC1's items in order (Example 3.21.2 is Layer 4, Theorems 3.21.6, 3.21.9, 3.21.11 are left out, and the routes of 2.2–2.4 are the README's own), but this was not checked against the text.

Research link: the notion and the theorems of Layers 1–3 are those of R. P. Stanley, *Differential posets* (J. Amer. Math. Soc., 1988), which the README's References name with S. Fomin's dual graded graphs as the later generalisation; rests on the README's References, not on a text read here.

## Not verifiable

- All eleven sampled targets (1.1, 1.2, 2.1–2.4, 3.1, 3.2, 4.1–4.3) against their locators in EC1 §3.21: the address given is a personal page whose name the sources service does not accept as the author's, and the publisher's page is in no licence class. The statements were verified by proof and computation instead.
- Lemma 8.3, Lemma 8.6, Theorem 8.7, Theorem 8.9 and p. 133 of Stanley's second book: the same address, refused for the same reason; the published book is behind a paywall.
- Stanley, *Differential posets*, 1988: the publisher's page answered with an error.
- The README's account of the ATLAS and `math-proof/lemma` repositories ("Prior formalization"): not opened.
- That the route of 2.2 is in the README's own words and not those of Lemma 8.6: no text to compare.

## Source issues

- none

## For the human reviewers

- **Not tested.** EC1 has 26 of the README's 38 source locators; its text and table of contents could not be read, so wording and arrangement were not compared with it, nor with Stanley's second book.
- **Licence.** Both texts are cited at `math.mit.edu/~rstan/…`, manuscript versions of books published by Cambridge University Press and Springer; the sources service could not classify the host as the author's page.
- **Licence.** `Suggested.lean` encodes walks and chains as maps from `Fin (ℓ + 1)` and names `hasseWalkCount` as `facebookresearch/atlas-lean`, `v1/Atlas/AlgebraicCombinatorics/code/HasseWalkFormula.lean`, does by the README's own account (lines 483–487); that repository was not opened.
