# Review of ZerosOfEllipticLFunctions (pull request #7622 at a88d793)
**Verdict:** accepted

**Summary.** Possibly out of scope: headline 6.3 (symmetric powers) rests only on an unrefereed preprint whose Lean library omits it; a maintainer has ruled the pull request in scope. Accepted: no finding. This is an incremental re-review of the 6 lines added since `992367a`, one new bullet of the Downstream consumers: its two statements on zeros agree with 2.2, 4.2, 6.2 and 6.3, and its sentence about ArithmeticTensorProductFormula agrees with that roadmap's Summary at its open head. The earlier small correction is repaired; one format note is carried, not blocking; the scope question is the only one left to a human.

## N01 — Three supplier names are nested roadmaps written without their parent

`### From TauCetiRoadmap.RiemannHypothesisStatementsAndConsequences` and `### From TauCetiRoadmap.GeneralizedRiemannHypothesisFromWindowBounds` (and PositivityOfDirichletSeriesWithKernels in the Scope section) are sub-roadmaps of RiemannHypothesisForDirichletLFunctions; a reader who opens `TauCetiRoadmap/RiemannHypothesisStatementsAndConsequences` finds no folder. Naming the parent once would help.

## Previous findings

The previous review, of `992367a`, had no finding (no R item). Its two other remarks:

- C01 — repaired: the Downstream consumers now have a fourth bullet, "A derivation of the tent hypothesis, of 4.1 for `E` and of 6.3 for `Sym^m E`, uses 4.2 and 6.3", and the description's paragraph now says the same.
- N01 — not repaired: the three headings are unchanged (N01 above).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| New bullet, elliptic clause: tent hypothesis of 4.1 gives "every zero of `Λ(E, s)` has real part `1` (2.2)" through 4.2 | 4.2 as stated; 11a1 | 4.1 gives `T_(E,h)` bounded for `h < h₀`, so one `h ≤ min(h₀/2, log 2)` meets 4.2; 4.2 concludes the hypothesis of 2.2, critical line `Re s = 1` from `Λ(2 − s) = ±Λ(s)` | agrees | none |
| New bullet, symmetric-power clause: under `(CFE_m)`, zeros of `Λ(Sym^m E, s)/Λ_0(s − m/2)^(e_m)` on `Re s = (m + 1)/2` | `m = 1`; `m = 4`, `y² = x³ − x`; non-CM `m = 4` | `u = s − m/2`, `Re u = 1/2` ⇔ `Re s = (m+1)/2`; `m = 1`: `e_1 = 0`, `Re s = 1`, the elliptic clause; CM `m = 4`: `e_4 = 1`, quotient by `Λ_0(s − 2)`, line `5/2`; non-CM: `e_4 = 0` | agrees with the first bullet of 6.3 | none |
| New bullet, the family's end result | ArithmeticTensorProductFormula at its open head `f8019b2`, Summary | it lists "every zero of the completed L-function of an elliptic curve over ℚ lies on the central line Re s = 1 (ZerosOfEllipticLFunctions)" among three results "reached … from named inputs" | agrees; no `*Needs:*` line names it | none |

The rows of the previous review for the untouched statements stand as in that review, of `992367a`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Downstream consumers (fourth bullet) | ArithmeticTensorProductFormula (Summary; open pull request that adds it) | yes | yes | named as a consumer, not a supplier; Parts II and III of that family name the same result under this roadmap's former name |

- Changed passages: 1 (six added lines in Downstream consumers), read against 2.2, 4.1, 4.2, 6.2, 6.3 and the Summary. No `*Needs:*` line, target, source or Lean statement changed.
- Cross-roadmap citations resolved in the changed passage: 1, at the open head of the pull request that adds the cited roadmap.
- Dependency check: `depcheck: 80 roadmaps, 298 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with RankAndOrderOfVanishing read at its open head. Every automatic check passed; no change outside the folder; no fingerprint change.
- Elaboration of `TauCetiRoadmap/ZerosOfEllipticLFunctions/Suggested.lean`: nine `sorry` warnings, nothing else; the file is unchanged since `992367a`.
- Seeded sample: none of the 15 sampled targets lies in the changed passage; their rows stand as in the previous review.
- `metadata.toml`: `topic = "math.NT"`, `core = true`.
- Pull request text: title and description read against this head; the summary block's sentences on the derivation and on ArithmeticTensorProductFormula match the new bullet; no remark.
- Filed text: none found.

Overlap check: read RankAndOrderOfVanishing, RiemannHypothesisStatementsAndConsequences, ZerosOfLFunctions; the completion-to-L bridge is owned by RankAndOrderOfVanishing §§2.2, 5.1, 5.2 and cited here; nothing else shared.

Source independence: changed passages only: 1 passage compared with 1 source (OAI26RHE), none shared; largest share OAI26RHE, 28 of 39 locators; no layer added, removed or reordered, so the arrangement stands as compared in the earlier review: independent.

Research link: Layer 5 is the explicit formula of Mestre (1986) and the second-primitive formula of Suzuki (2025) for tent weights; 5.5 and 5.7 feed the conditional analytic-rank bounds of Mestre and Bober (2013); 6.3 is the hypothesis of effective Sato–Tate estimates. Rests on the README and on Mes86, Bob13, Suz22 as read.

Scope: POSSIBLY OUT OF SCOPE — published mathematics fails for headline 6.3 and the tent criterion in symmetric-power form: only OAI26RHE (OpenAI preprint, unrefereed) states them, and its formal library's guide says symmetric powers are not formalised, so decision 1 covers the elliptic statements only. Field: number theory. Verified venues: Mes86, Compositio Math. 58 (1986); Bob13, Open Book Series 1 (2013); Suz22, Int. J. Number Theory 21 (2025). No cited author is the pull request's author. A maintainer has decided the pull request is in scope.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- Scope: 6.3 (symmetric powers) has no refereed source; OAI26RHE Theorems 1.3 and 11.17 state it, and openai/math's `lean/docs/386.md` says that extension is not formalised. Here it is conditional on `(CFE_m)` and a tent bound.
- Licence: `IsEllipticCompletion` and `EllipticRiemannHypothesis` model `HW.IsCompletion` and `HW.EllipticRH` of openai/math `lean/OAI/NumberTheory/RankCircuits/Arithmetic.lean`, with other names and signatures; that repository's licence was not read.
