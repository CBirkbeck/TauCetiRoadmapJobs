# Review of RankZeroOneBSDPartII (pull request #4811 at fdb3467)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 20 lines changed since `ac43bb3` finds no finding. The previous review's one small correction is repaired: the EllipticCurves contract now says which three units are "the local dictionary" of §§0.1, 1.1 and 2.1. The other changed lines come from `main` and replace `gap:quadratic-analytic-factorization` by citations of EllipticCurveModularity R29.6 "Quadratic base change factorization" and GrossZagierAndArithmeticHeights §8.3; both units exist at this head and state what the README credits them with. One format note on untouched text remains, and two points are left for the human reviewers.

## N01 — Untouched text: the locator lines of the layers still cite line numbers of a text extraction

In `TauCetiRoadmap/RankZeroOneBSDPartII/README.md`, locator lines such as those of §1.1 (line 108), §2.3 (line 190) and §3.1 (line 217) give "CGLS lines 2151–2161" or "CGLS line 2145" beside the theorem and printed page. A reader holding the published paper cannot resolve them; the theorem and page locators already there suffice, and the line numbers can be dropped in a separate pull request.

## Previous findings

- C01 (small correction; the previous review had no finding) — repaired: the contract sentence (line 512) now ends "these three units are the local dictionary used in §§0.1, 1.1 and 2.1 above and in the EulerSystemsAndKolyvaginSystems contract below." No new problem: the four uses (lines 63, 102, 145, 530) are the ones it names.
- N01 (format note) — not repaired: text unchanged; repeated as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract (line 518): R29.6 gives L(E/K,s)=L(E,s)·L(E^K,s), all bad factors, central orders add, sign w_E·w_(E^K) | R29.6 items 1, 3, 4 read at this head | item 1: Euler factors at every ℓ incl. bad, ramified, 2, 3; item 3: Λ(E_K,s)=w_E w_(E^K)Λ(E_K,2−s); item 4: orders finite and additive | README sentence equals the unit | none |
| Contract (lines 518, 542): GrossZagierAndArithmeticHeights §8.3 with F=ℚ, χ=1 gives sign −1 under the Heegner hypothesis | 11a1 with D=−7; 11a1 with D=−11 (non-example) | −7≡4 mod 11, square, 11 splits; w(E)=+1, w(E^K)=χ(−11)·w(E)=(−1)(+1)=−1, product −1. D=−11: §8.3 gives Σ={∞,11}, sign +1, hypothesis fails | holds; the split hypothesis is needed and stated | none |
| §3.1 route and *Needs:* (sample): 1=ord(E)+ord(E^K) | r=0, r=1 | r=1: twist order 0, 1−0=1; r=0: twist order 1, 1−1=0; CGLS proof of Theorem 5.2.1 (CGLS lines 2170–2172) uses the same factorization | holds; R29.6 item 4 supplies additivity | none |
| §2.3 *Needs:* (sample): root number −1, order exactly one | Check N=20, D=−71 | −71≡1 mod 8, ≡4 mod 5, ≡1 mod 3: 2, 5, 3 split; (N,D)=1; L′≠0 with odd order gives order 1; CGLS Cor. 4.2.3 hypotheses (CGLS line 2001) as stated | holds; §8.3 now listed in *Needs:* and Dependencies | none |
| §1.1 *Needs:* (sample): conditions (a)–(d), (d′) | CGLS lines 2151–2161, 2173–2182 | (a) D<−4 odd, (b) primes of N split, (c) p split, (d) L(E^K,1)≠0 for r=1, (d′) order 1 for r=0; README has r=1 ↔ value, r=0 ↔ simple zero | locator holds (printed pp. 574–575) | none |
| EllipticCurves contract (line 512), new closing clause | the four uses of "the local dictionary" | lines 63, 102, 145 (§§0.1, 1.1, 2.1) and 530 (EulerSystemsAndKolyvaginSystems contract): ordinarity and E(ℚ_p)[p]=0, both credited to the Layer 4 unit in the same sentence | clause is accurate | none |

The rows for untouched statements stand as in the previous review, of `ac43bb3`.

- Source locators checked against the text: 4 (CGLS Corollary 4.2.3, p. 570; Theorem 5.2.1, p. 574; its proof, conditions (a)–(d) on p. 574 and (d′) on pp. 574–575). The rest of the seeded sample lies in text the change does not touch.
- Cross-roadmap citations resolved at this head: 5. EllipticCurveModularity "Quadratic base change factorization" (a unit of Layer R29.6); GrossZagierAndArithmeticHeights §8.3 "Matching local signs force the global sign −1"; EllipticCurves Layer 2 "The characters of a Galois-stable subgroup of prime order", Layer 4 "A Galois-stable subgroup of order p at a good odd prime (discrete strand)", Layer 5 "Quadratic twists of a subgroup of order p at a good odd prime, and the case p = 3". The slug `quadratic-analytic-factorization` no longer occurs in this README; `gap:cgls-ordinary-control` stays declared (lines 156, 526), unchanged.
- Record: 0 layers or headings removed or retitled against the merge base; 0 Lean declarations changed. Against `main` the folder differs in 5 lines, all the EllipticCurves citations and contract sentence; the R29.6 and §8.3 lines are `main`'s text.
- Dependency check: `depcheck: 34 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, no output; the file declares nothing, so the one-tactic probe and the `#check` comparison do not apply.
- Pull request text: the description's "Citations in 27 consumer roadmaps" and its EllipticCurves row describe this folder's change; no sentence is contradicted by this head. No other open pull request changes this roadmap.
- Downstream-use check not run (incremental re-review).

Overlap check: read CMRankZeroConverse, RankOneConverse, HeegnerPointEulerSystems; the objects the change touches are owned elsewhere and cited here: the quadratic base change factorization by EllipticCurveModularity R29.6 (CMRankZeroConverse §4.4 cites the same unit), the root sign by GrossZagierAndArithmeticHeights §8.3, the kernel characters and their local behaviour by EllipticCurves Layers 2, 4, 5; none of the three states them.

Source independence: 5 passages compared with 1 source (changed passages only: the *Needs:* lines of §§1.1, 2.3 and 3.1, the R29.6 contract sentence and the §8.3 sentence, against CGLS lines 2001–2005 and 2145–2184); none shared; largest share CGLS; contents not compared, no layer added, removed or reordered.

Research link: Layer 3 is the p-converse at Eisenstein primes of Castella–Grossi–Lee–Skinner (2022, Theorem 5.2.1); Layer 4 combines it with the 3-isogeny Selmer bounds of Bhargava–Klagsbrun–Lemke Oliver–Shnidman (2019) for positive proportions of rank-zero and rank-one twists, toward Goldfeld's conjecture. Rests on the README and CGLS §5.2.

## Not verifiable

- none

## Source issues

- none (the two gaps at CGLS Corollary 5.2.3 and Remark 5.2.4, printed p. 575, recorded by the earlier full review, stand as recorded there).

## For the human reviewers

- **Scope.** `TauCetiRoadmap/RankZeroOneBSDPartII/README.md` §§5.2–5.3 state the twist result with a good-at-3 hypothesis that CGLS Corollary 5.2.3 (p. 575) does not carry, and a 3/8 ceiling against the remark's 41.6%.
- **Not tested.** `Suggested.lean` declares nothing; its docstring names every headline as not statable at the pins, so the build tests no mathematics of this roadmap.
