# Review of RankZeroOneBSDPartII (pull request #4867 at 0274a6a)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 18 changed lines since `a0d9a08`. The change closes the `gap:quadratic-analytic-factorization` contract by citing EllipticCurveModularity R29.6 “Quadratic base change factorization” for the factorization and central orders and GrossZagierAndArithmeticHeights §8.3 for the root sign −1; I checked both units at this head, the *Needs:* and Dependencies lines of §§1.1, 2.3 and 3.1 and Layers 2–3 that now cite them, their CGLS locators, the dependency check and the elaboration. The previous review's finding is repaired and no finding remains: accepted, with one small correction (the pull request's description still lists this gap as open) and one format note on untouched text, neither blocking. One point is left for the human reviewers.

## C01 — The description still lists this roadmap's quadratic factorization gap among those that stay declared, and the head closes it

A reader of the description expects one open contract in this folder that the README no longer has. Under "Gaps that stay declared" the description says "`RankZeroOneBSDPartII`: `gap:quadratic-analytic-factorization`. The unit gives the factorisation and central orders, not the root sign `−1` in the split imaginary quadratic case." At this head the README has no occurrence of that token: the contract paragraph under "From TauCetiRoadmap.EllipticCurveModularity" cites R29.6 for the factorization and GrossZagierAndArithmeticHeights §8.3 for the sign, and the *Needs:* lines of §§1.1, 2.3 and 3.1 cite those units. The description at the pull request's current head carries the same sentence, and the README there is identical to the one reviewed.

The text that would be right: remove that bullet, and say among the closed gaps that `RankZeroOneBSDPartII`'s `gap:quadratic-analytic-factorization` is closed by EllipticCurveModularity R29.6 together with GrossZagierAndArithmeticHeights §8.3, a section `main` already had. The counts that include it ("closes 24", "24 gap declarations become ordinary citations: 23 of the new units and 1 of sections that `main` already had", "10 contracts stay declared") and the title's "24" then change by one each.

## N01 — Untouched text: `TauCetiRoadmap/RankZeroOneBSDPartII/README.md`, the locators of the layers and the References cite line numbers of a text extraction

Locators such as "CGLS lines 2151–2161 and 2173–2182" in §1.1 (line 109) and "CGLS line 2145" in §3.1 (line 217) name places in a file a reader of the published paper does not hold; the theorem and printed-page locators beside them suffice. They can be dropped in a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Contract paragraph (line 518): L(E/K,s)=L(E,s)·L(E^K,s) with all bad Euler factors ↔ R29.6 unit item (1) | 11a1, K=ℚ(√−7): ℓ=11 split, ℓ=3 inert, ℓ=7 ramified | ℓ=11: (1−T)² both sides. ℓ=3: a₉=(−1)²−6=−5, so 1+5T²+9T⁴; product (1+T+3T²)(1−T+3T²)=1+5T²+9T⁴. ℓ=7: (1+2T+7T²)·1 | holds | none |
| Contract: "finite central orders that add" ↔ unit item (4); used in §3.1 | r=0 and r=1 | 1=ord L(E)+ord L(E^K): twist order 1 gives 0; twist order 0 gives 1 | holds | none |
| Contract: sign w_E·w_(E^K) ↔ unit item (3); "−1 when K imaginary, every p∣N split" ↔ GZ §8.3 Consequences | 11a1 with ℚ(√−7); negative control ℚ(√−11) | ℚ(√−7): Σ(A,1)={∞}, (−1)¹=−1; also (+1)·χ₋₇(−11)=(+1)(−1)(+1)=−1. ℚ(√−11): Σ={∞,11}, sign +1 | holds; split hypothesis kept in the sentence | none |
| GrossZagier contract, added sentence (line 542): §8.3 with F=ℚ, χ=1 gives sign −1, so L(E/K,1)=0 | same pair; odd functional equation | Λ(s)=−Λ(2−s) at s=1 gives Λ(1)=0 | holds | none |
| §2.3 route "Its root number is −1, so the order is exactly one" with §8.3 now on *Needs:* | Check's N=20, D=−71 | −71≡1 mod 8, ≡4 mod 5, ≡1 mod 3: 2, 5 split; sign −1, L′≠0 gives order 1 | holds | none |
| §1.1 *Needs:* (R29.3–R29.6 including the unit); sign branches | r=1, r=0 | r=1: w(E)=−1, w(E/K)=−1 so w(E^K)=+1; r=0: w(E)=+1 so w(E^K)=−1 | holds | none |
| §1.1 locator (sample) | CGLS lines 2151–2161, 2173–2182 | conditions (a)–(d), (d′); running heads 574 (line 2142), 575 (line 2180) | holds | none |
| §2.3 locator (sample) | CGLS line 2001 | Corollary 4.2.3 with (Heeg), (spl), (disc), (Sel), φ restricted to G_p ∉ {1, ω}; running head 570 (line 1991) | holds | none |
| §3.1 locator (sample) | CGLS lines 2145–2148, 2170–2172 | Theorem 5.2.1 for r∈{0,1}; factorization and order subtraction at 2171–2172; p. 574 | holds | none |

- Previous review, R01 (the contract asked EllipticCurveModularity for a sign GrossZagierAndArithmeticHeights §8.3 already states): repaired. Line 518 now reads "That this sign is −1 when K is imaginary quadratic and every prime dividing N splits in K is GrossZagierAndArithmeticHeights §8.3"; the token is gone from lines 111, 192, 219 and 260. Previous N01: not repaired, untouched text, N01 above.
- Source locators checked against the text: 4 (CGLS lines 2001, 2145–2148, 2151–2161, 2170–2184; printed pages 570, 574, 575 from the running heads).
- Cross-roadmap citations resolved: EllipticCurveModularity “Quadratic base change factorization” (this head, items (1)–(4)); GrossZagierAndArithmeticHeights §8.3 “Matching local signs force the global sign −1” (unchanged from `main`; its Consequences paragraph has the F=ℚ, χ=1 case). No citation of the README is unresolved.
- Library declarations opened: none; the change names none.
- Record: 0 layers or headings removed or retitled against the merge base; 0 Lean declarations changed.
- Dependency check: `depcheck: 36 roadmaps, 166 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: exit 0, no output; it declares nothing, so the one-tactic probe and the `#check` comparison do not apply. No changes outside the pull request's own roadmap folders.
- Declared gaps: `eisenstein-local-dictionary` and `cgls-ordinary-control` unchanged, each still stated once as a contract. The other open revision of this README does not conflict in this folder. The downstream-use check was not run (a review of a change).

Overlap check: read CMRankZeroConverse, RankOneConverse, HeegnerPointEulerSystems; the quadratic base-change factorization is owned by EllipticCurveModularity R29.6 and the Heegner-hypothesis root sign by GrossZagierAndArithmeticHeights §8.3, both cited here as a consumer; nothing else shared.

Source independence: 3 passages compared with 1 source (changed passages only: the contract paragraph, the ownership sentence and the sentence added to the GrossZagier contract, against CGLS lines 2160–2161 and 2170–2172); none shared beyond formulas. Largest share CGLS, 47 of 66 source mentions. Contents not compared: no layer added, removed or reordered.

Research link: Layer 3 is the p-converse at Eisenstein primes of Castella–Grossi–Lee–Skinner (2022, Theorem 5.2.1); Layer 4 combines it with the three-isogeny Selmer bounds of Bhargava–Klagsbrun–Lemke Oliver–Shnidman (2019) for positive proportions of rank-zero and rank-one twists. Rests on the README and CGLS §5.2.

## Not verifiable

- none

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- **Not tested.** `TauCetiRoadmap/RankZeroOneBSDPartII/Suggested.lean` declares nothing; its docstring calls every headline unstatable at the pins, so the build tests none of this roadmap's mathematics.
