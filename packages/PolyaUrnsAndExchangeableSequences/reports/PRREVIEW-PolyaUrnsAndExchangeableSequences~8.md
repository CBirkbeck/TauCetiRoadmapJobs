# Review of PolyaUrnsAndExchangeableSequences (pull request #9390 at fe954ad)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 70 changed lines since `c456863`. The change adds one section, 1.6, at the end of Layer 1, with its theorem in `Suggested.lean`. I checked its statement, route, Lean signature and five Checks; the urn Check holds exactly on every event of the σ-algebra for `n ≤ 4`. The mathematics is right, but there is one finding. 1.6 is a lemma about finitely exchangeable families in any measurable space. This urn roadmap neither needs it nor owns that subject, and its one consumer uses it in no route, so it is not a supplier addition. There is also one small correction to the description and one format note. Nothing is left for a human to decide.

## R01 (P2) — Section 1.6 is a general lemma of finite exchangeability that this urn roadmap does not need and does not own, and its only consumer uses it in no route, so it is not a supplier addition

A reader of this roadmap, or a later roadmap looking for the prediction identity, finds a general result about exchangeable families in Layer 1, "the law of the draws" of the urn. The roadmap's own Scope paragraph contradicts that place. It says the roadmap "owns the Pólya urn with finitely many colours: the six definitions of the Conventions and the sixteen theorems 1.1–4.2" (lines 731–732), and that it restates none of the library of the completed Exchangeability roadmap (line 739). Ownership of finite-exchangeability results would then be split between that roadmap and this one.

The evidence:

- The statement of 1.6 uses no object of this roadmap: it holds for any measurable space `S` and any `X` with `ExchangeableAt μ X n`. Its `*Needs:*` line cites 1.2 only "for the urn of the Checks", and no section of this README cites 1.6.
- Its subject is finite exchangeability. The completed Exchangeability roadmap defines `ExchangeableAt` in its Layer 0 and holds the finite results in its Layer 8. Tau Ceti already has the case `k = 0` conditioned on the mean alone: `TauCeti.Probability.ExchangeableFamily.isRelativeCondExp_sampleMean` (`TauCeti/Probability/Exchangeability/SampleMean.lean`).
- ExtractionOfGaussianFlagsPartVI, the one consumer, calls 1.6 "written for this roadmap" and says "no route above uses it" (its Scope and ownership, line 552, and its supplier-contract entry, line 637). It cites 1.6 only in the Classification paragraph of its 4.12, and that section's `*Needs:*` line does not name it.

A supplier addition supplies a statement that a consumer needs, in the supplier layer whose subject the statement is. When the owner of that subject is a completed roadmap, the consumer states the result in a section of its own and says where it belongs.

The smallest change is to take 1.6, the theorem `exchangeableAt_condExp_ae_eq_blockMean` and its import line out of this folder, which leaves the folder as it is on `main`. If ExtractionOfGaussianFlagsPartVI keeps the comparison in its 4.12, it can either:
- state the identity in a section of its own, with a sentence saying that it belongs with finite exchangeability in the completed Exchangeability roadmap; or
- compare its argument with Tau Ceti's `ExchangeableFamily.isRelativeCondExp_sampleMean`.

If this roadmap is instead meant to own general results on finitely exchangeable families, that needs a revision of its Summary and Scope paragraph, which a supplier addition cannot make. The mathematics of 1.6 needs no change.

## C01 — The description does not say which section it adds to this roadmap, or that the consumer uses it in no route

The description says only: "Supplier additions: `TauCetiRoadmap/PolyaUrnsAndExchangeableSequences` (new sections at the end of a layer, cited from this roadmap; nothing else in those folders changes)". The head adds one section and one theorem, and the consumer cites the section only for comparison. Text that would be right: "Supplier addition: PolyaUrnsAndExchangeableSequences §1.6, *A prediction identity for finitely exchangeable families*, at the end of its Layer 1, with the theorem `exchangeableAt_condExp_ae_eq_blockMean` in its `Suggested.lean`. This roadmap compares its 4.12 with it and uses it in no route." If R01 is repaired by moving the section, the line goes.

## N01 — If 1.6 stays, the dependency lists do not name the declarations it uses

The lists in question are Layer 1's Dependencies paragraph (lines 275–281) and the lists `### From Mathlib` and `### From Tau Ceti`. The missing declarations are `MeasurableSpace.invariants`, `MeasureTheory.condExp_condExp_of_le`, `TauCeti.Probability.ExchangeableAt` and `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq`, together with `ExchangeableFamily.isRelativeCondExp_sampleMean` from the last Check. A sentence appended at the end of each list would keep them complete.

## Previous findings

The previous report (r7, of another pull request) had no finding. Its two format notes concern untouched text that this change does not affect (the Gamma identity of the Conventions and the Layer 2 example), so they are not repeated.

## Filed text

Filed text: none found.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.6 identity, first Check (two fair signs) | `n = 2`, `k = 0`, `h = id`, events `{X0 ≠ X1}` and `{X0 = X1 = 1}` | `E[X0; ≠] = (1 − 1)/4 = 0`, `E[(X0+X1)/2; ≠] = 0`; on `{1,1}`: `1/4` and `1/4` | true | none |
| 1.6 identity, fourth Check (urn) | weights `(1, 2)`, `h = (−1, 3)`, `n ≤ 4`, every `k < n`, every orbit of the stabiliser of `0..k−1` | 68 orbit events, all equal exactly; for example `n = 3`, `k = 1`, orbit `{001, 010}` (word probabilities `1/15` each): `2/15` and `2/15` | true | none |
| 1.6 needs exchangeability (second Check) | constants `X0 = 1`, `X1 = 0`; also the law `½δ(1,0) + ½δ(0,0)` | ℐ trivial, `E[X0 \| ℐ] = 1` against mean `1/2`; second law, orbit `{01, 10}`: `1/2` against `1/4` | Check true; hypothesis needed | none |
| 1.6 at `k = n − 1` (third Check) and at `n = 1` | stabiliser of `0..n−2` in `S_n` | the stabiliser is trivial, so every measurable `B` is invariant; `(n − (n−1))⁻¹ = 1`, and both sides are `h(X (n−1))` | true | none |
| 1.6 integrability clause | `n = 2`, `k = 1`, `i = 0` | the swap `(0 1)` lies outside the stabiliser but is a permutation of `Fin 2`, so `X0` and `X1` have the same law and `h∘X0` is integrable | true; uses every permutation | none |
| 1.6 past clause | urn `(1, 2)`, `n = 2`, `k = 0` (trivial past) | `E[h(X0)] = −1/3 + 2 = 5/3`, `E[(h(X0)+h(X1))/2] = 5/3`; `D × S^{n−k}` is invariant under the stabiliser | true | none |
| 1.6, fifth Check (against Tau Ceti) | `k = 0`, `M = g∘Y` with `g` symmetric | `σ(M) ≤ ℐ`, and the tower property gives `M`; `IsRelativeCondExp` agrees with `condExp` for integrable `f` (`IsRelativeCondExp.ae_eq_condExp`) | true | none |
| Lean `exchangeableAt_condExp_ae_eq_blockMean` against README | elaborated type | binders `Ω S`, probability `μ`, `hX`, `hexch`, `hk`, `hh`, `hint`; conclusion is the conjunction; ℐ is `comap Y (⨅ p, invariants (· ∘ p))`, with `p` fixing `i < k` | match; no binder lost | none |
| Scope sentence, line 731 (R01) | count of theorems | 1.1–1.5, 2.1–2.4, 3.1–3.5, 4.1–4.2: `5+4+5+2 = 16` on `main`, `17` with 1.6; 1.6 lies outside "the Pólya urn" | contradicted | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6 | (no other roadmap) | — | — | its `*Needs:*` cites only 1.2, Mathlib and Tau Ceti |

- Downstream use: ExtractionOfGaussianFlagsPartVI's contract entry for §1.6 has 7 clauses. The probability μ, the measurable `X_i`, `ExchangeableAt`, `k < n`, measurable `h` with `h(X_k)` integrable, the conclusion for ℐ, and the past clause → each is provided by 1.6 as stated. "Invariant under the permutations of `k, …, n − 1`" is the same group as the stabiliser of `0..k−1`. The consumer uses it in no route.
- Filed text: none found.
- Source locators checked (untouched text; the change adds none): Pemantle2007 Theorem 2.1 on p. 5 (line 192), Lemma 2.5 and (2.5) on p. 7 (lines 309, 320), the construction on pp. 4–5; Polya1930 pp. 135–136 (printed 136 at line 762); WagenmakersZabellGronau2024 eq. (1) and `(n + 1)/(n + z′ + 1)` in the paragraph after it (lines 55–61).
- Library declarations opened at the pins:
  - Tau Ceti: `ExchangeableAt` (`TauCeti/Probability/Exchangeability/Basic.lean`), `condExp_comp_ae_eq_of_pair_law_eq` (`TauCeti/MeasureTheory/Function/ConditionalExpectation.lean`), `ExchangeableFamily.isRelativeCondExp_sampleMean` (`.../Exchangeability/SampleMean.lean`), `IsRelativeCondExp` (`.../ConditionalExpectation/Relative.lean`), `blockLaw`, `prefixLaw`.
  - Mathlib: `MeasurableSpace.invariants`, `ae_eq_condExp_of_forall_setIntegral_eq`, `condExp_condExp_of_le`.
  - No finite statement of 1.6 for `k > 0`, or given the invariant σ-algebra, is in either library. Tau Ceti's `ExchangeableSigma/*` and `Exchangeability/CondExp.lean` work on path space and the tail.
- Cross-roadmap: four citations of §1.6 in ExtractionOfGaussianFlagsPartVI (lines 11, 416, 552, 637) resolved; I read Layers 0, 4 and 8 of the completed Exchangeability roadmap.
- Automatic checks:
  - Dependency check: `depcheck: 165 roadmaps, 936 edges, 0 problem(s)`.
  - Section check: `sections: 0 finding(s) against c4568638a495`.
  - Supplier gaps: 0. Fingerprints: no unit of this folder changes.
  - The full gate, run under the consumer's name, accepts the addition's placement with nothing outside the folders. Run under this roadmap's name, it counts the consumer folder's three files as outside the folder, but that folder is the pull request's own.
- Elaboration: `lake env lean` on `Suggested.lean` gives 17 `sorry` warnings and nothing else. The elaborated signature of the new theorem matches the README.
- Outside the folder: only ExtractionOfGaussianFlagsPartVI, the pull request's own folder, changes. The other open pull request that changes this folder has README and `Suggested.lean` equal to `main` and merges cleanly.

Overlap check: read Exchangeability (completed), FiniteSamplingDiscrepancy, ConjugatePriorsAndPosteriorUpdates, ExchangeablePartitions and ExchangeableHypergraphs. None states 1.6. Finite exchangeability, its subject, is owned by the completed Exchangeability roadmap (R01). Nothing else is shared.

Source independence: changed passages only. I compared 8 passages of 1.6 (the statement, the route, the `*Needs:*` line and the five Checks) and the docstring of its theorem with Tau Ceti's `SampleMean.lean` module docstring and Pemantle2007 §2.2. None is shared, and 1.6 cites no source. The largest share is Pemantle2007, cited in 10 of the layers' source lines, and the change adds no locator. No layer is added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–3 state, for finitely many colours, Pemantle (2007) Lemma 2.5 and Theorem 2.1 and Blackwell and MacQueen's (1973) Dirichlet limit: the base case of the reinforcement processes Pemantle's survey treats. The added 1.6 brings no link of its own. This rests on the README's References and on Pemantle2007 §§2.1, 2.2 and 4.2 as read.

Scope: mainstream mathematics — Pemantle, Probability Surveys 4 (2007) 1–79 (venue on the text's first page), Pólya, Ann. Inst. H. Poincaré 1 (1930) 117–161 (Numdam copy read), and Blackwell–MacQueen, Ann. Statist. 1 (1973) (not opened). The added 1.6 cites no source and is derived in the text; a maintainer ruled this pull request in scope.

## Not verifiable

- Durrett, *Probability: Theory and Examples*, §§4.3.2 and 4.7 (untouched citations): no text in the sources cache.
- Blackwell and MacQueen (1973), Theorem 1: cited through Pemantle §4.2; the article was not read.
- A refereed statement of 1.6 for `k > 0`: the section cites none. I checked its derivation instead and opened no source for it.

Automatic checks set aside as false positives: the scan for TeX syntax outside code flagged `∑_{k ≤ i < n}` in the fourth Check of 1.6 (lines 259–260), but it lies inside a code span that wraps a line break and renders as code.

## Source issues

- none

## For the human reviewers

- none
