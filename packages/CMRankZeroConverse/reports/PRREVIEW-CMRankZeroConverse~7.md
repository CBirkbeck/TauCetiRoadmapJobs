# Review of CMRankZeroConverse (pull request #4867 at bc16063)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `a0d9a08`. The change replaces the declared quadratic base-change gap by a citation of EllipticCurveModularity R29.6, “Quadratic base change factorization”, and adds one sentence to `gap:kato-rational-duality` saying what ArithmeticGaloisDuality §D7.8 states. Both supplier units, added by this same pull request, were read at this head: the first states the factorization of the entire continuations for every quadratic K with bad and ramified primes included, with finite and additive central orders, so §4.4's route and `cm_analyticOrder_baseChange` close as written; the second states exactly the three things the new sentence attributes to it. Also checked: BT and Kato at the locators of §§1.2–1.3 and 4.3–4.5, the pinned declarations of §4.4, the elaboration and the dependency check. Accepted with no finding: one small correction in affected text and two format notes on untouched text, none blocking; one fact is left for the human reviewers.

## C01 — The *Needs:* lines of §§1.2 and 1.3 do not name ArithmeticGaloisDuality §D7.8, which the revised contract says states part of what they use

A reader who follows the dependencies of §1.3 reaches only the gap, although the contract now says that D7.8 states the Euler characteristic, the vanishing in degrees at least three and the real-place factor for `G_(ℚ,S)`, and ArithmeticGaloisDuality's own consumer entry says D7.8 “is the `G_{F,S}` part of what its §§1.2–1.3 need”. The Route of §1.2 (line 153) reads “ArithmeticGaloisDuality D7.6–D7.7 and gap:kato-rational-duality” and that of §1.3 (line 161) “§§1.1–1.2; AutomorphicGaloisRepresentations §1.5; gap:kato-rational-duality”. Adding “ArithmeticGaloisDuality §D7.8 for the `G_(ℚ,S)` Euler characteristic” beside the gap in both lines would make them agree with the contract in the ArithmeticGaloisDuality subsection of the supplier contracts (line 606).

## N01 — Untouched text: README locators give line numbers of text extractions that readers do not hold

README, 61 locators on 51 lines (for example §1.2 “BT lines 231–234”, §1.3 “Kato lines 4783–4787”, §4.4 “BT lines 260–261”): a reader with the arXiv or Astérisque text cannot resolve them. The equation, theorem and printed page already beside most of them suffice; §4.4, which has only the line numbers, would cite BT, proof of Theorem 1.1, p. 6. For a separate pull request.

## N02 — Untouched text: the supplier contracts give line numbers of library files after declaration names

README, `### From Mathlib` and `### From Tau Ceti` (lines 556–570), for example “`WeierstrassCurve.map` at line 230”: such numbers change with the next library commit. The declaration's name and file alone are enough. For a separate pull request.

## Previous findings

- The previous review read this same head and raised no finding. Its small correction C01 (the *Needs:* lines of §§1.2–1.3 and D7.8) is not repaired, since the head has not changed, and is repeated above as C01; its format notes N01 and N02 lie in untouched text and are repeated above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| Contract (line 580): R29.6 gives L(A_K,s)=L(A,s)L(A^χ,s), all primes | y²=x³−x, K=ℚ(i); ℓ=5 split, ℓ=3 inert | ℓ=5: #E(𝔽₅)=8, a₅=−2; both sides (1+2T+5T²)². ℓ=3: a₃=0, a over 𝔽₉ is −6; 1+6T²+9T⁴=(1+3T²)². | Supplier items (1)–(3) state it. No change. |
| Same, ramified and additive prime | y²=x³−x at 2, K=ℚ(i) | Twist by −1 is isomorphic (x↦−x), additive at 2; base change additive at (1+i): 1 = 1·1. | Holds. No change. |
| §4.4 route (changed *Needs:*, line 318): G=F·F^K, F^K=F, ord G=2 ord F | r=0,1,2; y²=x³−25x over ℚ(i); y²=x³+1 over ℚ(√−3) | 0,2,4. n=5: rank one, order 2 over K. x³+1: twist is x³−27, 3-isogenous, not isomorphic (−27 no sixth power). | Isogeny step (R29.3–R29.4) needed and cited. No change. |
| Headline `cm_analyticOrder_baseChange` against the new citation | Lean signature, lines 56–67; Mathlib `WeierstrassCurve.LSeries` | G continues `(A.map …).LSeries`, the series of R29.6's a_n(E_K); finiteness and additivity of orders are R29.6 (4), `analyticOrderNatAt_mul`. | README and Lean agree. No change. |
| Layer 4 Dependencies (line 334) | heading search at this head | Heading “Quadratic base change factorization” present in EllipticCurveModularity R29.6; closed slug occurs 0 times in this README; 12 slugs remain. | Resolves. No change. |
| Contract (line 606): what D7.8 states | T=ℤ_p trivial; T=ℤ₂(1), S={2,∞}; odd W of dimension 2 | ℤ_p: 1−1+0=0=−0. ℤ₂(1): 0−1+0=−1, real factor #H¹(G_ℝ,T)=2. W: −dim W^(c=−1)=−1. | Sentence matches D7.8 (1)–(3). No change. |
| §1.3 (seeded sample; cites the altered contract) | BT line 238–239; Kato (14.9.5) | h⁰=h²=0 and Euler value −1 give h¹=1; BT states dimension 1. Kato line 4769 prints page 240; (14.9.5) at line 4785, K=ℚ. | Locators and statement agree. C01 for its *Needs:*. |
| §1.2 (cites the altered contract) | BT (3.1); Kato (14.9.3) | BT lines 232–234 obtain H²⊗ℚ=0 from the (14.9.3) sequence; (14.9.3) at Kato line 4771, page 240. Quotient 2−1=1, kernel 1−1=0. | Agrees. C01 for its *Needs:*. |
| §4.3 and §4.5 (consume §4.4) | r=0,1 | BT lines 260–261: corank and order over K are twice those over ℚ; 2r=0 gives r=0 in ℕ. | Agrees. No change. |

- Source locators checked against the text: 5 (Kato (14.9.3), (14.9.5), printed p. 240; BT (3.1), the Euler–Poincaré step, and the doubling sentence, all on p. 6 of the arXiv text).
- Library declarations opened at the pins: 5 (Mathlib `WeierstrassCurve.LFunction`, `WeierstrassCurve.LSeries` in `AlgebraicGeometry/EllipticCurve/LFunction.lean`; `analyticOrderAt_mul`, `analyticOrderNatAt_mul` in `Analysis/Analytic/Order.lean`; `WeierstrassCurve.map`).
- Cross-roadmap citations resolved: 3 (EllipticCurveModularity R29.6 “Quadratic base change factorization” and ArithmeticGaloisDuality §D7.8, both at this head and each naming this roadmap as consumer; R29.3–R29.4 unchanged). Neither unit is on `main` yet; both are added by this pull request.
- Record: 7 layers at the merge base and at the head; no heading, id, item or Lean declaration removed; `Suggested.lean` unchanged; all 31 changed files lie in the pull request's own roadmap folders.
- Elaboration: `lake env lean` on `Suggested.lean`: 7 `sorry` warnings, nothing else. No declaration changed, so the elaborated signatures were compared only for the headline of §4.4.
- Dependency check: `depcheck: 37 roadmaps, 180 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all passed at this head. Another open pull request edits the Layer 4 Dependencies paragraph in a different clause; the description names that overlap and says the later of the two merges `main` in.
- Title and description: the CMRankZeroConverse bullet under “Gaps that stay declared” and “Every cited roadmap is on `main`” agree with the folder's change; no supplier is added or dropped, no section or declaration removed.

Downstream use: `cm_analyticOrder_baseChange`, 7 clauses: K imaginary quadratic → Mathlib `NumberField`, `IsTotallyComplex`, `Module.finrank`; A elliptic → Mathlib `WeierstrassCurve.IsElliptic`; CM over K → Tau Ceti `TauCeti.Isogeny.Hom`; F, G continuations → Mathlib `WeierstrassCurve.LSeries`; G=F·F^K → EllipticCurveModularity R29.6 “Quadratic base change factorization” (2)–(3); F^K=F → ComplexMultiplicationAndExplicitReciprocity §1.1 with EllipticCurveModularity R29.3–R29.4; finite orders and additivity → R29.6 (4), Mathlib `analyticOrderNatAt_mul`.

Overlap check: read RankZeroOneBSDPartII, ModularIwasawaMainConjecturesPartII, RankOneConverse; the elliptic quadratic base-change factorization is owned by EllipticCurveModularity R29.6 (RankZeroOneBSDPartII also consumes it there and keeps a contract only for the root sign); the lattice Euler characteristic is owned by ArithmeticGaloisDuality §D7.8; this roadmap owns neither.

Source independence: changed passages only: 4 passages compared with 2 sources (Kato at (14.9.3)–(14.9.5); BT, proof of Theorem 1.1), none shared; the changed lines are supplier citations and one scope sentence. Largest share BT. No layer added, removed or reordered, so contents were not compared.

Research link: Layers 0–4 prove the rank-zero p-converse for CM curves of Burungale–Tian (2025, Theorems 1.1 and 3.1) through Kato's explicit reciprocity law (Kato 2004, Theorem 12.5); Layers 5–6 are its applications to twist families, using Bhargava–Klagsbrun–Lemke Oliver–Shnidman (2019). Rests on the README and BT §3.

## Not verifiable

- The supplier units R29.6 “Quadratic base change factorization” and §D7.8 were read for what this roadmap cites from them, not reviewed as units: each has its own review in this pull request.
- Kato (14.9.3)–(14.9.5): the extraction's displayed formulas are damaged by OCR; the equation numbers, the page and the surrounding sentences were read, the displays themselves only in part.

## Source issues

- **Gap** in BT at proof of Theorem 1.1, arXiv p. 6: the source equates the dual Selmer group tensored with K with a sum of two modular Bloch–Kato spaces without argument; it should give the Tate-module comparison with the central twist and coefficients; affects the proof.

## For the human reviewers

- **Conditionality.** The README at this head declares twelve gaps; the board plan lists twelve, including `elliptic-quadratic-analytic-identities` (now a citation of R29.6) and not `gap:newform-central-analytic-interface` (README line 574).
- **Supplier units in the same pull request.** The two units this change cites are not on `main`; they arrive with this pull request, so this folder's acceptance presumes the reviews of EllipticCurveModularity and ArithmeticGaloisDuality in it.
