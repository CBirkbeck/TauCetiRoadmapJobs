# Review of CMRankZeroConverse (pull request #4811 at fdb3467)

**Verdict:** accepted

**Summary.** An incremental re-review of the 12 lines changed since `27d4498`. The changed lines replace the declared gap for the quadratic base change factorization by a citation of EllipticCurveModularity R29.6, add ArithmeticGaloisDuality §D7.8 to the routes of §§1.2–1.3 and narrow the remaining duality contract to what §D7.8 does not state, and repair the previous small correction in Layer 4's Dependencies; both cited sections are on `main` and state what the text takes from them. Accepted with no finding; two format notes on untouched text are carried over, none blocking. One fact is left for the human reviewers (the eleven gaps that stay declared).

## N01 — Untouched text: README locators give line numbers of the worker's text extractions

The README still carries 69 locators of the form “BT lines 245–249” or “Kato lines 4053–4071” (for example in §§3.1, 4.2 and 4.5), and References says that line numbers refer to source-service extractions. A reader holding the arXiv or Astérisque text cannot resolve them; the theorem, equation and printed page beside each one suffice. For a separate pull request.

## N02 — Untouched text: library line numbers in the supplier contracts

`### From Mathlib` and `### From Tau Ceti` give a line number after each declaration (`WeierstrassCurve.Δ` “at line 131”, `HeckeRing.GL2.Newform` “line 104”, and so on); several had already drifted at the pins at the previous review. The names and files alone would do.

## Previous findings

- The previous review (at `27d4498`) raised no finding.
- C01 — repaired: Layer 4's Dependencies now ends “ModularForms §7.2 supplies the newform conjugation and removed-factor identities”; §7.2 exists under that subject at this head and names this roadmap as its consumer.
- N01 — not repaired: 69 extraction-line locators remain; repeated above as a format note.
- N02 — not repaired: the library line numbers remain; repeated above as a format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result; change |
|---|---|---|---|
| §1.3 (seeded; changed Needs): dim H¹_global(W)=1 from the G_(ℚ,S) Euler characteristic of ArithmeticGaloisDuality §D7.8 | F=ℚ, d=2, c=diag(1,−1); c=−1; zero representation | §D7.8(3): r₂=0, right side −dim V^(c=−1) = −1; with h⁰=h²=0, h¹=1. c=−1: −2. Zero: 0. Matches the README's Checks. | §D7.8 states the identity and vanishing in degrees ≥3 at every p. No change. |
| §1.2 (changed Needs): dual Selmer kernel | README's Check | h⁰=h²=0 ⇒ h¹=1; kernel 1−(2−1)=0. §D7.8 Check: T=ℤ₂(1), χ=2^(−n)·2=2^(1−n), n=1,2 give 1, 1/2. | Integral real factor affects (1) only, not the rational count. No change. |
| Contract gap:kato-rational-duality (changed): what §D7.8 covers and what remains | §D7.8 items 1–3 against the added sentence | §D7.8: G_(F,S)-cohomology of a lattice, real factor ∏#H¹(G_v,T), vanishing i≥3, Euler identity; nothing on j_* over Spec ℤ[1/p] or Kato (14.9.3), (14.9.5). | The added sentence describes §D7.8 correctly; the remainder is not provided elsewhere. No change. |
| §4.4 (seeded; changed Needs): ord L(A/K,s)=2·analyticRank(A/ℚ) through R29.6 “Quadratic base change factorization” | r=0,1,2; y²=x³−x, K=ℚ(i), ℓ=3 (inert) and ℓ=2 (ramified) | R29.6 item 4: ord L(E_K)=ord L(E)+ord L(E^K); E^K ℚ-isogenous to E gives 2r: 0,2,4. ℓ=3: a₃=0, a_𝔭=0²−2·3=−6, 1+6T²+9T⁴=(1+3T²)². ℓ=2: 1=1·1. | Supplier states the identity for every E/ℚ and every quadratic K, bad and ramified primes included. No change. |
| Supplier contract paragraph for R29.6 (changed, formerly gap:elliptic-quadratic-analytic-identities) | README sentence against R29.6 items 1–3 | README: L(A_K,s)=L(A,s)L(A^χ_K,s) as entire continuations with factors at conductor and ramified primes. R29.6: local identity at every ℓ (item 1), product is the entire continuation (item 3). | Same generality on both sides. No change. |
| Layer 4 Dependencies (changed) | search for the two named providers | “R29.6, Quadratic base change factorization”: heading present in EllipticCurveModularity; ModularForms §7.2: heading present; 0 occurrences of the old contract's name. | Repairs the previous C01. No change. |

Statements the change does not touch stand as in the previous review, of `27d4498`.

- Cross-roadmap citations resolved: 3. ArithmeticGaloisDuality §D7.8 “Rational Euler characteristic of lattice cohomology” (on `main`; its consumer line names §§1.2–1.3 of this roadmap); EllipticCurveModularity Layer R29.6, “Quadratic base change factorization” (on `main`; its consumer line names §4.4); ModularForms §7.2 (this pull request's own).
- Source locators checked against the text: none this round; the changed lines carry no source locator. The seeded targets outside the changed passages were not rechecked.
- Library declarations opened at the pins: none this round; the changed lines name none and `Suggested.lean` is unchanged.
- Record: 7 layers at the merge base and at the head; no heading, id, item or Lean declaration removed or changed. Against `main` the folder differs in 4 lines (the §7.2 citations and the Layer 4 sentence); the §D7.8 and R29.6 lines are `main`'s own text, merged in.
- Gaps: 11 distinct slugs remain in the README; `gap:elliptic-quadratic-analytic-identities` and `gap:newform-central-analytic-interface` have no occurrence.
- Elaboration: `lake env lean` on `Suggested.lean`: 7 `sorry` warnings, no error.
- Dependency check: `depcheck: 34 roadmaps, 167 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Automatic checks: all pass at this head. Changes outside the folder all lie in the pull request's other roadmap folders. Title and description: “49 gap declarations become ordinary citations” and the row “ModularForms | §7.2, §10E” agree with this folder's change; no sentence is contradicted.

Overlap check: read ModularIwasawaMainConjecturesPartII, RankOneConverse, RationalTwoTorsionTwoConverse, KatoEulerSystems (open) and RankZeroOneBSDPartII (main) for the changed objects; the quadratic base change factorization has one owner, EllipticCurveModularity R29.6 (RankZeroOneBSDPartII cites the same unit), and the G_(F,S) Euler characteristic one owner, ArithmeticGaloisDuality §D7.8; nothing else is shared by the change. #4628 and #4629 conflict with this pull request in other folders only.

Source independence: changed passages only: 6 passages compared with 0 sources, the changed lines being citations of roadmap sections with no source locator; largest share BT; no layer added, removed or reordered, so the contents were not compared.

Research link: Layers 0–4 prove the rank-zero p-converse of Burungale–Tian (BT Theorems 1.1 and 3.1, 2025) through Kato's reciprocity law (Kato Theorem 12.5, 2004); Layers 5–6 are the twist nonvanishing statistics that use it with Bhargava–Klagsbrun–Lemke Oliver–Shnidman (BKLOS, 2019). Rests on the README and BT §§1, 3.

## Not verifiable

- Kato's displayed period formula in Theorem 12.5(1): the extraction is garbled at the formula, as the previous review records; not reread this round.
- The supplier sections cited by untouched text were not reread this round; the citation resolver finds none missing.

## Source issues

- **Gap** in BT at proof of Theorem 1.1, arXiv v2 p. 6: the source identifies the dual Selmer group tensored with K with untwisted modular Bloch–Kato spaces without argument; it should give the Tate-module comparison with the central twist and λ-adic coefficients; affects the proof.

## For the human reviewers

- **Conditionality.** The headline theorems rest on eleven declared supplier gaps (`TauCetiRoadmap/CMRankZeroConverse/README.md`, Exact supplier contracts). The board's design plan still lists two more, which the README now cites as ModularForms §7.2 and EllipticCurveModularity R29.6.
- **Licence.** BT was read as the arXiv version (v2) and its locators are that version's; BKLOS was read from an author's page.
