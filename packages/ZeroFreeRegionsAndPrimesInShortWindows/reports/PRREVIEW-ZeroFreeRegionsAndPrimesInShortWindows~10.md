# Review of ZeroFreeRegionsAndPrimesInShortWindows (pull request #3298 at 11fa869)
Folder: `TauCetiRoadmap/ShortGRH/ZeroFreeRegionsAndPrimesInShortWindows/`
**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `2d8dc9a`, and this round read the pull request's title and description against the head. The folder is accepted, with no finding. The description now names the five suppliers that Layer 4 adds, and every sentence it has about this folder was checked against the README; one small correction remains (its summary bullet says "imply" where 4.4 (b) and 4.1 (b) give 1.3 and 1.4 with another power of `l` or beyond another threshold), and three format notes are carried, none blocking. Two points are left to the human reviewers, as before.

## C01 — The description's bullet says that the convexity bound implies the bounds of 1.3, where 4.4 (b) gives them with another power of `l`

A reader of the description expects Layer 4 to derive the statements of Layers 1–3 as they stand. The bullet for this folder reads "the convexity bound, the functional equation and the theta transformation imply the bounds of 1.2, 1.3 and 3.2 (a) (4.4)". At this head 4.4 (b) (README line 808) gives `|f_χ(s)| ≤ l^κ` and `|f_χ′(s)| ≤ 2l^{κ+1}` with an absolute `κ ≥ 2`, "1.3 (b), (c) with `l^κ` and `2l^{κ+1}` in place of `l²` and `2l³`". The route of 4.4 (b) cannot give `κ = 2`: it bounds the primitive part by `e²(1 + l)` and the deleted Euler factors by `exp(e·(log l + C)/log 2)`, a constant times `l^{e/log 2}` with `e/log 2 = 3.92…`, so its power is about `4.92`. In the same bullet, "implies the region of 1.4 (4.1)" is 4.1 (b) (line 637): 1.4 (b) for `l ≥ max(l₁, 10¹⁰)` with an absolute `l₁`, and 1.4 (c). Also 1.2 is a statement about zeros, not a bound.

Text that would be right: "The classical zero-free region, with its possible exceptional zero, implies 1.4 (b) for all `l` beyond an absolute bound and 1.4 (c) (4.1); … the functional equation, the convexity bound and the theta transformation imply 1.2, the bounds of 1.3 (b), (c) with another fixed power of `l`, which serves 1.4 as well, and 3.2 (a) (4.4)."

## N01 — The route of 4.2 (a) uses the definitions of OneSidedPrimeSumBoundsAndAdmissibleData §0.1, which the *Needs:* line of 4.2 does not name

Carried from the previous review. The route takes `λ_q`, `G_q`, `c_q` and `R_q` from that section (README line 670), and the *Needs:* line (line 717) lists 2.1, 2.2, AnalyticNumberTheoryPartI §0.32 and `legendreSym`. That roadmap consumes this one, so naming §0.1 as a need would make the two cite each other. The four definitions are short; would the author write them in a clause of 4.2 (a), so that the route reads without the later roadmap?

## N02 — 4.4 (c) has no Check that pins the root number against its conjugate

Carried from the previous review. A real character cannot tell `ε(χ)` from `ε(χ̄)`. For the odd quartic character modulo 5 with `χ(2) = i`, at `t = 0.3`, both sides of `θ_χ(1/(5t)) = ε(χ)θ_χ̄(t)` equal `0.134733 + 0.004081i`, while `ε(χ̄)θ_χ̄(t) = 0.063904 − 0.118684i`. This would make a Check.

## N03 — The Origin of 3.2 cites Davenport without the locator that 4.4 gives

Carried from the previous review. 4.4 (line 776) reads "2nd edition (1980), chapter 9"; the Origin of 3.2 (line 409) cites the same book for the same formula with no edition or chapter.

## Questions for the author

- Carried from the previous reviews: does Jutila (1975) or Heath-Brown (1995) state a zero-density estimate over real primitive characters of conductor at most `D` that saves a power of `D` at every `σ > 1/2`, and does it or its method cover the twists `ψ·(·/d)` by a fixed `ψ`? Then 4.3 (c) could name it for the range near `1/2`. What stopped me: no legal copy of either paper.

## Previous findings

The previous review, of `2d8dc9a`, had no finding. Its small correction and format notes:

- C01 — repaired: the description now has "ZeroFreeRegionsAndPrimesInShortWindows gains five suppliers, all on main, which only the *Needs:* lines of its Layer 4 name: ZerosOfLFunctions (§§4.4, 6.2, 6.4), AnalyticNumberTheoryPartI (§§0.30, 0.32, 0.33, 1.7, 3.17), …"; each section is on those *Needs:* lines.
- N01 — not repaired: the route of 4.2 (a) reads "With `λ_q`, `G_q`, `c_q` and `R_q` as in OneSidedPrimeSumBoundsAndAdmissibleData §0.1". Written again as N01.
- N02 — not repaired: 4.4 (c) has no Check. Written again as N02.
- N03 — not repaired: the Origin of 3.2 reads "adapted from Davenport, *Multiplicative Number Theory*, and Montgomery and Vaughan". Written again as N03.

## Verified sound

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| 4.4 (b), cited by the description as "imply the bounds of … 1.3" | exponent at `η = 1/l`, `σ ≥ 1 − 1/l`; `q′ ≤ e^l`, `|s| ≤ 3e^l`; deleted factors | exponent `≤ 1/l`, `(e^{2l})^{1/l} = e²`, `ζ(1 + 1/l) ≤ 1 + l`; factors `≤ C·l^{e/log 2}`, `e/log 2 = 3.9217`: power `≈ 4.92 > 2` | 4.4 (b) holds; the description's sentence is C01 |
| 4.1 (b), cited as "implies the region of 1.4" | `q ≤ e^l`, `|s| ≤ e^l`; `l = 10¹⁰` | `q(|Im s| + 3) ≤ e^{2l+2}`; needs `l^{−25}(2l + 2) ≤ c₁`: `2·10^{−240}` at `10¹⁰`; threshold `max(l₁, 10¹⁰)` | holds for large `l`; see C01 |
| 4.2 (a), `𝓔_q` "a sum of Chebyshev functions over residue classes that it defines" | `q = 1`, `d = 3`, `t = 10`: `ψ(t) − ψ(t; 1, 3) + ψ(t; 2, 3) − t` against `Σ_{n≤t} λ₁(n) − t` | both `−1.811311` | the description's sentence holds |
| 4.3 (b), (c), "the range it does not reach" | `β = 4/5`; `β = 1/2 + 9δ` | `(5 + ε)/5 = 1 + ε/5 > 1`; `(5 + ε)(1/2 − 9δ) ≤ 1 − δ/2 ⇔ δ ≥ (3 + ε)/(89 + 18ε)`, limit `3/89 = 0.033708` | holds |
| Description counts | all folders of the family at this head | 22 layers titled "Comparison with the standard theory", 122 sections in them, 243 paragraphs "In standard terms" (4 and 5 here); 7 `Suggested.lean` changed, no `metadata.toml` | as the description says |

The rows for the statements the change does not touch stand as in the previous review, of `2d8dc9a`.

- Description sentences about this folder checked against the head: 9 (the summary bullet, the supplier bullet's three sentences, the three bullets on OneSidedPrimeSumBoundsAndAdmissibleData 3.7 and 6.2, the sentence on exceptional zeros under "How it was checked", the list of roadmaps); 8 hold, one is C01. The title's "22 roadmaps" holds.
- Cross-roadmap citations resolved: 19 section headings on main (ZerosOfLFunctions §§4.4, 6.2, 6.4; AnalyticNumberTheoryPartI §§0.18, 0.30 with §0.30a, 0.32, 0.33 with §0.33a, 0.34, 1.7, 3.17; ExplicitZetaBounds §§3.2, 8.4; RiemannHypothesisStatementsAndConsequences §9.4; HalfIntegralWeightModularForms §4.1; AnalyticNumberTheoryPartII §5.29; AnalyticNumberTheoryPartIII §12.1; QuadraticTwistSelectionOverPrimes §2.7c; ClassicalArithmeticCompletion §§1.5, 1.6). At the merge base the five roadmaps the description calls new suppliers were named in remarks only, on no *Needs:* line.
- Sibling sections at this head: OneSidedPrimeSumBoundsAndAdmissibleData §0.1 (line 142), §0.2 (*Needs:* line 224 names 3.5 here), §3.7 (*Needs:* line 811 names 2.2), §6.2 (*Needs:* line 1150 names 2.1 and 1.4; line 1147 cites 4.2 (a) with "the route does not use that theorem"); it names AnalyticNumberTheoryPartI nowhere. ThetaFunctionsAndUnitsOfCMLattices §5.4 and IdelicReciprocityCountsAndCyclotomicClassGroups §10.2 keep their numbers after the renamings since `2d8dc9a`.
- Files changed since `2d8dc9a`: nine, all in sibling folders of the family and its index; none mentions this roadmap in a changed line.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 351 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: six `declaration uses sorry` warnings and nothing else; the file is unchanged.
- Record: Layers 1–3 keep their ids and titles against the merge base; Layer 4 is added; no heading and no Lean declaration is removed.
- Overlap check: read RieszSumsOverPrimesAndExceptionalZeros, QuadraticTwistSelectionOverPrimes, RiemannHypothesisStatementsAndConsequences (the last through its §9.4, which 1.2 and 4.4 cite); nothing shared. No open pull request other than this one changes the folder; the folder's text is as the previous review read it.

Source independence: changed passages only; 0 passages compared with a source text, since the folder did not change and the description cites no source; Montgomery–Vaughan and Davenport have no legal copy. Largest share: Montgomery–Vaughan, 11 of 20 source citations. No layer was added, removed or reordered since `2d8dc9a`, so the arrangement was not compared again; that book's table of contents was not opened.

Research link: the roadmap supplies the analytic inputs of [ShortProof]'s route to the Riemann hypothesis for Dirichlet L-functions; Layer 4 ties them to the classical zero-free region with exceptional zero and Siegel–Walfisz (Montgomery–Vaughan 2007), Rademacher's convexity bound and the density estimates of Jutila and Montgomery. Rests on the README and the supplier sections read.

## Not verifiable

- Montgomery and Vaughan, *Multiplicative Number Theory I* (2007): Theorem 11.3 (4.1), §10.1 and Corollaries 10.3, 10.8 (4.4, 1.2), Lemma 10.15 (1.3), Corollary 11.19 (4.2). No legal copy; the seeded sample falls on unchanged passages and was not read against it.
- Davenport, *Multiplicative Number Theory*, 2nd edition (1980), chapter 9 (4.4): no legal copy.
- Jutila (1975) and Heath-Brown (1995) (the question above): no legal copy.
- The description's sentences on the generated umbrella (the counts of areas, roadmaps and items with and without the other pull request it names): not about this folder, and not recomputed.

## Source issues

- none

## For the human reviewers

- Not tested: Montgomery–Vaughan, *Multiplicative Number Theory I*, has the largest share of the source citations (11 of 20) and could not be read legally; the Origins of 4.1, 4.2 and 4.4 were not compared with it.
- Scope: 4.1 (c) and 4.2 name AnalyticNumberTheoryPartI §0.34, on main, which states as a target `(1 − β)log q ≥ c_LS` for every real primitive character. This README treats it as a supposition and uses it nowhere.
