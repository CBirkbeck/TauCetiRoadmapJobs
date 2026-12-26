# Review of KatoEulerSystems (pull request #7284 at 26b4db1)

**Verdict:** accepted

**Summary.** Accepted: no blocking finding remains in this incremental re-review of 0 changed lines since `b41d2ab`. The title and description accurately cover this folder's two citation edits against the merge base, and the relevant suppliers still state the inputs used. There are no small corrections and two carried format notes on untouched text, neither blocking; no additional question needs a human decision.

## N01 — Untouched text: README §4.10, lines 1919–1920, leaves the meaning of “weights” implicit

In `TauCetiRoadmap/KatoEulerSystems/README.md`, “lowers the weights by `2r`” means Frobenius weights; the cited `PadicHodgeRegulators` §0.1 uses Hodge–Tate weight. “Lowers the Frobenius weights by `2r`” would be unambiguous. This is unchanged text from `main`, for a separate pull request.

## N02 — Untouched text: README §4.1a, line 1550, gives no locator for the coefficient `a₅ = −1`

The second Check in `TauCetiRoadmap/KatoEulerSystems/README.md` gives this coefficient for the form in `S₃(38, χ₋₁₉)`. A locator for the coefficient would let a reader verify the ordinary-prime example. This carried note concerns unchanged text from `main`, for a separate pull request.

## Previous findings

The review of `b41d2ab` had no R-numbered findings or small corrections. N01 and N02 remain unchanged and are carried above as nonblocking format notes.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §4.2: boundary nonvanishing transported through §R16.5.3 | k = 2, 3, 4; ranks 2 and 1 | Shifted edge 1+(k−1)/2 = 3/2, 2, 5/2; claimed (k+1)/2 = 3/2, 2, 5/2. Pole-isomorphism impossible: ranks 2 ≠ 1. | Equal boundaries; k−1 minus edge = −1/2, 0, 1/2, explaining the separate weight-two input. | none |

The rows for untouched statements stand as in the previous review, of `b41d2ab`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and supplier contracts, lines 3344 and 3460; §4.2 | AutomorphicLFunctionsAndLocalFactors §AL.3.6.3 | yes, main and head | yes: partial Rankin–Selberg nonvanishing on Re(s) ≥ 1, pole exception and regular nonzero removed factors | identical supplied statement |
| Same passages | GL2AutomorphicRepresentationsAndTransfer §R16.5.3 | yes, main and head | yes: L(s,π_f) = L(f,s+(k−1)/2), including bad factors | identical supplied statement |

- Folder changes: 0 since `b41d2ab`; against the merge base, 2 added and 2 removed citation lines, with no changed target, layer, declaration or supplier set. Both review files are regular files; `core = true` remains present.
- Source locators newly checked: 0; no seeded target lies in a changed passage. The §4.2 normalization was recomputed for the citations retained by this revision. No new library comparison or one-tactic probe was needed for the unchanged Lean statements.
- Supplier sections reopened: 2 at main and head. The intervening `ModularSymbolsPadicLFunctions` supplier-table edit matches its existing §§1.3, 2.5 and 4.1 citations and changes no input Kato consumes.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check. Repeated dependency check: `depcheck: 159 roadmaps, 844 edges, 0 problem(s)`; no UPWARD or CYCLE line. Repeated section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`.
- Direct elaboration of `Suggested.lean` passed, with only `declaration uses sorry` at lines 52 and 77. The three supplied elaborated signatures agree with the unchanged file; no binder change.
- Pull request text: “Tighten up automorphic-forms citations” and the first description bullet cover this existing roadmap's two citation edits; no removed section, declaration or supplier is omitted. Outside changes lie only in the folders and fingerprint record assigned to this pull request; the stated merge arrangements cover the reported conflict.
- Filed text: none found.

Overlap check: read the scopes of ModularIwasawaMainConjectures, ModularIwasawaMainConjecturesPartII and BeilinsonFlach; no ownership change. Kato retains geometric classes and single-form bounds, the neighbours retain main-conjecture comparisons, elliptic-unit theory and Rankin–Eisenstein classes; boundary nonvanishing remains owned by AutomorphicLFunctionsAndLocalFactors §AL.3.6.3.

Source independence: changed passages only: 0 passages compared with 0 sources, since the folder has no changed passage; largest share carried from the previous review, Kato2004, roughly 90 of about 265 locators. Contents comparison not repeated: no layer was added, removed or reordered.

Research link: the cited boundary nonvanishing is the Jacquet–Shalika (1976) input to Kato's (2004) Theorem 13.5(1) and Proposition 13.7, which make the zeta-element module non-torsion and feed Theorems 12.4–12.5 on Selmer bounds for modular forms. Based on the README (4.2, 7.1) and Kato2004 §13.

Scope: mainstream mathematics — the change adds no section, target or source and only sharpens two citations; the roadmap's headline source is Kato, Astérisque 295 (SMF, 2004), venue read from its running head; Jacquet–Shalika, Invent. Math. 38 (1976), as the README gives it, text not read.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint report could not be made (the check failed or ran out of time); the record's classifications were not checked. This is not a defect of the pull request.
- Jacquet–Shalika 1976 and Rohrlich 1988 remain settled as uncertified; their texts were not reopened in this zero-line re-review.

## Source issues

- none

## For the human reviewers

- none
