# Review of RankZeroOneBSDPartII (pull request #4867 at ad68709)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 2 changed lines since `a0d9a08`. The changed line is the `gap:quadratic-analytic-factorization` contract, which now credits EllipticCurveModularity R29.6 "Quadratic base change factorization" with the factorization and central orders. I checked that unit at this head, the *Needs:* lines of §§1.1, 2.3 and 3.1 that use the contract, and their CGLS locators. The credit to R29.6 is accurate. One finding (P2): the only thing the contract still asks for, the root sign −1 when every prime of the conductor splits in K, is already stated by GrossZagierAndArithmeticHeights §8.3 on `main`, so the gap should be closed with citations like the other gaps this pull request closes. There is one format note on untouched text and no small corrections. One point is left for the human reviewers.

## R01 (P2) — The narrowed contract asks EllipticCurveModularity for the root sign −1 under the Heegner hypothesis, and GrossZagierAndArithmeticHeights §8.3 already states it

Once this merges, the declared gap still reads as open work for EllipticCurveModularity. That roadmap would then plan a second statement of a sign that another roadmap on `main` already owns, and §§1.1, 2.3 and 3.1 would keep citing a gap even though their suppliers are complete. The sentence added to the contract (line 518) says "this contract is for the rest: the root sign −1 for an imaginary quadratic field in which every prime dividing the conductor splits". GrossZagierAndArithmeticHeights §8.3, "Matching local signs force the global sign −1", already gives this in its Consequences paragraph: for F = ℚ, χ = 1 and every prime of N split in K, Σ(A,1) = {∞}, so ε = −1 and L(E/K,1) = 0. The sign also follows in R29.6's own normalization. The new unit's item (3) gives Λ(E_K,s) the sign w_E·w_(E^K). EffectiveClassNumbers §2.3 states w(E^D) = χ_D(−N)w(E) for D prime to N. Under the split hypothesis χ_D(−N) = χ_D(−1)χ_D(N) = (−1)(+1), so the sign is −1. Both roadmaps are on `main` at the merge base, both come earlier in the merge order, and this README already consumes GrossZagierAndArithmeticHeights (§§0.1, 8.14, 8.18, 8.19) and cites EffectiveClassNumbers §2.8. §2.3 does not even need the sign: GrossZagierAndArithmeticHeights §8.18, already on its *Needs:* line, says the trace point has infinite order exactly when ord_(s=1) L(E/K,s) = 1.

The smallest repair closes the contract, as this pull request does for the other gaps it closes. In the contract (line 518), replace the "What EllipticCurveModularity must provide (gap:quadratic-analytic-factorization)" sentence and the appended sentence by a citation sentence. For example: "EllipticCurveModularity R29.6 “Quadratic base change factorization” states the factorization of the base-change L-function with all its Euler factors, finite additive central orders and the sign w_E·w_(E^K); GrossZagierAndArithmeticHeights §8.3 states that this sign is −1 when K is imaginary quadratic and every prime dividing N splits in K." Then, in the *Needs:* lines of §1.1 (line 111) and §3.1 (line 219), replace the gap token by EllipticCurveModularity R29.6 “Quadratic base change factorization”. In §2.3 (line 192), replace it by GrossZagierAndArithmeticHeights §8.3. Layer 3's Dependencies (line 260) would name the unit instead of the "contract".

## N01 — Untouched text: `TauCetiRoadmap/RankZeroOneBSDPartII/README.md`, the locators of the layers and the References cite line numbers of a text extraction

Some locators give extraction line numbers, for example "CGLS lines 79–95, 219 and 2145" in §0.1 (line 65) and "BKLOS lines 78–84" in §4.1 (line 289), and the References paragraph (line 568) defines them. A reader with the published paper cannot use them, and the theorem and printed-page locators beside them are enough. They can be dropped in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract line 518, clause "factorization with all its Euler factors" ↔ R29.6 unit items (1)–(3) | 11a1 over ℚ(√−7): ℓ=7 ramified, ℓ=11 split | ℓ=7: unit side 1+2T+7T²; product (1+2T+7T²)·1 (E^K additive). ℓ=11: (1−T)² vs (1−T)(1−T) | holds | none |
| Clause "finite additive central orders" ↔ unit item (4) | §3.1 subtraction, r=0 and r=1 | a₁=1 so no series vanishes identically; 1=0+1 gives ord L(E)=0; 1=1+0 gives ord L(E)=1 | holds | none |
| Clause left in the contract: root sign −1, K imaginary, every p∣N split | 11a1 with ℚ(√−7), ℚ(i), ℚ(√5) | ℚ(√−7): (+1)·χ₋₇(−11)=(+1)(−1)=−1; ℚ(i), 11 inert: χ₋₄(−11)=+1; real ℚ(√5): χ₅(−11)=+1 | true; hypotheses needed; already stated by GZ §8.3 | R01 |
| §2.3 Check, N=20, D=−71 (relies on the sign) | residues of −71; χ₋₇₁(−20) | −71≡1 mod 8, ≡4 mod 5, ≡1 mod 3; χ(−1)χ(2)²χ(5)=(−1)(1)(1)=−1 | holds | none |
| §1.1 sign branches | r=1 and r=0 | r=1: w(E)=−1, ε(g)D>0 gives D<0; r=0: w(E)=+1, ε(g)D<0 gives D<0; w(Eᴷ)=−w(E) | holds | none |
| §1.1 locator (sample) | CGLS lines 2151–2161, 2173–2182 | conditions (a)–(d), (d′); w(E/K)=w(E)w(Eᴷ)=−1 at 2160–2161; running heads 574 (2142), 575 (2180) | holds | none |
| §2.3 locator (sample) | CGLS line 2001 | Corollary 4.2.3, hypotheses (Heeg), (spl), (disc), (Sel), φ restricted to G_p ≠ 1, ω; running head 570 (line 1991) | holds | none |
| §3.1 locator (sample) | CGLS lines 2145–2148, 2171 | Theorem 5.2.1 for r∈{0,1}; L(E/K,s)=L(E,s)L(Eᴷ,s) used at 2171; p. 574 | holds | none |

- Previous review (of the other open revision of this README): no findings. Its C01 does not apply at this head, where `gap:eisenstein-local-dictionary` is still declared, so "the local dictionary" still has its referent; the other revision's head now has the clause C01 asked for. Its N01 is not repaired and is N01 above.
- Source locators checked against the text: 4 (CGLS lines 2001, 2145–2148, 2151–2161, 2171–2187; printed pp. 570, 574, 575 read from the running heads).
- Cross-roadmap citations resolved: EllipticCurveModularity R29.6 “Quadratic base change factorization” (this head, under Layer R29.6, items (1)–(4)); GrossZagierAndArithmeticHeights §§8.3, 8.18 and EffectiveClassNumbers §2.3 (identical on `main`, at the merge base and at this head; neither cites this roadmap); CMRankZeroConverse cites the same unit as a consumer.
- Record: 0 layers or headings removed or retitled against the merge base; 0 Lean declarations changed.
- Dependency check: `depcheck: 37 roadmaps, 179 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line. EllipticCurveModularity, EffectiveClassNumbers and GrossZagierAndArithmeticHeights are on `main` and earlier in the merge order.
- Automatic checks: all passed in the worker's run. Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so neither the one-tactic probe nor the `#check` comparison applies. No changes outside the pull request's own folders.
- Other open revision of this README: it changes lines 67, 291, 309, 399 and 512, not line 518; there is no conflict in this folder.
- Declared gaps: `eisenstein-local-dictionary` and `cgls-ordinary-control` are unchanged; `quadratic-analytic-factorization` is R01. The pull request's sentence on this contract agrees with this head. The downstream-use check was not run because this is a review of a change.

Overlap check: read CMRankZeroConverse, RankOneConverse and HeegnerPointEulerSystems, plus GrossZagierAndArithmeticHeights and EffectiveClassNumbers for the root sign. The quadratic base-change factorization and its central orders are owned by EllipticCurveModularity R29.6; this roadmap and CMRankZeroConverse cite it as consumers. The root sign −1 under the Heegner hypothesis is owned by GrossZagierAndArithmeticHeights §8.3 (R01).

Source independence: 1 passage compared with 1 source (changed passages only: the sentence added to the contract, against CGLS lines 2160–2161 and 2171–2172, where the source states the root number and the factorization); none shared beyond formulas. Largest share CGLS, 47 of 66 source mentions. Contents not compared, because no layer was added, removed or reordered.

Research link: Layer 3 is the p-converse at Eisenstein primes of Castella–Grossi–Lee–Skinner (2022, Theorem 5.2.1). Layer 4 combines it with the 3-isogeny Selmer bounds of Bhargava–Klagsbrun–Lemke Oliver–Shnidman (2019) to get positive proportions of rank-zero and rank-one twists, toward Goldfeld's conjecture. This rests on the README and CGLS §5.2.

## Not verifiable

- none

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap folder under review (which protects other roadmaps from unreviewed edits) flagged the 30 other roadmap folders this pull request revises; each is the pull request's own and has a review of its own, so none is a change outside the folder.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/RankZeroOneBSDPartII/Suggested.lean` declares nothing, and its docstring calls every headline unstatable at the pins, so the build tests none of this roadmap's mathematics.
