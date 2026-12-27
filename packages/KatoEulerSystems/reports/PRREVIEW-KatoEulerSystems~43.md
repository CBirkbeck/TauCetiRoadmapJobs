# Review of KatoEulerSystems (pull request #7284 at 26b4db1)

**Verdict:** accepted

**Summary.** Accepted: this incremental re-review of 0 changed lines since `26b4db1` finds nothing blocking. The folder's two citation edits against the merge base still point at supplier sections that state what §4.2 uses, and the pull request's title and description agree with that change. There are no small corrections and two carried format notes on untouched text, neither blocking; nothing is left for a human to decide.

## N01 — Untouched text: README §4.10, lines 1920–1921, leaves the meaning of “weights” implicit

In `TauCetiRoadmap/KatoEulerSystems/README.md`, “lowers the weights by `2r`” means the Frobenius weights, while the cited `PadicHodgeRegulators` §0.1 speaks of Hodge–Tate weights, which the same sentence calls degrees. “Lowers the Frobenius weights by `2r`” would be unambiguous. The text is unchanged from `main`, so this is for a separate pull request.

## N02 — Untouched text: README §4.1a, second Check, line 1550, gives no locator from which `a₅ = −1` can be read

The Check cites Brown–Ghate, Example 4.3.4, for the form in `S₃(38, χ₋₁₉)`. That example supports ordinarity at 5 and the splitting of B there, but the coefficient is not legible in that form in the copy read. The value itself is right: the LMFDB newform 38.3.b.a has q-expansion `q + βq² + 2βq³ − 2q⁴ − q⁵ − …` over `ℚ(√−2)`. Naming that label beside the example would let a reader check the coefficient. The text is unchanged from `main`, so this is for a separate pull request.

## Previous findings

The review of `26b4db1` had no R-numbered finding and no small correction. Its format notes N01 and N02 concern text that is unchanged; both are carried above, N02 with the coefficient now confirmed.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §4.2: zero-free region of §AL.3.6.3 moved through `L(s,π_f) = L(f,s+(k−1)/2)` of §R16.5.3 | k = 2, 3, 4; ranks 2 and 1 | Shifted edge 1+(k−1)/2 = 3/2, 2, 5/2; README's (k+1)/2 = 3/2, 2, 5/2. r = k−1 = 1, 2, 3: below, on, inside. Pole needs equal ranks: 2 ≠ 1. | Agree; k = 2 falls outside (1 < 3/2), as the text says by using Rohrlich there; the Checks' k = 3 edge and k = 4 interior match. | none |

The rows for untouched statements stand as in the previous review, of `26b4db1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.2 (and its summaries in the scope paragraph, line 3344, and the supplier contracts, line 3460) | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes, on main and at this head | yes: no zeros of the finite partial Rankin–Selberg function on Re(s) ≥ 1 for unitary cuspidal inputs over a number field, poles only for twisted-dual pairs, removed factors regular and nonzero | same text on main and at the head |
| 4.2 (same passages) | GL2AutomorphicRepresentationsAndTransfer §R16.5.3 | yes, on main and at this head | yes: `L(s,π_f) = L_f(s+(k−1)/2)` for a primitive newform of weight k ≥ 2, bad-prime factors included | same text on main and at the head |

- Folder change: 0 lines since `26b4db1`; against the merge base `c1c913c`, 2 lines added and 2 removed in the README, both replacing “Layer AL.3” by `§AL.3.6.3`; no heading, layer, target, Lean declaration or supplier added or removed. `metadata.toml` keeps `core = true`.
- Source locators checked against the text: 1 (Brown–Ghate, Example 4.3.4, for N02); no seeded target lies in a changed passage. One external lookup: LMFDB 38.3.b.a.
- Supplier sections opened: 2, each on main and at this head; the citation table above covers them. Library declarations newly opened: 0 (no Lean statement changed).
- Automatic checks: all of the worker's passed, including the targeted build and the supplier-gap check. Dependency check, run again: `depcheck: 166 roadmaps, 956 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check, run again: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/KatoEulerSystems/Suggested.lean`: passes; the only warnings are `declaration uses sorry` at lines 52 and 77. The three elaborated signatures show no lost binder.
- Pull request text: the title “Tighten up automorphic-forms citations” and the first description bullet (prerequisite citations narrowed from layers AL.0–AL.5 to the sections used) describe this folder's change exactly; no section, declaration or supplier of this roadmap is removed, so nothing is left unstated. The description's merge-order paragraph covers the reported conflict with the other open revision. Changes outside this folder lie only in the other folders the pull request owns and its fingerprint-change record.
- Overlap facts: no cited id dropped by an open pull request, none defined only by an open revision, none of this roadmap's ids dropped.
- Filed text: none found.

Overlap check: read ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII, BeilinsonFlach; nothing newly shared. KatoEulerSystems keeps the geometric zeta classes and the single-form bounds, the neighbours keep the main-conjecture comparisons and the Rankin–Eisenstein classes, and boundary nonvanishing stays with AutomorphicLFunctionsAndLocalFactors §AL.3.6.3.

Source independence: changed passages only: 0 passages compared with 0 sources, since the folder has no changed passage; largest share as in the previous review, Kato2004, roughly 90 of about 265 locators. Contents not compared again: no layer added, removed or reordered.

Research link: the cited boundary nonvanishing is the Jacquet–Shalika (1976) input to Kato's (2004) Theorem 13.5(1) and Proposition 13.7, which make the zeta-element module non-torsion and feed Theorems 12.4–12.5 on Selmer bounds for modular forms. Based on the README (4.2, 7.1) and Kato2004 §13.

Scope: mainstream mathematics — the change adds no section, target or source and only sharpens two citations; the roadmap's headline source is Kato, Astérisque 295 (SMF, 2004), venue read from its running head; Jacquet–Shalika, Invent. Math. 38 (1976), as the README gives it, text not read.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made (the check failed or ran out of time), so the kinds given in the pull request's fingerprint-change record were not checked. This is not a defect of the pull request.
- Brown–Ghate, Example 4.3.4: the copy read shows a garbled coefficient expression with value −8 where the example illustrates the prime 5. With `a₅ = −1` neither `a₅²` (= 1) nor `a₂₅` (= −24) is −8, while `a₃² = −8`; whether this is a slip in the print or an artifact of the text extraction could not be decided without the printed page.
- Jacquet–Shalika 1976 and Rohrlich 1988 are settled as uncertified; their texts were not read.

## Source issues

- none

## For the human reviewers

- none
