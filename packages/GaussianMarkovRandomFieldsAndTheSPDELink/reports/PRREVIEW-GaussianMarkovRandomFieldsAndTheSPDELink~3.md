# Review of GaussianMarkovRandomFieldsAndTheSPDELink (pull request #3387 at d86e19a)

**Verdict:** accepted

**Summary.** Accepted: no finding. This is an incremental re-review of the 95 lines changed since b6313f0: the new routes of 3.2 and 3.3 through the fill theorems of MatrixFactorizationsAndSparseElimination 7.1–7.2 and the identification of `DᵀD` with the path Laplacian in 4.2 were recomputed and hold, and both new suppliers are on main with the sections and statements cited. There is one small correction (4.2 credits GraphSpectra 2.2 with the cosine eigenvectors, which that section has only in its proof sketch) and no format note. Left for a human, as before: none of the cited sources could be read legally, so no source locator, wording or arrangement was checked against a text.

## C01 — The route of 4.2 attributes the cosine eigenvectors, and through them the eigenvector conjunct, to GraphSpectra 2.2, whose theorem states only the multiset of eigenvalues

An implementer who imports GraphSpectra 2.2 for "the eigenvalue conjunct" finds that it does not deliver it. In the route of 4.2 (README line 459) the text reads "whose spectrum `2 − 2cos(πk/(n + 1))`, `k = 0, …, n`, with the same cosine eigenvectors, is the path theorem of GraphSpectra 2.2; it gives the eigenvalue conjunct". On main, GraphSpectra 2.2 states that `L(Pₙ)` has eigenvalues `2 − 2cos(πj/n)`, `j = 0, …, n − 1`, and its Lean form `lapSpectrum_pathGraph` is an equality of multisets of real numbers; the vectors `cos(πj(2x + 1)/(2n))` appear only under its "Suggested proof". The conjunct of `rw1Precision_spectrum` in question is the identity `Q v_k = λ_k v_k` for each cosine vector, which a multiset of eigenvalues does not give. Nothing stated is lost, because the next sentence proves that identity directly by the sum-to-product formula; and the supplier contract ("supplies 2.2, the Laplacian spectrum … of the path on `m` vertices") is already exact.

The smallest change: say that GraphSpectra 2.2 gives the eigenvalues with multiplicity, hence the rank (only `k = 0` gives `0`) and the product in the generalized determinant, and that the eigenvector identity is proved here by the direct computation that follows (the same vectors as in the proof sketch of that section).

## Previous findings

- none: the previous report (of b6313f0) had no finding, no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 3.2 separation forces a zero, new route through MatrixFactorizationsAndSparseElimination 7.1–7.2 | `i < j`, walk with support in `{i, j} ∪ {v < i}` against `F(i, j) = {k > i, k ≠ j}`; 3,000 random sparse positive definite `Q`, `n ≤ 7` | walk and `F(i, j)` are disjoint, so separation fails: contrapositive holds. Random: 27,929 pairs, 0 nonzero `L_{ji}` outside the filled graph; 15,028 separated pairs, 0 nonzero, 0 filled | true; route sound | none |
| 3.3 bandwidth (`cholesky_eq_zero_of_bandwidth`), new route | `j > i + p`; first step of a walk from `j` in the band graph; `p = 0, …, 3`, `n ≤ 8`, 1,000 random band matrices | first vertex `m ≥ j − p > i`, so `m ≠ i`, `m ≠ j`, `m ≮ i`: no admissible walk. Random: 7,175 entries below the band, 0 nonzero | true; route sound | none |
| 4.2 `DᵀD` is the Laplacian of the path on `n + 1` vertices; spectrum from GraphSpectra 2.2 | `n = 0, …, 5`; `P₃` | `DᵀD − L(P_{n+1}) = 0` entrywise for all six; residual of `Q v_k = λ_k v_k`: `0`; product of nonzero eigenvalues `1, 2, 3, 4, 5, 6 = n + 1`; `P₃`: `0, 1, 3` both sides | true; attribution of eigenvectors: C01 | C01 |
| 2.1 last bullet, reworded transport from MarkovRandomFieldsAndAutoModels 1.3 | that roadmap's Lean statement on main | it conditions on `{j // G.Adj i j}` against `{j // j ≠ i ∧ ¬G.Adj i j}`; here `neighborFinset i` and `univ \ insert i (neighborFinset i)`: the same index sets | agrees | none |
| Supplier contract for MatrixFactorizationsAndSparseElimination 7.1–7.2 | statement on main against the contract's wording | 7.1: adjacent in the filled graph iff distinct and joined by a walk whose other vertices are smaller than both; 7.2: nonzero `L i j`, `j < i`, of `TauCeti.cholesky` is an edge of the filled graph of `matrixGraph A`: as the contract says | agrees | none |

The rows for the untouched statements stand as in the previous review, of `b6313f0`.

- Source locators checked against the text: 0 (no cited source readable; the changed passages add no source locator).
- Library declarations opened at the pin: 2 (`SimpleGraph.lapMatrix`, Mathlib `Combinatorics/SimpleGraph/LapMatrix.lean` line 80; `SimpleGraph.pathGraph`, `Combinatorics/SimpleGraph/Hasse.lean` line 137, on `Fin n`); both `#check` lines elaborate.
- Cross-roadmap citations resolved: 5 sections, all on main (MatrixFactorizationsAndSparseElimination 7.1 and 7.2; GraphSpectra 2.2; MarkovRandomFieldsAndAutoModels 1.2 and 1.3). "Band factorizations are outside that roadmap" agrees with that roadmap's list of what lies beyond it; no other roadmap, open or on main, states a band Cholesky theorem.
- Elaboration: `lake env lean` on `Suggested.lean`, exit 0, `sorry` the only warning (35). The change removes one theorem and adds two `#check` lines; no statement is changed, so the one-tactic probe had nothing new to try. `precisionCholesky` is `(TauCeti.cholesky ⟨⟨Q, _⟩, hQ⟩).1`, the same factor and index convention as the supplier's 7.2.
- Headlines: the separation corollary of 3.2 is no longer in `Suggested.lean`; it is the supplier's 7.2 composed with 7.1 in three lines (first row), so its Lean statement would restate imported work, and the module docstring covers results supplied by another roadmap. Not raised.
- Automatic checks: all pass at this head. Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line. No file outside the folder is changed.
- Pull request text: the title and description agree with this head (35 `sorry`; pins Mathlib 1b1ccf4 and Tau Ceti 2fd255d; the two new supplier entries, with 3.2 described as a prose corollary).
- Seeded sample within the changed passages: 2.1 (supplier citation resolved), 3.2, 3.3 and 4.2 (routes recomputed; their source locators are unchanged and not readable).

Overlap check: read MarkovRandomFieldsAndAutoModels (main), SecondOrderRandomFields (main) and SpatialLinearPredictionAndLikelihood (open) as in the previous review, and the two new suppliers; the fill-path and Cholesky fill theorems are owned by MatrixFactorizationsAndSparseElimination 7.1–7.2 and the path spectrum by GraphSpectra 2.2, both cited here; the band statement of 3.3 is owned here alone; nothing has two owners.

Source independence: changed passages only; 0 passages compared with 0 sources, because no cited text could be read legally and the change adds no sourced statement; largest share RH (Rue–Held 2005), about 20 of 63 locators; contents not compared with RH (table of contents not read); the change adds, removes or reorders no layer.

Research link: Layers 6–7 state the spectral and finite-element results of Lindgren, Rue and Lindström (2011), the SPDE approach to Matérn fields; Layers 1–4 the Gaussian Markov random field theory of Rue and Held (2005). Rests on the README's Summary and References; no source text was read.

## Not verifiable

- RH (Rue–Held 2005), HB (Rue–Held, Handbook chapter 12), LRL (Lindgren–Rue–Lindström 2011), GG (Gaetan–Guyon 2010), Cressie (1993), Chilès–Delfiner (2012), Spodarev (LNM 2068): no open copy, as in the previous reviews; none was looked for again, since the changed passages add no locator.
- RH, Corollary 2.2, p. 42, and Theorem 2.9, p. 45; HB, Corollary 12.1 and Theorem 12.6, p. 187; RH, p. 96 and (3.23): the locators beside the changed routes of 3.2, 3.3 and 4.2, not readable; the routes were checked by computation instead.

## Source issues

- none

## For the human reviewers

- **Not tested.** RH (Rue–Held 2005) has the largest share of locators (about 20 of 63); neither its text nor its table of contents could be read, and no other cited source could either. No locator, wording or arrangement was checked against a source.
- **Licence.** `README.md`, section "Prior formalization", says several statements are proved in the author's own repository lean-MSSS (Apache-2.0, commit 6826ba2, `MSSS/Lattice/GaussianMarkov.lean`, `MSSS/Lattice/SPDE.lean`), with the same declaration names; the repository was not opened.
- **Source errata claimed by the roadmap.** The README (5.2) says Gaetan–Guyon, Example 1.9(2), p. 33, and Cressie, p. 409, print wrong coefficients; someone holding the books could confirm before these enter the errata register.
