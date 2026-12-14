# Review of DirectedMatrixTreeAndBEST (pull request #6060 at abb8baf)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 84 changed lines since `d091f12`. Accepted: no finding. The three additions (2.4, the paragraph on sequences beginning with `0ⁿ` in 5.2, and 5.3) were recomputed by brute force and agree with every Check, the two Mathlib lemmas of the route were opened at the pin, and the four new statements were elaborated in a separate copy of the Lean file. There are four small corrections (one of them on untouched text) and one format note, none blocking. For the humans: the five new locators into *Enumerative Combinatorics*, vol. 2, could not be read; the same statements were read in the draft the roadmap already cites.

## C01 — The new statements cite only a book nobody has read against the text, although the draft the roadmap already cites states each of them

2.4, the new paragraph of 5.2 and 5.3 rest on five locators into *Enumerative Combinatorics*, vol. 2 (Lemma 5.6.5, Corollaries 5.6.6, 5.6.7(b) and 5.6.15, Theorem 5.6.8(b)). The pull request's description says that volume was not available and its citations rest on a formalisation's labels, and I could not read it either, so a reader cannot rely on these numbers, in particular on the part letter "(b)" of Corollary 5.6.7.

The statements are in Stanley's *Topics in Algebraic Combinatorics* (draft of 1 February 2013), which the References already list, and I read them there: Lemma 9.9, p. 177 (the coefficient of `x` for a matrix over a field with zero row and column sums: the first bullet of 2.4); Corollary 9.10(a), p. 178 (the eigenvalue form for a connected loopless graph: the "Corollary in prose" of 2.4); Corollary 10.5, p. 194, second formula (the eigenvalue form of the BEST theorem for a connected balanced digraph: 5.3); Corollary 10.11, p. 198 (`B₀(n) = 2^(2^(n − 1) − n)` for binary sequences beginning with `n` zeros: 5.2, in the corollary the paragraph above it already cites). The balanced-digraph form of 2.4's second bullet is not a numbered statement there; it is the step "since `D` is balanced, Lemma 9.9 applies" inside Corollary 10.5. The smallest change is to add these locators beside the volume 2 ones, with the same remarks on generality ("for connected balanced digraphs", "for `k = 2`").

## C02 — The supplier contract places `Matrix.charpoly` in the wrong file and gives no file for the three polynomial declarations

In "From Mathlib" (line 621) the new entry lists `Matrix.charpoly` under `Mathlib/LinearAlgebra/Matrix/Charpoly/Coeff.lean`. At the pin that file has `Matrix.charpoly_coeff_eq_sum_minors` (with the hypothesis `k ≤ Fintype.card n`, which the route's `k = n − 1` satisfies), but `Matrix.charpoly` is defined in `Mathlib/LinearAlgebra/Matrix/Charpoly/Basic.lean`. `Polynomial.Splits` and `Polynomial.Splits.eq_prod_roots_of_monic` are in `Mathlib/Algebra/Polynomial/Splits.lean`, the latter for a monic split polynomial over a domain; the entry names no file for them, unlike every other entry of the list. Name the two files.

## C03 — "How to read the build" still describes Layers 2 and 5 without the eigenvalue forms

The guide (lines 42–46) says Layer 2 proves the theorem "in its principal-minor and adjugate forms and the specializations to transposed, balanced and symmetric weights" and that Layer 5 "counts de Bruijn sequences with Layer 2". With this change Layer 2 also has the characteristic-polynomial form (2.4) and Layer 5 the eigenvalue form of the BEST theorem (5.3), which is where Layer 5 now uses 2.4. "Scope and ownership" was updated; the guide was not. A clause in each of the two sentences would do.

## C04 — Untouched text: `README.md`, "Scope and ownership", lines 584–593, call three roadmaps "not on main" that are on main

SpanningTreesAndShortestPaths is described as "an open roadmap, not on main", and ContinuousTimeMarkovChains and ElectricalNetworksAndRandomWalks as "a roadmap not on main". All three folders are on `main` today, so the three parentheses are false as they stand. Dropping them is enough: each bullet already says "This roadmap does not depend on that one". This text is not part of the change and is a remark for a separate pull request.

## N01 — Four new names stand in code font after "Prove" but are declared nowhere

`sum_arborescenceSum_eq_coeff_charpoly`, `card_mul_arborescenceSum_eq_prod_roots` (2.4), `card_isDeBruijn_initial` (5.2) and `card_mul_card_isEulerianCircuit_head_eq_prod_roots` (5.3) are written exactly like the six names the Lean file declares, so a reader who searches for them finds nothing and cannot tell a proposed name from a declared one. Say that they are proposed names, or declare them: all four elaborate at the pins when appended to the file (the two root forms need `DecidableEq F`, or classical decidability, for `Multiset.erase`).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.4 first bullet, `∑_r τ_w(r) = (−1)^(n−1) · coeff 1` | 30 random integer weights in `[−3,3]`, loops included, `n = 1..5`; `n = 1`; `n = 0`; `[[0,b],[c,0]]` | both sides equal in all 30; `n = 1`: `1 = coeff 1 of X`; `n = 0`: `0 = 0`; two vertices: `X² − (b+c)X`, `c + b = b + c` | agrees | none |
| 2.4 first bullet, balanced form | 24 random balanced weights (sums of weighted cycles, negative weights allowed), `n = 2..5` | `τ` the same at every root and `n·τ = (−1)^(n−1) · coeff 1` in all 24 | agrees | none |
| 2.4 second bullet, `n·τ_w(r) = (roots.erase 0).prod` | directed triangle; `n·1 − J`; two disjoint triangles; unbalanced two vertices | `X³ − 3X² + 3X`, product `3 = 3·1`; `n^(n−1) = n·n^(n−2)`; coefficients of `1` and `X` both `0`, `τ = 0`; `b + c ≠ 2c` | agrees | none |
| 2.4 route | `charpoly = X·∏(X − λ)` over the other roots | coefficient of `X` is `(−1)^(n−1) ∏ λ`; a second root `0` makes it `0`; holds in every characteristic | agrees | none |
| 2.4 corollary in prose | LaplacianSpectraAndSpanningTrees 2.3 | states `nN = ν₁ ⋯ ν_{n−1}` for `SimpleGraph` Laplacians over `ℝ`, `n ≥ 1`; multigraphs there "not a separate target" | consistent | none |
| 5.2 `card_isDeBruijn_initial`, `kⁿ·B₀ = (k!)^(k^(n−1))` | enumeration from the Lean definition, `(k,n)` = (2,1..4), (3,1), (3,2), (4,1), (1,1..3) | `B₀ = 1, 1, 2, 16`; `2, 24`; `6`; `1, 1, 1`; products `2, 4, 16, 256, 6, 216, 24, 1`, equal to the formula | agrees | none |
| 5.2 new Check | `k = 2, n = 3`; `k = 3, n = 1` | `00010111`, `00011101`, `8·2 = 16`; two permutations, `3·2 = 6`; `2^(2^(n−1) − n) = 2` at `n = 3` | agrees | none |
| 5.3 eigenvalue form of BEST | one vertex with three loops; de Bruijn graph on the 4 binary words of length 2 | `X`, empty product, `1·2 = 1·2!`; `X⁴ − 6X³ + 12X² − 8X`, roots `0,2,2,2`, `τ = 2`, `4·2 = 8`, `8·2 = 16` | agrees | none; characteristic `0` is not needed for the identity |
| 5.1 (affected: 5.3 rests on it), its two Stanley locators | Corollary 10.5 and Example 10.7 read in the draft | Corollary 10.5 gives the determinant form first, then the eigenvalue form; Example 10.7 gives `192`, `18432`, `442368` | agrees | none (answers the earlier review's two questions) |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 (prose, not `*Needs:*`) | LaplacianSpectraAndSpanningTrees 2.3 | yes, on main | yes: the eigenvalue form for simple graphs over `ℝ` | ownership statement, not a supplier |

- Earlier review (accepted, no finding): its format note on the three "not on main" phrases is not repaired and lies in untouched text; it is C04 above, now a false sentence. Its two questions are answered by the draft: Stanley-AlgComb lines 5672–5682 and 5694–5719.
- Source locators checked against the text, in the cached draft of *Topics in Algebraic Combinatorics* (1 February 2013; printed page = page marker + 38): Lemma 9.9 p. 177 (line 5258), Corollary 9.10 p. 178 (5279), Theorems 10.1 p. 190 (5517), 10.2 p. 191 (5561), Corollary 10.3 and Theorem 10.4 p. 193 (5622, 5633), Corollary 10.5 and Example 10.6 p. 194 (5672, 5683), Examples 10.7, 10.8 p. 195 (5694, 5720), Lemma 10.9 and Theorem 10.10 p. 197 (5783, 5789), Corollary 10.11 p. 198 (5809), notes pp. 198–199 (5828–5847). 14 locators, all as the README gives them.
- Library declarations opened at the pin: `Matrix.charpoly_coeff_eq_sum_minors` (Charpoly/Coeff.lean:455), `Matrix.charpoly` (Charpoly/Basic.lean:146), `Polynomial.Splits.eq_prod_roots_of_monic` (Algebra/Polynomial/Splits.lean:307).
- Lean: a separate copy of `TauCetiRoadmap/DirectedMatrixTreeAndBEST/Suggested.lean` with the four new statements appended elaborates with `sorry` warnings only, once `DecidableEq F` is supplied for `Multiset.erase`; the file itself is unchanged by the pull request (13 declarations, six `sorry` warnings, nothing else), and its one-tactic probe was done on the same text in the earlier review. The README's Summary names four headline theorems, all stated in the file; the new statements are not among them.
- Record: the README at the merge base has 5 layers; the head removes or retitles none, removes no item, and adds 2.4 and 5.3 at the ends of Layers 2 and 5.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no UPWARD or CYCLE line. The change names no roadmap as a supplier.
- Duplication by object: no README on main, in this pull request's other folders or at the 26 open heads given states the characteristic-polynomial form of the directed matrix-tree theorem, the eigenvalue form of the BEST theorem or de Bruijn sequences with a prescribed initial block; ExponentialStructuresAndPartitionLattice (this pull request) hands exactly these to this roadmap, and CombinatoricsOfWords cites 5.2's `IsDeBruijn`, which is unchanged.
- Pull request text: "eigenvalue forms of the matrix-tree and BEST theorems, and the de Bruijn count `B₀(n)`" is what the head adds; nothing contradicted or left out for this folder. No file outside `TauCetiRoadmap/` changes.

Overlap check: read SpanningTreesAndShortestPaths, ExpanderGraphsPartII, UniformSpanningTreesAndTransferCurrents, ContinuousTimeMarkovChains, and LaplacianSpectraAndSpanningTrees; the undirected eigenvalue form for simple graphs is owned by LaplacianSpectraAndSpanningTrees 2.3, which 2.4 cites and does not restate; nothing else shared. TournamentScoresKingsAndKernels is not among the heads I was given and was not read.

Source independence: changed passages only; 6 passages compared with 1 source (Stanley-AlgComb: the two bullets and the route of 2.4 with Lemma 9.9 and Corollary 9.10, 5.3 with Corollary 10.5, the new paragraph of 5.2 with Corollary 10.11 and its proof, the Check of 5.3 with Theorem 10.10), none shared, and the routes differ (principal minors against row operations, rotation against multiplication by the number of edges); largest share of the README's locators Stanley-AlgComb; *Enumerative Combinatorics*, vol. 2, which has all 5 new locators, could not be read; arrangement not compared (no layer added, removed or reordered).

Research link: The README's sources give Tutte (1948), Good, and van Aardenne-Ehrenfest and de Bruijn (1951) for the headline theorems; Lyons and Peres (2016), §§4.1 and 4.4, use rooted spanning trees weighted by transition probabilities for uniform spanning trees. Rests on the README and on the Stanley draft's notes to Chapter 10 as read.

## Not verifiable

- Stanley, *Enumerative Combinatorics*, vol. 2, Lemma 5.6.5, Corollaries 5.6.6, 5.6.7(b), 5.6.15 and Theorem 5.6.8(b): the book is not in the sources cache, is not on its author's page, and the published volume is behind a paywall. The statements were verified by computation and read in the draft cited above (C01).
- Ownership against open pull requests was checked on the 26 heads given and on this pull request's own folders; the search over all open heads did not run (it stopped on a head it could not resolve).

## Source issues

- **Misprint** in Stanley-AlgComb at the notes for Chapter 10, p. 199: the source spells the first author of the `d`-ary generalization "van Ardenne-Ehrenfest"; it should be "van Aardenne-Ehrenfest", as on p. 198; affects nothing.

## For the human reviewers

- **Not tested.** The five locators the change adds are all into *Enumerative Combinatorics*, vol. 2 (README lines 266–276, 487, 526, 677), which could not be read; the pull request's description says its author did not have the volume either.
- **Licence.** The description says the new sections were written with the AxiomMath/EnumerativeCombinatorics formalisation (Apache-2.0) at hand; this folder's change adds no Lean declaration, and the four proposed names in the README were not compared with that repository.
