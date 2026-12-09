# Review of QSeriesPartitionsAndMockModularForms (pull request #4856 at cb1d41f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 55 lines changed since `1d53fcf`. In the README the change is two lines: the supplier contracts now name the Mathlib and Tau Ceti commits that the repository pins, which repairs the second small correction of the previous review; every declaration and file the two contract sections name exists at those commits, and `Suggested.lean` elaborates. The other 51 lines are the generated `PROGRESS.md` and `STATUS.md`, identical to `main`. No statement changed and no finding; one small correction, about the pull request's description, and no format note. Nothing is left for a human to decide.

## C01 — The description does not say that this pull request replaces the two library commit hashes in this README's supplier contracts

The description presents the change to this roadmap as the closing of one gap declaration by citations of MetaplecticAutomorphicForms §2.8a. At this head the README also differs from `main` under "From Mathlib" (line 1689) and "From Tau Ceti" (line 1714), where the pins now read `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52` and `f98bd9c3c208db35fc8f57a4d28b8c152fb83008` in place of `1b1ccf4b…` and `2fd255d9…`. The new values are right (they are the two revisions of `lake-manifest.json`), but a reader of the description does not expect these lines in the diff. One sentence in the notes for review would do: "In QSeriesPartitionsAndMockModularForms the two pin lines of the supplier contracts are updated to the commits the repository pins."

## Deferred findings

- D01 — stands

## Previous findings

- none: the previous report (of `1d53fcf`) had no finding. Its small correction C01 (extraction line numbers in the locators) is deferred as D01 and not written again. Its small correction C02 is repaired: "Mathlib pin: `9a422c5b…`" and "Tau Ceti pin: `f98bd9c3…`", the manifest's revisions.

## Verified sound

| Statement | Instances tried | Roadmap side | Computed / other side | Result |
|---|---|---|---|---|
| Mathlib contract (under the changed pin line): η(−1/z)=(√i)⁻¹·√z·η(z), principal roots, cited by §5.2 | z=0.3+0.8i, −1.7+0.4i, 2i | (√z/√i)·η(z)=0.7469341577−0.0802643492i, 1.2147996196+0.1884307691i, 0.8377557635 | η(−1/z) from the product, 400 factors: 0.7469341577−0.0802643492i, 1.2147996196+0.1884307691i, 0.8377557635 | holds; pinned `ModularForm.eta_comp_eq_csqrt_I_inv` states `(sqrt I)⁻¹ • (sqrt * η)` on the upper half-plane |
| Same contract: translation law η(z+1)=exp(2πi/24)η(z) used with it for the multiplier of §5.2 | same three z | exp(πi/12)η(z)=0.7677780681+0.2665371746i, 0.9003487534−0.2338975721i, 0.5721978275+0.1533199458i | η(z+1): the same three values to 10 places | holds |
| Tau Ceti contract (the changed line 1714): hypotheses of `CuspFormClass.eichlerIntegral_slash_apply` | declaration opened at `f98bd9c` | "integral weight k=n+2, arithmetic level and positive strict periods" | `[Γ.IsArithmetic]`, `(hk : k = n + 2)`, `(hh : 0 < h) (hΓ : h ∈ Γ.strictPeriods)`, likewise `h'` | agrees |
| Pin lines 1689 and 1714 | `lake-manifest.json` and the two checked-out packages | `9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52`, `f98bd9c3c208db35fc8f57a4d28b8c152fb83008` | manifest `rev` and package heads: the same two hashes | agrees |

The rows for the statements the change does not touch stand as in the previous review, of `1d53fcf`.

- Source locators checked against the text: 0 new; the changed passages (two commit hashes) carry no locator and no sampled target lies in or depends on them. The sample stands as previously reviewed.
- Library declarations checked at the pins: all 42 Mathlib names of the "From Mathlib" table and its closing paragraph in the 17 files it names (Mathlib `9a422c5`); the 18 Tau Ceti names of the four "From Tau Ceti" paragraphs in `EichlerIntegral/Transformation.lean`, `Erf/Basic.lean`, `IncompleteGamma/Basic.lean` and `DiamondOperators.lean` (Tau Ceti `f98bd9c`). None missing.
- The pinned Tau Ceti does not yet contain the Rogers–Ramanujan counting and analytic theorems or the crank generating function that the generated status text reports (they are at a later library commit), so `Suggested.lean` restates nothing the pin proves.
- Cross-roadmap citations resolved: MetaplecticAutomorphicForms §2.8a at this head (heading at line 524 of its README), unchanged in subject. Two gap declarations remain in the README (`gap:analytic-elliptic-regularity`, `gap:vector-bundle-dolbeault`), as its scope sentence says.
- Record: against `main` the folder differs in `README.md` only, 26 lines (the 22 of the earlier reviews and the 4 of the two pin lines); 11 layers at the merge base, 11 at the head; no heading or Lean declaration removed, added or restated. `PROGRESS.md` and `STATUS.md` equal `main`. Outside this folder the pull request changes only the roadmap folders it names as its own.
- Dependency check: `depcheck: 34 roadmaps, 161 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `TauCetiRoadmap/QSeriesPartitionsAndMockModularForms/Suggested.lean`: 19 `sorry` warnings, no error, nothing else. The worker's automatic checks all passed; no declaration's signature changed.
- Overlap check: read HalfIntegralWeightModularForms, PartitionFunctionAsymptotics, SpecialFunctionsTheta; nothing shared. The open revision that closes the analytic number theory gaps still conflicts in this README; the description names it and the order.

Source independence: changed passages only; 2 passages compared (the two pin lines, which are commit hashes) with 0 sources, none shared; largest share Zwegers2002, 26 of 83 locators, as in the previous review; arrangement not compared, as no layer is added, removed or reordered.

Research link: Layers 5–6 and 10–11 state Zwegers' completion of Appell–Lerch sums (Zwegers 2002, Theorem 1.11) and its use by Bringmann–Ono (2006) for rank generating functions as harmonic Maass forms; Layer 4 states the Watson (1938) and Atkin (1967) congruences and the Andrews–Garvan (1988) crank. Rests on the README summary and Zwegers2002 §1.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
