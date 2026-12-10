# Review of RankZeroOneBSDPartII (pull request #4811 at 340fcd3)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 44 lines changed since `fdb3467` finds no finding. The change in this folder is two generated files that arrived with the merge of `main` (`STATUS.md` and `PROGRESS.md`, identical to `main`'s); `README.md` and `Suggested.lean` are unchanged, and the units of EllipticCurves, EllipticCurveModularity and GrossZagierAndArithmeticHeights that the README cites are unchanged at this head. One small correction (the supplier gap inherited from `main`) and one format note on untouched text remain, neither blocking; two points are left for the human reviewers.

## C01 — Untouched text, inherited from `main`: the control statement asked of SelmerIwasawaCohomology still has no owner

In `TauCetiRoadmap/RankZeroOneBSDPartII/README.md`, the *Needs:* line of §2.1 (line 156) and the SelmerIwasawaCohomology contract (line 526) ask that roadmap for a statement it does not make: for the self-dual ordinary anticyclotomic Selmer groups with both residual local characters nontrivial, compact specialization `S[1/p] → H¹_f(K, V_pE)` has kernel `(γ−1)S[1/p]`. SelmerIwasawaCohomology §§3.9–3.11 (the local correction complex, the control spectral sequence, classical restriction control) give the general error terms, not this conclusion, so §2.1's corank-one control rests on a statement nobody states. The text is `main`'s and this pull request does not touch it. It would be closed by stating it in SelmerIwasawaCohomology as a new section at the end of Layer 3 and citing that section, or by stating it in this roadmap if it is judged special to the CGLS setting; either can be a separate pull request.

## N01 — Untouched text: the locator lines of the layers still cite line numbers of a text extraction

In `TauCetiRoadmap/RankZeroOneBSDPartII/README.md`, locator lines such as those of §0.1 (line 65), §1.1 (line 109), §2.3 (line 190) and §3.1 (line 217) give "CGLS lines 79–95, 219 and 2145" and the like beside the theorem and printed page. A reader holding the published paper cannot resolve them; the theorem and page locators already there suffice, and the line numbers can be dropped in a separate pull request.

## Previous findings

- N01 (format note; the previous review had no finding and no small correction) — not repaired: the README is unchanged since `fdb3467`; line 65 still reads "CGLS lines 79–95, 219 and 2145". Repeated as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §5.3 (cited by the added status text): W: y²+xy+3y=x³ has Δ=−2160, c₄=−71, c₆=−1837, j=357911/2160, v₃(j)=−3 | a=(1,0,3,0,0) | b₂=1, b₄=3, b₆=9, b₈=0; Δ=−216−2187+243=−2160; c₄=1−72=−71; c₆=−1+108−1944=−1837; c₄³−c₆²=−3732480=1728·(−2160); 2160=2⁴·3³·5, 3∤71 | holds; README lines 409–423 and the status text agree | none |
| §5.1 (named by the status text as the next target): y²+y=x³+x²+x has Δ=−19, c₄=−32, c₆=8, j=32768/19 | a=(0,1,1,1,0) | b₂=4, b₄=2, b₆=1, b₈=1−1=0; Δ=−64−27+72=−19; c₄=16−48=−32; c₆=−64+288−216=8; j=(−32)³/(−19)=32768/19 | holds; README lines 364–366 agree | none |
| §5.3 obstruction: no quadratic twist of W is good at 3 | j invariant under twist; good reduction forces j integral | v₃(j)=0−3=−3<0 for W and every twist | holds; the hypothesis "some twist is good at 3" of §4.4 is not vacuous-proof (W fails it, nineteen-a3 with Δ=−19 satisfies it) | none |

The rows for untouched statements stand as in the previous review, of `fdb3467`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §§0.1, 4.1, 4.2, 5.2 and the EllipticCurves contract (unchanged since `fdb3467`; re-resolved at this head) | EllipticCurves Layer 2 “The characters of a Galois-stable subgroup of prime order” | yes, a bold unit of Layer 2 | yes | supplier README text unchanged since `fdb3467` |
| same | EllipticCurves Layer 4 “A Galois-stable subgroup of order p at a good odd prime (discrete strand)” | yes | yes | unchanged since `fdb3467` |
| same | EllipticCurves Layer 5 “Quadratic twists of a subgroup of order p at a good odd prime, and the case p = 3” | yes | yes | unchanged since `fdb3467` |
| §§2.3, 3.1 and contracts | EllipticCurveModularity R29.6 “Quadratic base change factorization”; GrossZagierAndArithmeticHeights §8.3 | yes, both | yes | READMEs unchanged since `fdb3467` |

- The change since `fdb3467`: `STATUS.md` (32 lines) and `PROGRESS.md` (12 lines), both generated, both identical to `main`'s copies; `README.md`, `Suggested.lean` and `metadata.toml` have no diff. Against `main` the folder differs in 5 README lines, the EllipticCurves citations and contract sentence, as in the previous review.
- Source locators checked against the text: 0 new (no cited passage changed; the seeded sample lies wholly in untouched text and stands as checked before).
- Cross-roadmap citations resolved at this head: 5 (the table above). Between `fdb3467` and this head the folders of EllipticCurves, EllipticCurveModularity and ArithmeticStatisticsPartVII change only in their generated status and progress files; GrossZagierAndArithmeticHeights, SelmerIwasawaCohomology, EulerSystemsAndKolyvaginSystems and ArithmeticStatisticsPartI not at all.
- Record: 0 layers or headings removed or retitled against the merge base; 0 Lean declarations changed.
- Dependency check: `depcheck: 33 roadmaps, 160 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed; one supplier gap inherited from `main` (C01). Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so the one-tactic probe and the `#check` comparison do not apply.
- Pull request text: read at its live state (title "Close 64 declared supplier gaps…", "Citations in 27 consumer roadmaps. 55 gap declarations become ordinary citations"). It does not name this roadmap; its general sentence on consumer citations and its EllipticCurves row of new units describe this folder's change, and no sentence is contradicted by this head. No other open pull request changes this roadmap.
- Downstream-use check not run (incremental re-review).

Overlap check: read CMRankZeroConverse, RankOneConverse, HeegnerPointEulerSystems; nothing shared (the change adds no object; the cited objects are owned by EllipticCurves Layers 2, 4, 5, EllipticCurveModularity R29.6 and GrossZagierAndArithmeticHeights §8.3, as before).

Source independence: changed passages only: 2 passages (the added status and progress texts) compared with 3 sources (CGLS, BKLOS, PS); none shared, the texts describe Tau Ceti declarations and cite no source; largest share CGLS; contents not compared, no layer added, removed or reordered.

Research link: Layer 3 is the p-converse at Eisenstein primes of Castella–Grossi–Lee–Skinner (2022, Theorem 5.2.1); Layer 4 combines it with the 3-isogeny Selmer bounds of Bhargava–Klagsbrun–Lemke Oliver–Shnidman (2019) for positive proportions of rank-zero and rank-one twists, toward Goldfeld's conjecture. Rests on the README and CGLS §5.2.

## Not verifiable

- none

## Source issues

- none (the two gaps at CGLS Corollary 5.2.3 and Remark 5.2.4, printed p. 575, recorded by the earlier full review, stand as recorded there).

## For the human reviewers

- **Scope.** `TauCetiRoadmap/RankZeroOneBSDPartII/README.md` §§5.2–5.3 state the twist result with a good-at-3 hypothesis that CGLS Corollary 5.2.3 (p. 575) does not carry, and a 3/8 ceiling against the remark's 41.6%.
- **Not tested.** `Suggested.lean` declares nothing; its docstring names every headline as not statable at the pins, so the build tests no mathematics of this roadmap.
