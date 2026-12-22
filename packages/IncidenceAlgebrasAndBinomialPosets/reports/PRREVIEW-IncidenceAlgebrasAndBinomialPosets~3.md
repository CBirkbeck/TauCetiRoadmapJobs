# Review of IncidenceAlgebrasAndBinomialPosets (pull request #6060 at 2b09c67)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired, and the repairs introduce no new problem. The coefficient identity of §3.4 now carries its range `0 ≤ k ≤ n`, and the degree theorem of §2.2 is stated in `Suggested.lean`, where it elaborates and does not close by `simp`. There are no small corrections and no format notes. The extent and licensing of reuse from the cited formalization remain for a human to decide.

## Previous findings

- R01 — repaired: §3.4 (README line 456) now reads “For `0 ≤ k ≤ n`, the coefficient of `X^(n−k)` is the Whitney number of the first kind”; the instance `k = 2 > n = 1` on the two-element chain is excluded.
- R02 — repaired: `stanleyZeta_degree` (Suggested.lean line 280) states `(stanleyZeta P).degree.map (fun n : ℕ => (n : ℕ∞)) = Order.krullDim P` under `[Nonempty P]`; §2.2 (README line 306) names it.
- C01 — repaired: the docstrings of `stanleyZeta_eval_two` (line 264) and `IsBinomialPoset.factorial_zero_one` (line 432) now mark each as “a sanity check of the definition”; the first is indeed the case `n = 2` of `stanleyZeta_eval_nat`.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.2 `stanleyZeta_degree` | three-chain; singleton; two-antichain | `Z = X(X+1)/2`, degree `2`, Krull dimension `2`; `Z = 1`: `0 = 0`; `Z = 2`: `0 = 0` | agrees | none |
| 2.2 degree, boundary | empty `P` (excluded by `Nonempty`) | `Z = 0`, degree `⊥`, mapped `⊥`; Krull dimension `⊥` | holds there too; hypothesis matches README's “for nonempty `P`” | none |
| 2.2 leading coefficient | three-chain, `ℓ = 2` | `b₄ / 2! = 1/2`; coefficient of `X²` in `X(X+1)/2` is `1/2` | agrees | none |
| 2.2 `stanleyZeta_eval_two` as case of `stanleyZeta_eval_nat` | `n = 2`, three-chain | monotone maps `Fin 1 → P`: `3`; `Z(2) = 3 = #P` | agrees | none |
| 3.4 coefficient range | two-chain, `k = 0, 1`; `B₂`, `k = 0, 1, 2` | `X − 1`: coefficients `1, −1`, rank sums `1, −1`; `(X−1)²`: `1, −2, 1` both sides | agrees | none |
| 3.4 excluded range | two-chain, `k = 2 > n = 1` | constant coefficient `−1`, rank sum `0` | excluded by `0 ≤ k ≤ n` | none |
| 4.1 `factorial_zero_one` | boolean, `ℕ` | `B(0) = B(1) = 1` in both (`n!`, constant `1`) | agrees | none |

The rows for the untouched statements stand as in the previous review, of `b831d87`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.2 | EulerianPosetsAndCdIndex §1.1 | yes | yes | pair polynomial, values `ζⁿ(⊥, ⊤)` |
| 2.2 | EulerianPosetsAndCdIndex §2.6 | yes | yes | monotone maps `Fin m → P` number `Σ_i W_i m^i`; added by this pull request |
| 3.4 | GradedPosetsAndGeometricLattices §§1.1, 1.2, 1.4, 1.5 | yes | yes | uniqueness of gradings, `Π_n`, `finrank`, products |
| 3.4 | MobiusFunctionsOfLattices §§1.2, 3.1 | yes | yes | products; subspace-lattice Möbius function |
| 3.4 | MatricesOverFiniteFields §1.1 | yes | yes | counts of subspaces |

- Source locators checked against the text: 2 (EC1 Proposition 3.12.1(a), p. 333: degree equals the length of the longest chain, leading coefficient `b_(d+2)/d!`, `Z(P, 2) = #P`; EC1 (3.39), p. 319, indexed from `0` to `n`).
- Library declarations: `Order.krullDim`, `Polynomial.degree`, `WithBot.map` resolved by elaboration at the pin; the elaborated type of `stanleyZeta_degree` is `∀ (P) [PartialOrder P] [Fintype P] [Nonempty P], WithBot.map (fun n => ↑n) (stanleyZeta P).degree = Order.krullDim P`, with every binder present.
- Cross-roadmap citations resolved at this head: 5 grouped citations of the two changed sections (table above).
- Automatic checks: every check of the worker passed at this head. Dependency check, rerun: `depcheck: 78 roadmaps, 276 edges, 0 problem(s)`. Section check, rerun: `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning. One-tactic probe: `simp [stanleyZeta]` leaves `stanleyZeta_degree` unsolved, so it is not padding.
- Outside the folder: the diff against main, with the pull request's own folders and record file left out, is empty; `core = true` is present. No unit of this folder changes fingerprint.
- Pull request text: the title's count (fourteen roadmaps) matches the fourteen READMEs added; the row for this roadmap and the citation by FiniteGroupInvariants §5.1 of §3.2 agree with this head; nothing in the description is contradicted by the 15 changed lines.
- Filed text: none found.

Overlap check: read MobiusFunctionsOfLattices, EulerianPosetsAndCdIndex, TuttePolynomialAndArrangements, RegularCellComplexes, CombinatorialConvexPolytopes, FiniteOperatorCalculus; the change adds no object. As before: pair zeta polynomials and chain Hall belong to EulerianPosetsAndCdIndex, interval Möbius values to MobiusFunctionsOfLattices, arrangement characteristic polynomials to TuttePolynomialAndArrangements; the arbitrary-poset Stanley polynomial, whose degree theorem is added, is this roadmap's.

Source independence: changed passages only; 3 passages (the range clause of §3.4, the docstring of `stanleyZeta_degree`, the two sanity-check docstrings) compared with 1 source (EC1), none shared; largest share EC1, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Ehrenborg–Readdy's classification of Eulerian binomial factorial functions uses precisely the reduced Möbius generating series, equation (1.1). Wachs §3.4 uses rank-selected Möbius invariants in poset topology. Both texts were read.

Scope: mainstream mathematics — enumerative combinatorics; headline results and central notions occur in Stanley, Cambridge University Press 2012, verified against the author's text and publisher's front matter. No cited manuscript author or repository owner matches chrisromanmiller; the lowest layer directly extends the pinned incidence algebra.

## Filed text

Filed text: none found.

## Not verifiable

- Rota 1964, DRS 1972, Greene 1973, Aigner 2007, Kung–Rota–Yan, Stanley 1974, Aigner 1979, Stanley 1976: not readable legally, as in the previous review; the change cites none of them anew.
- The cited Axiom and google-deepmind code was not retrieved in this round.

## Source issues

- none

## For the human reviewers

- The first review identified four signatures matching AxiomMath/EnumerativeCombinatorics (commit 21382f1). README's Provenance cites that repository and Apache-2.0; assess attribution and permitted reuse. This round did not repeat the code comparison.
