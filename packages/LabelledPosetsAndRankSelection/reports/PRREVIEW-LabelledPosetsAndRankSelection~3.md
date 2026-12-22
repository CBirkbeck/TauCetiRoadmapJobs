# Review of LabelledPosetsAndRankSelection (pull request #6060 at 2b09c67)
**Verdict:** accepted

**Summary.** Accepted: both findings of the previous review are repaired and the repairs introduce no new defect. The two natural-labelling theorems now assume injectivity of the labelling, with the antichain as a negative-control Check, and the route of §3.3 treats dimension zero separately. There are two small corrections and no format notes, none blocking; the comparison with the cited external formalization remains for a human reviewer.

## C01 — The opening still does not name the result served in the binomial-poset roadmap

The first two sentences of the Summary define labelled posets; the result the roadmap serves appears only in its fifth paragraph (lines 40–42 of `TauCetiRoadmap/LabelledPosetsAndRankSelection/README.md`), and the Summary is unchanged at this head. The consumer states the result in `TauCetiRoadmap/IncidenceAlgebrasAndBinomialPosets/README.md`, §4.5 (lines 664–666): in the Boolean and q-binomial posets the rank-selected Möbius function is a signed sum of `q^(inv w)` over the permutations with a given descent set. The opening could begin: "The rank-selected Möbius formulas for the Boolean and q-binomial posets in IncidenceAlgebrasAndBinomialPosets are sums over permutations with a given descent set. This roadmap supplies the flag-vector formulas they rest on and develops the enumerative theory of `(P, γ)`-partitions."

## C02 — At dimension zero the chain counted by `α(∅)` is the empty chain, not `{0}`

The new sentence of the route of §3.3 (README lines 448–450) names "the one chain `{0}`" as what the left side counts at `n = 0`, `S = ∅`. By the Conventions (line 85) `α(S)` counts the chains whose set of grades is exactly `S`, and the chain consisting of the zero subspace has grade set `{0}`, not `∅`; the one chain with empty grade set is the empty chain. The value `α(∅) = 1` and the rest of the sentence are right. Writing "the empty chain (equivalently the one partial flag `0 = F^0` of type `(0)`)" makes the witness agree with the definition.

## Previous findings

- R01 — repaired: `comajPoly_monic_natDegree` and `deltaChain_iff_reflect` now take `(hγ : StrictMono γ) (hγi : Function.Injective γ)`; §2.4 gains the Check of the constant labelling on the two-element antichain (`W = 2`, `reflect 1 W = 2X`).
- R02 — repaired: "for `n > 0` all parts of `c(n, S)` are positive … For `n = 0` the only set is `S = ∅`, the cut-difference formula gives the composition `(0)`, and both sides are `1`"; its witness chain is misnamed (C02).
- C01 — not repaired: the Summary is unchanged; written again above as C01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 2.4 monic and degree, Lean (`comajPoly_monic_natDegree`) | two-antichain, labels 0,1; two-chain natural; empty poset | words `01`,`10`: comaj 0,1, `W = 1 + X`, monic, degree `1 = C(2,2) − 0`; chain `W = 1`, degree `0 = 1 − 1`; empty `W = 1`, degree `0 = 0 − 0` | holds | none |
| 2.4 palindromy, Lean (`deltaChain_iff_reflect`) | two-antichain injective labels; `{a<b<c, d<c}` natural | δ true, `reflect 1 (1+X) = X+1`; δ false, `W = 1+x²+x³`, `reflect 3 W = 1+x+x³ ≠ W` | holds | none |
| 2.4 new Check (injectivity needed) | two-antichain, `γ ≡ 0` | StrictMono vacuous, not injective; both words `00`, comaj 0, `W = 2`; leading coeff 2, degree 0 ≠ 1; `reflect 1 2 = 2X ≠ 2`; δ holds | Check true, excluded by `hγi` | none |
| 2.4 `uniformlyGraded_iff_orderPoly` (StrictMono only, untouched) | two-antichain, `γ ≡ 0` | no pair `s < t`, so every map counts: `Ω(m) = m²`, as for injective labels; `ℓ = 0`, `Ω(−m) = m² = (−1)² Ω(m)`, uniformly graded true | holds without injectivity | none |
| 3.3 route, `n > 0` | `n = 1`, `S = ∅`; `n = 3`, `S = {1}` | compositions `(1)` and `(1, 2)`, all parts positive; `α = 1 = [1]!/[1]!`; `α = 7 = 21/3` | holds | none |
| 3.3 route and Lean, `n = 0` | `S = ∅` | sorted list `[] ++ [0]` minus `[0]` gives `(0)`; `α(∅) = 1` (the empty chain); product over `range 0` is 1 on both sides; one permutation of `Fin 0`, `Q^0 = 1`; `β(∅) = 1` | values hold; chain misnamed | C02 |

The rows of the previous review, of `b831d87`, stand for every statement the change does not touch.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.4 | GradedPosetsAndGeometricLattices §1.1 | yes | yes | gradings, rank function and maximal chains, README line 104 |
| 3.3 | GradedPosetsAndGeometricLattices §1.4 | yes | yes | `Submodule K V` graded by dimension, README lines 250–253 |
| 3.3 | MatricesOverFiniteFields §§1.1–1.2 | yes | yes | partial flags of type `(a_0, …, a_k)` number `[n]_q!/∏[a_j]_q!`, README lines 121, 149, 159 |
| 3.3 | SieveMethodsAndRookTheory §1.4 | yes | yes | (2.20) and `β_n(S, q)`, README lines 245–257 |
| 3.3 | WordAndPermutationStatistics §§1.1–1.3 | yes | yes | descents, inversions, q-multinomials, README lines 127, 164, 201 |

- Incremental re-review of 14 changed lines since `b831d87`: two README passages (the Check of §2.4, the route of §3.3) and two Lean signatures.
- Elaboration: `Suggested.lean` elaborates with 29 `sorry` warnings and nothing else; a copy with `#check @comajPoly_monic_natDegree` and `#check @deltaChain_iff_reflect` shows both hypotheses in the elaborated types; on the same copy the constant map on a two-element antichain is proved `StrictMono` and not injective, `comaj` of the word `00` is `0` by `decide`, and `reflect 1 (2 : ℤ[X]) = 2 * X` is proved.
- Library declarations opened again: none new; the change uses `Function.Injective`, `StrictMono`, `Polynomial.reflect` as before.
- Cross-roadmap citations resolved at this head: 5 (table above).
- Automatic checks: the targeted build passes; `depcheck: 78 roadmaps, 276 edges, 0 problem(s)`; `sections: 0 finding(s) against 18fd259ddd45 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; no supplier gap. No change outside the pull request's own folders and its fingerprint record; this folder changes no fingerprint of a unit on the base; `metadata.toml` has `math.CO` and `core = true`.
- Pull request text: title and description describe this folder as an added roadmap whose decomposition by linear extensions is owned by SymmetricFunctions §5.2; nothing in the 14 changed lines contradicts them.
- Filed text: none found.

Overlap check: read CombinatorialConvexPolytopes, RegularCellComplexes, EulerianPosetsAndCdIndex, MobiusFunctionsOfLattices, OrderAndChainPolytopes; nothing shared (owners as in the previous review: flag vectors and Hall's theorem EulerianPosetsAndCdIndex, the lower-set theorem MobiusFunctionsOfLattices, the polytope realization OrderAndChainPolytopes); the change adds no object.

Source independence: changed passages only; 2 passages (the Check of §2.4, the `n = 0` sentence of §3.3) compared with EC1 §3.15.4 and §3.13 as read in the previous review: neither case is discussed there, nothing shared; largest share EC1, as before; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Gessel's survey §8.1 connects these flag invariants to Cohen–Macaulay posets; Wachs (2007), §3.4, uses the same rank-selected invariants in shellability and homology. These are enumerative and algebraic combinatorics, supported directly by the texts read.

Scope: mainstream mathematics — combinatorics; Stanley's Enumerative Combinatorics 1, Cambridge University Press, copyright 2012, §§3.13 and 3.15 carries the headline results and central notions. Publisher and year were verified on [Stanley's book page](https://math.mit.edu/~rstan/ec/ec1/).

## Filed text

Filed text: none found.

## Not verifiable

- Stanley 1972, Lemma 6.1 and §§18–19, and Gessel 1984: not readable legally (the AMS pages refuse access), as in the previous review; the change cites neither anew.
- The Axiom Math files at the cited commit and their licence: not retrieved; no file-by-file comparison was made.

Automatic checks set aside as false positives: the check that every backticked name the README presents as its own is declared in `Suggested.lean` flags `flagH_submodule_eq_sum`, which the Source line of §3.3 attributes to Axiom's formalization, not to this roadmap.

## Source issues

- **Error** in EC1 at Theorem 3.15.8, author-version printed p. 345: the series formula is stated without excluding the empty poset; it should require p≥1, or give numerator 1 for the empty poset; affects a stated result.

## For the human reviewers

- Licence/reuse: the Axiom Math files cited in the Provenance table and its Apache-2.0 claim were not checked against commit 21382f1. Compare them with `Suggested.lean` before treating the attribution as a completed reuse audit.
