# Review of EllipticFunctionsLiouvilleTheory (pull request #9292 at 597216f)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 24 lines changed since `74095c6`. The proof route of §4.5 now evaluates the removable continuation of `F − G` at `0`, which repairs the one finding of the previous review, and the new Check on the raw value was recomputed and is true; the four added supplier-contract entries match the pinned declarations. Two small corrections on text this pull request did not write and one format note remain, none blocking; nothing is left for a human to decide beyond the final approval.

## C01 — Untouched text: the module docstring of `Suggested.lean` still says the pins have no Weierstrass σ

In `TauCetiRoadmap/EllipticFunctionsLiouvilleTheory/Suggested.lean`, line 32, “the pinned libraries, which have no Weierstrass `σ`” gives the reason the product formula of §3.2 is not stated. The pinned Tau Ceti defines `PeriodPair.weierstrassSigma` in `TauCeti/Analysis/SpecialFunctions/Elliptic/Weierstrass/Sigma.lean`, and the supplier contracts of this README now list two theorems about it for §4.5. This is for a separate pull request: correct the stated reason and reconsider the §3.2 signature against that carrier.

## C02 — Untouched text: the two addition targets of §4.3 in `Suggested.lean` restate pinned Tau Ceti theorems

`weierstrassP_add` and `derivWeierstrassP_add` (`TauCetiRoadmap/EllipticFunctionsLiouvilleTheory/Suggested.lean`, lines 278 and 288) have the hypotheses and conclusions of `PeriodPair.weierstrassP_add` and `PeriodPair.derivWeierstrassP_add` in `TauCeti/Analysis/SpecialFunctions/Elliptic/AdditionTheorem.lean`, so they ask an implementer for nothing. In a separate pull request, keep the §4.3 statements in the README, name the two declarations on an `*In Tau Ceti:*` line, and drop the admitted restatements.

## N01 — One line of the repaired proof route of §4.5 is 171 characters long

In `TauCetiRoadmap/EllipticFunctionsLiouvilleTheory/README.md`, line 670 (“The second and third identities are §4.3 …”) was joined with the next sentence and no longer wraps at the width of its paragraph. Rewrapping it changes nothing else.

## Previous findings

- R01 — repaired: “The removable continuation of `F − G` is entire and elliptic, hence constant by §2.1; its value at `0` is `0` by the displayed Laurent expansions.” A Check now separates this value from the raw one.
- C01 — not repaired (text that is not this pull request's): `Suggested.lean` line 32 still reads “which have no Weierstrass `σ`”. Written again as C01.
- C02 — not repaired (text that is not this pull request's): `weierstrassP_add` and `derivWeierstrassP_add` are still admitted at lines 278 and 288. Written again as C02.
- N01 — repaired: the supplier contracts list `PeriodPair.weierstrassZeta_add`, `PeriodPair.deriv_derivWeierstrassP`, `PeriodPair.weierstrassSigma_two_mul` and `PeriodPair.logDeriv_weierstrassSigma`, each with its file and its use in §4.5.

## Verified sound

`Λ = ℤ + ℤ(0.3 + 1.1i)`, `t = 0.13 + 0.21i`. Values recomputed in this review from the `q`-expansions of `℘` and `℘′` (120 terms), independently of the theta series of the previous review.

| statement | instances tried | left value | right value | result / change |
|---|---|---|---|---|
| §4.5 new Check: raw value of `F − G` at `0` | junk values `ζ(0)=℘(0)=℘′(0)=0` at the pins; `w=t` | `F(0)=0`, `G(0)=℘′(w)/(2℘(w))`; `℘(t)=−7.59139−14.40917i`, `℘′(t)=132.50395+15.42693i` | `−℘′(t)/(2℘(t))=2.31510303−3.37820455i`; README `2.31510 − 3.37820i` | true; nonzero, so it tests the route |
| §4.5 route: constant of the continuation | Laurent expansions at `0`, fixed `w` | `F`: `−1/z + 0 − ℘(w)z` | `G`: `−1/z + 0 − ℘(w)z` | constant term of the difference `0`; repaired sentence true |
| §4.5 tangent slope (Check next to the changed one) | `z=w=t` | `℘″(t)/℘′(t)=−6.02297093+10.49672882i` (finite difference) | README `−6.02297 + 10.49673i` | agrees |
| Contract entry `weierstrassZeta_add` | declaration opened | hypotheses `u, v ∉ Λ`, `℘(u) ≠ ℘(v)` | entry: “for `z, w ∉ Λ` with `℘(z) ≠ ℘(w)`” | same |
| Contract entry `deriv_derivWeierstrassP` | declaration opened | `deriv ℘′ z = 6℘(z)² − g₂/2`, `z ∉ Λ` | entry: the same formula for `z ∉ Λ` | same |
| Contract entry `weierstrassSigma_two_mul` | declaration opened; `z ∈ Λ` | both sides `0` there; no hypothesis on `z` | entry: “for every `z`” | same |
| Contract entry `logDeriv_weierstrassSigma` | declaration opened | `logDeriv σ z = ζ(z)`, `z ∉ Λ` | entry: “`σ′/σ = ζ` off `Λ`” | same |

The rows of the previous review for the untouched statements stand as in that review, of `74095c6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.5 | §2.1, this roadmap | yes | an elliptic function without poles is constant | applied to the continuation, as the route now says |
| 4.5 | §3.1, this roadmap | yes | `ζ`, its quasi-periods and derivative | unchanged |
| 4.5 | §4.3, this roadmap | yes | addition theorems where `℘(z) ≠ ℘(w)` | unchanged; no other roadmap is cited by the changed section |

- Library declarations opened at the pins: 4 of the new contract entries (`Weierstrass/Addition.lean` for the ζ addition and σ duplication, `AdditionTheorem.lean`, `Weierstrass/Sigma.lean`), and the three zero-value statements (`PeriodPair.weierstrassP_zero`, `PeriodPair.derivWeierstrassP_zero` in Mathlib, `PeriodPair.weierstrassZeta_zero` in Tau Ceti) behind the new Check.
- Cross-roadmap: the consumer's citations EllipticCurveEnvironments §§2.4 and 2.7 of §§2.1, 3.1, 4.3 and 4.5 resolve at this head; the change adds no supplier edge.
- Change: 19 insertions, 5 deletions, README only; no heading, id, statement or Lean declaration changed; nothing outside the pull request's two roadmap folders; no fingerprint transition; `metadata.toml` has `core = true`.
- Automatic checks: all passed, the targeted build and the supplier-gap check included. Run again here: `depcheck: 169 roadmaps, 953 edges, 0 problem(s)`; `sections: 0 finding(s) against 19d1e784e0d3 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: `Suggested.lean` elaborates with exit 0 and 29 `sorry` warnings only; the file is unchanged since `74095c6`.
- Pull request's text: the paragraph on supplier additions names §4.5, its declaration, the consumer line, the four contract inputs and the continuation with its Check; all agree with this head.
- Filed text: none found.

Overlap check: read SpecialFunctionsJacobiElliptic, SpecialFunctionsTheta and SpecialFunctionsLame (main and the open revision that also touches this roadmap, which merges cleanly) and ZerosOfLFunctions; nothing shared with the changed passages, which add no object.

Source independence: changed passages only — 3 passages (the repaired sentence, the new Check, the four contract entries) compared with 3 texts, the pinned `Weierstrass/Addition.lean`, `AdditionTheorem.lean` and `Weierstrass/Sigma.lean`; none shared beyond formulas. The change adds no source locator; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The README places this lattice-side theory beneath ModularCurvesPartII's elliptic-curve uniformization and the Jacobi and Lamé roadmaps. The added chord-and-tangent formula also supplies EllipticCurveEnvironments §2.4(c). Whittaker–Watson (1927), Ch. XX, is the classical source named by the README and by DLMF §23.10; the connection rests on those explicit statements of use.

Scope: mainstream mathematics — the headlines are textbook theorems (Whittaker–Watson, CUP 1927; Lang, Springer GTM 112, 1987; Freitag–Busam, Springer 2009, as the README cites them). The added §4.5 is the ζ and ℘ addition and duplication theorems, DLMF §23.10, (23.10.1), (23.10.2), (23.10.7), (23.10.9), read at dlmf.nist.gov (NIST).

## Not verifiable

- The textbook locators of the unchanged §§1.1–4.4 were not read again: an incremental re-review reads the changed passages, and these carry no source locator.

## Source issues

- none

## Filed text

Filed text: none found.

## For the human reviewers

- none
