# Review of MetaplecticAutomorphicForms (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `61d121e`: the `*Needs:*` line of 6.7 now cites the Tau Ceti record `TauCeti.NumberField.QuadraticForm.GlobalFormInvariants` and `GlobalFormInvariants.IsAdmissible` where it cited GlobalQuadraticForms Layer 3. The change came with the merge of `main`, both declarations exist at the pin and are what GlobalQuadraticForms itself resolves its Layer 3 to, and no statement or Lean declaration changed. No finding; one small correction (two locators still missing) and one format note, both carried from the previous review and not blocking; the two remarks on the description are deferred. Nothing is left for a human to decide.

## C01 — Sections 1.5 and 6.4b still cite Bargmann61, Bargmann67 and Weil65 without a locator

A reader cannot find the Fock-space statements of 1.5 in a 28-page and a 101-page paper, nor the mean-value formula of 6.4b in Weil65. In the source line of 1.5 (line 363) "Bargmann61; Bargmann67 for (iv)" carries no section or equation, and in the source line of 6.4b (line 1756) Weil65 has no section, while 6.4a cites §§V–VI of the same work.

Smallest change: add the section or equation numbers in line 363 and the section of Weil65 in line 1756.

## N01 — In the first Check of 3.9a, (iii) for `n=0` is trivially true, not vacuous

Unchanged (line 851): for `n=0` the hypothesis of (ii) holds and `U(V)=1`, so (iii) asserts a vector with `‖φ‖²>0`, which exists. "Holds trivially" would be the accurate word.

## Questions for the author

- 6.4a restricts the range `n<m≤2n` to `F` totally real, `E` totally imaginary and polynomial Fock data, as "the setting of Ichino07", and cites Ichino07, Theorem 1.1. Does that theorem carry these conditions? Ichino07 has no open copy, so I could check neither the theorem number nor its hypotheses.

## Deferred findings

- D01 — stands
- D02 — stands

## Previous findings

- The previous report, of `61d121e`, had no finding (it accepted); its four non-blocking remarks are accounted for here.
- C01 (missing locators) — not repaired: line 363 reads "Bargmann61; Bargmann67 for (iv)" and line 1756 "Weil65, the mean-value form of Siegel's formula"; written again as C01.
- C02 (the description does not state this folder's supplier-contract changes) — not repaired: deferred (D01)
- C03 (no order stated against #4856) — not repaired: deferred (D02)
- N01 (`n=0` "vacuous") — not repaired: line 851 reads "(iii) is vacuous"; written again as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 6.7 `*Needs:*` → Tau Ceti `GlobalFormInvariants`, `GlobalFormInvariants.IsAdmissible` | `K=ℚ`: `(n,d,p)=(1,1,1)`; `(1,1,0)`; `(3,−1,2)`; `(3,−1,1)`, all `s_v=1` | real condition `d=(−1)^(n−p)`: `1=1` ok; `1≠−1` fails; `−1=−1` ok, real Hasse sign `(−1)^(q(q−1)/2)=1`, product `1`; `−1≠+1` fails | admissible exactly for `x²` and `⟨1,1,−1⟩`; `−x²` (`d=−1`) and `⟨1,−1,−1⟩` (`d=+1`) excluded, as 6.7's coherence needs |
| 6.7 body "GlobalQuadraticForms Layers 3, 7, 8" against the new `*Needs:*` | GlobalQuadraticForms section map (Scope and ownership) | Layer 3 resolves to `GlobalFormInvariants` (3.1), `IsAdmissible` (3.2): the same two names | body, Layer 6 Dependencies and the contract paragraph still resolve; no contradiction |

The rows of the previous reviews stand for every other statement, as in the review of `61d121e`: the change touches no statement.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 6.7 | Tau Ceti `TauCeti.NumberField.QuadraticForm.GlobalFormInvariants`, `GlobalFormInvariants.IsAdmissible` | yes, at the pin | yes (the record `(n, d, s_v, p_w)` and its admissibility: real discriminant sign, finite support, rank 1 and 2 constraints, Hasse product one) | replaces GlobalQuadraticForms Layer 3 |
| 6.7 | GlobalQuadraticForms Layer 7 | yes (7.2–7.4) | yes (existence of a global form with prescribed local forms; realization of admissible records) | unchanged |
| 6.7 | GlobalQuadraticForms Layer 8 | yes (8.1) | yes (isometry exactly when the records coincide) | unchanged |
| 6.7 | QuadraticFormInvariants §6C | yes | yes (Hilbert symbol and local Hasse invariant, nonarchimedean) | unchanged |
| 6.7 | AutomorphicSpectralTheory §§2.4, 2.6 | yes | yes (continuation and functional equation of Eisenstein series; polar hyperplanes and residues) | unchanged |

- Seeded sample: none of its fifteen targets has a changed line; they were not re-read against their sources.
- Source locators checked against the text: 0 (the changed clause carries none; the AGHMP18 locator on the same line is unchanged).
- Library declarations opened at the pin (Tau Ceti `f98bd9c`): `GlobalFormInvariants` and `GlobalFormInvariants.IsAdmissible` in `TauCeti/NumberTheory/QuadraticForm/Global/Invariants.lean`, namespace `TauCeti.NumberField.QuadraticForm`.
- Cross-roadmap citations resolved: the 5 rows above, at this head; GlobalQuadraticForms and QuadraticFormInvariants are on `main` and not changed by this pull request.
- Record: no layer, item or id removed or renumbered; the changed line is now the line `main` has, so it is no longer part of this pull request's change to the folder (276 lines against `main`, README only).
- Dependency check: `depcheck: 36 roadmaps, 160 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all pass. `Suggested.lean` is unchanged and elaborates with four `sorry` warnings only.
- Overlap check: read ThetaKernelsForUnitaryDualPairs, AutomorphicLFunctionsAndLocalFactors, ThetaLiftsForDefiniteUnitaryGroups; nothing shared beyond what the review of `61d121e` records (number-field Fourier analysis owned by AnalyticNumberTheoryPartII §§5.3g–5.3h, the curve case by AutomorphicLFunctionsAndLocalFactors §AL.0.6.1, both cited). No cited id is dropped by an open pull request; #2772 and #5417 merge cleanly with this head, #4856 still conflicts in this README (D02).
- Title and description: read against this head; the change of this round is text of `main` and needs no sentence; what they leave unstated about this folder is D01 and D02.

Source independence: changed passages only; 1 passage compared with 1 text (the new clause of the 6.7 `*Needs:*` line against the docstrings of the two Tau Ceti declarations; it is a list of names), none shared; largest share BFH90, 94 of 297 locator lines (as before); contents not compared, since the diff adds, removes or reorders no layer.

Research link: Layers 3–6 carry the local Howe duality of Gan–Takeda (2016) and the Siegel–Weil and Rallis inner product formulas of Gan–Qiu–Takeda (2014); the added sections are the unitary inputs (Harris–Kudla–Sweet 1996, Li 1989, Liu 2021, Wu 2013, Weil 1965) of arithmetic theta lifting. Rests on the README overview and the sources read.

## Not verifiable

- Ichino07, Theorem 1.1 (6.4a): paywalled, no open copy; the theorem number and its hypotheses were not checked (see the question above).
- MVW87, Chapter 3, Théorème 5, p. 70: not held; checked in the previous review only through Kudla96, III.8, p. 58.
- AGHMP18, §6.1, equations (6.1.1)–(6.1.2) (6.7): not read this round; the locator is unchanged.
- Kudla94, Weil65, Bargmann61, Bargmann67, Li92, Mínguez08, Liu11, Rallis82, Braun41: not read (paywalled or not held), as before; no line citing them changed.

## Source issues

- none

## For the human reviewers

- none
