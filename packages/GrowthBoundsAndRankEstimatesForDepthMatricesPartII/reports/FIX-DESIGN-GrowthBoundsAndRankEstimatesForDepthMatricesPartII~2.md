# FIX-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatricesPartII~2

One review: REV-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatricesPartII (verdict needs_changes). It raised one finding (F01), six small corrections and two format notes. Files changed: `packages/GrowthBoundsAndRankEstimatesForDepthMatricesPartII/design/README.md` and `packages/GrowthBoundsAndRankEstimatesForDepthMatricesPartII/design/plan.json` (two strings). `sources.toml` is unchanged.

## REV-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatricesPartII/F01 (P2) — applied

The finding is right. In OAI26SAC2 line 19323–19328 (Corollary 55.13) and line 19172–19183 (Theorem 55.6), both bullets followed the source's sentences and word order. I rewrote the two bullets of "What the manuscripts state".

- 55.13: "survive closed invariant subspaces, … tensoring the ambient coefficient matrices with a fixed tame idempotent of moderate format …" → "a change-of-coefficients statement: the bounds and identities for matrices stay valid when the coefficients are cut down to a closed subspace that the maps preserve or replaced by a closed subquotient, after complexification, and after the coefficient matrices are tensored with one idempotent, fixed, tame and of moderate format, each of whose entries commutes with the coefficient algebra".
- 55.6: now opens "matrix multiplication makes the propagators an additive category". The selections clause is now "any subset of the paths, through any intermediate depths, may be summed, and the sum for each entry converges unconditionally". The hull, the depth-independent terms and the limits are reworded too.

The comparison sentences that follow are the roadmap's own and are kept. I applied the same fix elsewhere in the section: the 39.3 bullet, which I was editing for C03 anyway, had a 10-word run ("slopes [a, b] give the mixed estimate (a, K) for"), and I reworded that clause. A mechanical word-run count against the source passages now gives at most 6 consecutive words for 55.6, 3 for 55.13 and 5 for 39.3. The 55.6 run is "paths by the largest absolute intermediate", in the roadmap's own comparison sentence.

## REV-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatricesPartII/C01 (small correction) — disputed

The correction rests on a premise that is false: that the supplier has no README anywhere. GrowthBoundsAndRankEstimatesForDepthMatrices has a design README on the board, in the open board pull request "[Design] GrowthBoundsAndRankEstimatesForDepthMatrices: submission", #50421, at head 926963b (read with `gh api …/contents/packages/GrowthBoundsAndRankEstimatesForDepthMatrices/design/README.md?ref=926963b`).

- In that design, 1.1(a) defines ℓ, allowances and the four classes. It also has, as a bullet of clause (a): "ℓ is even, nondecreasing in |x|, zero at 0, and satisfies ℓ(x + y) ≤ ℓ(x) + ℓ(y), ℓ(xy) ≤ ℓ(x) + ℓ(y), ℓ(x) ≤ |x| and ℓ(exp x) ≤ 1 + |x|".
- So the pointer "its 1.1(a)" in the Conventions and "1.1(a): … the rules ℓ even …" in the supplier contract are exact. "Its 1.1" would be less precise.
- The review's reading is true of the supplier's filed §1, which has these rules in its Route (filed line 49). The design moved them into clause (a).
- The ids are those of the supplier's design, not expectations: 1.1, 1.3, 3.13 and the clauses used (1.1(b)(i)–(vi); 1.3(a), (c), (d); 3.13(a), (b), (c)(i)–(v)). That design numbers its sections continuously (1.1–1.6, 2.7–2.12, 3.13–3.15).

I added no sentence calling the ids expectations: such a sentence would be process narrative in the README, and the package stage makes every citation follow the supplier's README in any case.

## REV-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatricesPartII/C02 (small correction) — applied

Verified in OAI26SAC2 line 19172–19180, printed page 391. Sentence 1 is the additive category, sentence 2 the rule (55.2), and sentence 3 the graph with the hull. In the 4.22 status line, "the second sentence of Theorem 55.6" → "the third sentence of Theorem 55.6". The same pointer in plan.json (4.22 locator) was corrected too.

## REV-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatricesPartII/C03 (small correction) — applied

Verified: OAI26SAC3 line 13392–13393 ("functor H → H∞"), Lemma 39.2 at line 13358 (H∞ = the mixed matrices), and Theorem 38.3 at line 13178–13179 (H a category of depth matrices). In the 39.3 bullet, "is entrywise a functor between the two categories of mixed matrices" → "gives, entrywise, a functor from the depth matrices over the coefficient category to the mixed matrices".

## REV-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatricesPartII/C04 (small correction) — applied

Verified against 3.11(b). The Summary's definition now reads: "a family of matrices F_i : X_i → Y_i has the depth weight D_S(u, l, r, w) when the shapes of the X_i and of the Y_i have format over u (their counts of indices of absolute depth at most n are of moderate size in |u_i| + ℓ(n)), the labels l_i are regular over u (a, b and log K polynomially bounded in u), and every entry …". The two parentheticals restate 0.5(b) and 2.10(a), because the Summary defines neither word.

## REV-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatricesPartII/C05 (small correction) — applied

Neither later Part is on main, in the open roadmap pull requests, in ORDER.txt or among the board packages (checked). "Not treated here": "…, which belong to GrowthBoundsAndRankEstimatesForDepthMatricesPartIII; … which belongs to …PartIV" → "Rank bounds, projector counts, rank categories and the reconstruction of decaying rows are outside this roadmap; planned as GrowthBoundsAndRankEstimatesForDepthMatricesPartIII (…) and GrowthBoundsAndRankEstimatesForDepthMatricesPartIV (…), the later parts of the family." No other sentence gives these Parts ownership. The Summary's end-goal chain and the Downstream consumers only name them as consumers.

## REV-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatricesPartII/C06 (small correction) — applied

In Downstream consumers, the Part III entry now ends "… tail-continuous matrices and rank maps (its §§2(c), (d) and 13 in the family's numbering)". This follows filed §2 Relation and Known sources. The matching consumer entry in plan.json has the same parenthesis. The pointer stays outside every `*Needs:*` line and Dependencies paragraph, so it makes no edge: the depcheck edge count is unchanged at 1120.

## REV-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatricesPartII/N01 (format note) — disputed

The signed form is refused while the supplier is neither on the content repository's main branch nor in an open roadmap pull request. It is only a board design, and the content tools cannot read it. Test: on a scratch copy of this README I signed all 24 bare citations (`GrowthBoundsAndRankEstimatesForDepthMatrices §1.1`, …) and ran the brief's section check. It gave `sections: 20 finding(s)`, all of the form:

```
UNRESOLVED: TauCetiRoadmap/GrowthBoundsAndRankEstimatesForDepthMatricesPartII/README.md:161: GrowthBoundsAndRankEstimatesForDepthMatrices §1.1: no roadmap has that name
```

The findings are on the Needs lines of 0.5, 1.6, 1.7, 1.20, 2.10, 3.11, 3.12, 4.14, 4.15 and 4.16, and UNRESOLVED blocks. The bare form gives `sections: 0 finding(s)`. The review itself confirms that the bare form, written as the full name before each id, is read as the named roadmap's ids, so no edge is lost. The signs go back once the supplier has an open roadmap pull request or is on main.

## REV-DESIGN-GrowthBoundsAndRankEstimatesForDepthMatricesPartII/N02 (format note) — applied

The note is right: the J_i lie in the universe w of the weight system's index sets, the largest for which the family over the pairs is a family of S. I changed the titles "### 1.20 Series over index sets of any universe" and "### 3.21 Finite-sum rules over index sets of any universe" to end "… of the universe of the weight system". The same wording was corrected in How to read the build and twice in Scope and ownership. The ids and subjects are unchanged, and no other roadmap cites these headings: the design is not on main.

## Question for the author (4.22, format of the X_(i,t_i))

No edit was made. The answer: the two format hypotheses matter only for the i with no path of positive length. For such an i, P_i is empty (then G_i = 0 still needs both formats, by 3.11(b)) or consists of the empty path (then s_i = t_i). For every other i, some edge leaves s_i and some edge enters t_i. Choosing one such edge for each i and reindexing the edge family's formats along i ↦ (i, e(i)) (0.5(b)) gives both formats on that subset of I, and 0.5(b)'s gluing joins it with the rest. Stating the hypothesis for every i is simpler and costs nothing.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Summary, depth weight (C04) | against 3.11(b), 0.5(b), 2.10(a); I a point, u = 0, shapes ℤ with d = id; shapes {1, …, a} at depth 0 with u = 0 | ℓ(2n + 1) ≤ log 3 + ℓ(n): format holds; count a at radius 0 unbounded while u = 0: format fails, so such a family has no depth weight over u = 0 under the new wording, as in 3.11(b); labels (0, i, 1) over u = 0 are not regular (b = i), so excluded, as 2.10 Checks | agrees with 3.11(b) | the clause added |
| Summary, chain estimate (unchanged) against new definition | 4.16(c), 4.17(b) | the end formats come from (X) and 0.5(c), regularity of m from (M) | consistent | none |
| 4.22 status, sentence count (C02) | OAI26SAC2 Theorem 55.6, p. 391 | sentences 1 (category), 2 ((55.2)), 3 (graph, hull) | third | corrected |
| 39.3 bullet (C03) | OAI26SAC3 Theorem 38.3, Lemma 39.2, Theorem 39.3 | H = depth matrices (38.3), H∞ = mixed matrices (39.2), functor H → H∞ (39.3) | from depth matrices to mixed matrices | corrected |
| 55.6 bullet (F01) | against 2.8(b), 2.8(c) and the source | (55.2): (I_1, K_1), (I_2, K_2) ↦ (I_1 + I_2, max(K_1, e^(−inf I_1)K_2)) = 2.8(c) with l first; hull of [0, 1], [2, 3] with budgets 1, 5 is (0, 3, 5) = 2.8(b) join | reading unchanged | reworded |
| 55.13 bullet (F01) | against the source | four operations: closed invariant subspace, closed subquotient, complexification, tensor with a fixed tame idempotent of moderate format commuting with the coefficient algebra | all four kept | reworded |
| 1.20, 3.21 titles (N02) | J_i in universe w versus a larger universe w′ | Σ_i J_i lies in universe max(w of I, w′); a family of S needs index sets in w, so w′ ≤ w is forced | "universe of the weight system" is exact | retitled |
| Scope, Part III/IV (C05) | ORDER.txt, content main, open PR list, board packages | no match for either name in any of the four | "planned as" form | reworded |

## Checks

Dependency check (after the edits):

```
candidate: GrowthBoundsAndRankEstimatesForDepthMatricesPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartV (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1120 edges, 0 problem(s)
```

This is the same as before the edits (1120 edges, 0 problems). No UPWARD or CYCLE line.

Section check (after the edits):

```
sections: 0 finding(s) against c36cd47df887 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Also run: `roadmaps resolve` on the README found no cross-roadmap citation or Lean name anywhere; the worker's process-residue scan returned `[]`; plan.json still parses. No gate failures were listed for this round. The design has no `Suggested.lean`, so there was nothing to elaborate.

## For the maintainer

- No name that other roadmaps cite changed. The ids of all sections are unchanged. Only the headings of 1.20 and 3.21 changed their words, and nothing cites them.
- The supplier GrowthBoundsAndRankEstimatesForDepthMatrices has a design on the board (board pull request #50421, head 926963b), and this roadmap's ids 1.1, 1.3 and 3.13 agree with it. The review listed those ids as "not verifiable".
- Ownership against open pull requests: no construction was added in this round, so nothing new needed an owner check.

## Filed text

| Filed section | Where in the roadmap | Status |
| --- | --- | --- |
| §2 Summable matrices (its Relation: Part III §§2(c), (d) and 13) | 0.2; the pointer in Downstream consumers | reworded; the Part III section ids are now carried there (C06) |
| §18 Comparison with the manuscripts (S2 Thm 55.6, S2 Cor. 55.13, S3 Thm 39.3) | What the manuscripts state | reworded (F01, C03); C03 brings the 39.3 bullet back to the filed "entrywise H → H∞" |
| Preamble (scope of Parts III and IV) | Scope and ownership | reworded (C05), the same content as filed |

## Beyond the filed text

Nothing new. The Summary clause of C04 repeats 3.11(b), and the N02 titles describe the existing sections 1.20 and 3.21, which the design had already added.

## Doubts about the filed text

None new.
