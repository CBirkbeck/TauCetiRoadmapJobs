# Review of CMRankZeroConverse (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `a0d9a08`. The change closes the quadratic base-change gap by citing EllipticCurveModularity R29.6, “Quadratic base change factorization”. That unit, added by this same pull request, states the factorization `L(E_K,s)=L(E,s)L(E^K,s)` of the entire continuations for every quadratic K, including bad and ramified primes, so §4.4's route and the headline `cm_analyticOrder_baseChange` close as written. The change also adds a sentence to `gap:kato-rational-duality` saying which part ArithmeticGaloisDuality §D7.8 now states, and that sentence matches D7.8. Checked: both supplier units against the cited text, BT and Kato at the locators of §§1.2–1.3 and 4.4–4.5, the pins, the elaboration and the dependency check. Accepted with no finding: one small correction in affected text and two format notes on untouched text, none blocking. One fact is left for the human reviewers (the declared gaps that remain).

## C01 — The *Needs:* lines of §§1.2–1.3 do not name ArithmeticGaloisDuality §D7.8, which the revised contract says supplies part of what they use

A reader who follows §1.3's dependencies to its suppliers does not reach D7.8, although the contract now says that D7.8 states the `G_(ℚ,S)` Euler characteristic, the vanishing in degrees at least three and the real-place factor. ArithmeticGaloisDuality's own consumer entry also assigns D7.8 to “its §§1.2–1.3”. The Route lists of §1.2 (line 153: “ArithmeticGaloisDuality D7.6–D7.7 and gap:kato-rational-duality”) and §1.3 (line 161: “§§1.1–1.2; AutomorphicGaloisRepresentations §1.5; gap:kato-rational-duality”) still cite only the gap. Adding “ArithmeticGaloisDuality §D7.8 for the `G_(ℚ,S)` Euler characteristic” beside the gap in both lines would make the dependency lines agree with the contract at line 606.

## N01 — Untouched text: README locators give line numbers of the worker's text extractions

The README has 69 locators of the form “BT lines 260–261” or “Kato lines 4783–4787”, on 45 lines (for example in §§1.2, 1.3, 4.2, 4.4 and 4.5), and References (line 678) says that line numbers refer to source-service extractions. A reader holding the arXiv or Astérisque text cannot resolve them. The theorem, equation and printed page beside each one are enough: §4.4, for instance, would cite BT, proof of Theorem 1.1, p. 6. This is for a separate pull request.

## N02 — Untouched text: line numbers of library declarations in the supplier contracts have drifted at the pins

In `### From Mathlib` and `### From Tau Ceti` (lines 558–570), the README cites `HeckeRing.GL2.Newform.L_eulerProduct` at line 217, but it stands at line 244. `CuspForm.conj` is cited at 309 and stands at 281. `ModularForm.L` and `CuspForm.differentiable_L` are cited at 134 and 190 and stand at 151 and 236. `analyticOrderAt_mul` and `analyticOrderNatAt_mul` are cited at 523 and 528 and stand at 524 and 529. The names and files are right, and the names and files alone would be enough. This is for a separate pull request.

## Previous findings

- The previous review of this folder (at `27d4498`, a different pull request) raised no finding. Its C01 is about the phrase “the central newform analytic contract” after `gap:newform-central-analytic-interface` is removed. It does not apply at this head, where that contract is still present (line 574). Its N01 and N02 are not repaired and lie in untouched text; they are repeated above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Contract line 580: R29.6 gives L(A_K,s)=L(A,s)L(A^χ_K,s), bad and ramified primes included | y²=x³−x, K=ℚ(i): ℓ=5 split, ℓ=3 inert | ℓ=5: a₅=−2, both sides (1+2T+5T²)². ℓ=3: a₃=0, #E(𝔽₉)=16, so 1+6T²+9T⁴ equals (1+3T²)². | Supplier (1)–(3) state it. No change. |
| Same contract, ramified and additive primes | y²=x³−x at (1+i); 11a1 over ℚ(√2) at 2 | Additive: 1 = 1·1. 11a1: E_K is good at (√2), giving 1+2T+2T² = (1+2T+2T²)·1, since the twist by χ₈ is additive at 2. | Holds. No change. |
| §4.4 route (changed *Needs:*, line 318): G=F·F^K and F^K=F, so ord G = 2 ord F | r=0,1,2; y²=x³−25x; y²=x³+1 with K=ℚ(√−3) | 0,2,4. 25x curve: twist by −1 isomorphic, rank 1, order 2. x³+1: twist is y²=x³−27, 3-isogenous but not isomorphic (class 36a). | Isogeny route (R29.3–R29.4) is needed and cited. No change. |
| Headline `cm_analyticOrder_baseChange` against the new citation | elaborated type; Mathlib `WeierstrassCurve.LSeries`, `LFunction` | G continues `(A.map …).LSeries` = LSeries of `LFunction`, which is R29.6's a_n(E_K). `analyticOrderNatAt_mul` needs finite orders, given by R29.6 (4). | Statement and route agree. No change. |
| Layer 4 Dependencies (line 334) | heading and slug search | R29.6 has the heading “Quadratic base change factorization” at this head. Closed slug: 0 occurrences; 12 slugs remain (13 at merge base). | Resolves. No change. |
| Contract line 606: D7.8 gives the G_(ℚ,S) part | F=ℚ: T=ℤ_p; T=ℤ₂(1), S={2,∞}; central odd W, dim 2 | ℤ_p: 1−1+0=0=−0. ℤ₂(1): 0−1+0=−1, real factor #H¹(G_ℝ,T)=2. W: −dim W^(c=−1)=−1. | The sentence matches D7.8 (1)–(3). No change. |
| §1.3 (seeded; cites the altered contract) | BT lines 238–239; Kato (14.9.5), p. 240 | h⁰=h²=0 gives h¹=1. Running head 240 at Kato line 4769; (14.9.5), stated for K=ℚ, at line 4785. diag(1,−1) gives 1. | Locators and statement agree. |
| §1.2 (cites the altered contract) | BT (3.1), p. 6; Kato (14.9.3), p. 240 | BT lines 232–234 derive H²⊗ℚ=0 from the (14.9.3) sequence. (14.9.3) is at Kato line 4771 on p. 240. Local dimensions 2−1=1. | Agrees. C01 for its *Needs:*. |
| §4.5 (consumer of §4.4) | r=0, 1 | BT lines 260–261: the corank and order over K are twice those over ℚ. 2r=0 gives r=0; r=1 gives 2. | Agrees. No change. |

- Source locators checked against the text: 5. These are Kato (14.9.3) and (14.9.5) on printed p. 240, and BT (3.1), the Euler–Poincaré step and the doubling, all in the proofs of Theorems 3.1 and 1.1 on p. 6 of arXiv v2.
- Library declarations opened at the pins: 8. From Mathlib: `WeierstrassCurve.LFunction`, `WeierstrassCurve.LSeries`, `analyticOrderAt_mul`, `analyticOrderNatAt_mul`, `ModularForm.L`. From Tau Ceti: `HeckeRing.GL2.Newform.L_eulerProduct`, `CuspForm.conj`, `HeckeRing.GL2.Newform.analyticOrderAt_L_ne_top`.
- Cross-roadmap citations resolved: 3. EllipticCurveModularity R29.6 “Quadratic base change factorization” and ArithmeticGaloisDuality §D7.8, both at this head, each with a consumer line naming this roadmap; plus R29.3–R29.4, unchanged. The citation resolver lists nothing missing.
- Record: 7 layers at the merge base and at the head, with identical heading lists. No id, item or Lean declaration was removed. `Suggested.lean` is identical to the merge base, and nothing outside the pull request's folders changed.
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `sorry` warnings and nothing else. The elaborated type of the headline matches §4.4.
- Dependency check: `depcheck: 48 roadmaps, 188 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. EllipticCurveModularity and ArithmeticGaloisDuality are on `main`.
- Automatic checks: all pass at this head. An open pull request changes line 334 differently (the newform-identities clause). The description names that conflict and the rule that the later of the two merges `main` in.
- Title and description: the CMRankZeroConverse bullet (“ArithmeticGaloisDuality §D7.8 is for `G_{ℚ,S}`; the `j_*` lattice form and the duality sequence are not stated”) and “Every cited roadmap is on `main`” agree with this folder's change. No supplier is added or dropped here.

Downstream use: `cm_analyticOrder_baseChange`, 7 clauses: K imaginary quadratic → Mathlib `NumberField`, `IsTotallyComplex`, `Module.finrank`; A elliptic → Mathlib `WeierstrassCurve.IsElliptic`; CM over K → Tau Ceti `TauCeti.Isogeny.Hom` ring; F, G continuations → Mathlib `WeierstrassCurve.LSeries`; G=F·F^K → EllipticCurveModularity R29.6 “Quadratic base change factorization” (2)–(3); F^K=F → ComplexMultiplicationAndExplicitReciprocity §1.1 with EllipticCurveModularity R29.3–R29.4; finite orders and additivity → R29.6 (4), Mathlib `analyticOrderNatAt_mul`.

Overlap check: read RankZeroOneBSDPartII, ModularIwasawaMainConjecturesPartII, RankOneConverse (on main and open) and RationalTwoTorsionTwoConverse (open) for the changed objects. The elliptic quadratic base-change factorization has one owner, EllipticCurveModularity R29.6, which RankZeroOneBSDPartII also cites. RankOneConverse's GL₂-type analytic products belong to AutomorphicLFunctionsAndLocalFactors. The lattice Euler characteristic belongs to ArithmeticGaloisDuality §D7.8. This roadmap owns neither.

Source independence: changed passages only: 4 passages compared with 2 sources (Kato at (14.9.3)–(14.9.5), p. 240, for the D7.8 sentence; BT, proof of Theorem 1.1, p. 6, for §4.4's route); none shared, since the changed lines are roadmap citations and one scope sentence. The largest share is BT's, roughly 33 of about 52 parenthetical locators. No layer was added, removed or reordered, so the contents were not compared.

Research link: Layers 0–4 prove the rank-zero p-converse of Burungale–Tian (BT Theorems 1.1 and 3.1, 2025) through Kato's reciprocity law (Kato Theorem 12.5, 2004). Layers 5–6 are the twist nonvanishing statistics that use it with Bhargava–Klagsbrun–Lemke Oliver–Shnidman (BKLOS, 2019). This rests on the README and BT §§1 and 3.

## Not verifiable

- The supplier units R29.6 “Quadratic base change factorization” and D7.8 were checked for what this roadmap cites from them, not reviewed as units: each has its own review in this pull request.

## Source issues

- **Gap** in BT at proof of Theorem 1.1, arXiv v2 p. 6: the source identifies the dual Selmer group tensored with K with untwisted modular Bloch–Kato spaces without argument; it should give the Tate-module comparison with the central twist and λ-adic coefficients; affects the proof.

## For the human reviewers

- **Conditionality.** At this head the headline theorems rest on twelve declared gaps (`TauCetiRoadmap/CMRankZeroConverse/README.md`, Exact supplier contracts). They are eleven of the board plan's twelve plus `gap:newform-central-analytic-interface`, which the plan does not list. The plan still lists `elliptic-quadratic-analytic-identities`, which is now a citation of R29.6.
