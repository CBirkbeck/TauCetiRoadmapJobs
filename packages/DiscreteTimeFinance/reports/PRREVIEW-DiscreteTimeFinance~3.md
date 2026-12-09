# Review of DiscreteTimeFinance (pull request #2876 at 5fadbd5)

**Verdict:** accepted

**Summary.** Accepted on an incremental re-review of the 19 lines changed since f9a8470, all in the README: one Summary sentence on superhedging duality and three passages that now put the completeness of the binomial tree under the hypotheses of 4.3, with the tree at `a = −1` as the counterexample. Each changed sentence was recomputed and is true, and no Lean statement changed. There are no findings, no small corrections and no format notes. Cuchiero's and Grasselli's notes still could not be read legally; that and the scope question are left to the human reviewers.

## Previous findings

- none: the previous report (of f9a8470) had no finding (no R01), no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| Summary: the supremum over equivalent measures is attained exactly when the claim is attainable (3.2 with 3.3) | trinomial call `(1, 0, 0)`; claim `X 1 − X 0 = (1, 0, −1)` | call: means `s`, `0 < s < 1/2`, supremum `1/2` not attained, call outside span of `1`, `(1, 0, −1)`; second: every mean `0`, attained | holds; follows from the point/open-interval dichotomy of 3.3 and 1.3 | none |
| 3.3 Check: tree `S₀ = 1`, `a = −1`, `b = 1/2`, `T = 2`, indicator of (down, up) | prices at the nodes; node identities; attainability | prices `1; 3/2, 0; 9/4, 0, 0, 0`; root `q/2 − (1 − q) = 0` gives `q = 2/3`, same at the up node, down node free; masses `4/9, 2/9, s/3, (1 − s)/3`; mean `s/3`, so `(0, 1/3)` | holds; gains are constant on the two paths after a down move, the indicator is `1` and `0` there | none |
| 2.2 Check: that tree is not complete; the tree is complete under the hypotheses of 4.3 | same tree; `T = 0`; `a = −2`, `b = 1`, `T = 3` | restrictions to `ℱ 2` (everything) differ with `s`, and `a < 0 < b` gives no arbitrage, so 2.2 says not complete; one path: one measure; `q = 2/3` only | holds, and agrees with the first Check of 4.3 and the second of 3.3 | none |
| Layer 3 Examples: in the tree under the hypotheses of 4.3 all of Layer 3 reduces to 1.3 | `a = −1/10`, `b = 1/5`, `T = 3`, call | one equivalent martingale measure (`q = 1/3`), complete, so superhedging price, price set and decomposition are the single mean `1252/135` of 1.3 | holds; without `a ≠ −1` the interval `(0, 1/3)` above refutes it, which the added clause now excludes | none |
| 3.3 `image_equivMartingaleMeasures_eq` (cited by the changed text) | the two trees above against the Lean disjunction | `a = −1`: second disjunct with `lo = 0`, `hi = 1/3`; `a = −1/10`: first disjunct, `c` the mean under `crrMeasure 3 (1/3)` | Lean statement and both Checks agree | none |

The rows of the previous review, of f9a8470, stand for every statement not listed here.

- Source locators checked against the text: the changed passages add or change no source locator; they cite only sections 3.3, 4.3 and 2.2 of this README, each resolved (the second Check of 3.3 is the tree with `a = −1`; the first Check of 4.3 has the masses `4/9, 2/9, s/3, (1 − s)/3`).
- Library declarations opened at the pin: none needed by the change; `equivMartingaleMeasures`, `IsCompleteMarket` and the statements of 2.2, 3.2 and 3.3 in `TauCetiRoadmap/DiscreteTimeFinance/Suggested.lean` were read against the changed Checks.
- Cross-roadmap citations: the change adds none; the citation resolver reports none missing on main or at the open heads.
- Dependency check: `depcheck: 36 roadmaps, 155 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed. Elaboration: `sorry` the only warning (13 theorems). No Lean declaration changed since f9a8470, so the signature comparison and the one-tactic probe of the previous review stand; the one flagged binder is the measurable space on `gains`, whose definition does not use it.
- Pull request text: title and description agree with this head; the change touches Checks and one Summary sentence, none of which the description states otherwise. No file changed outside the folder.

Overlap check: read FinancialMathematics, OptimalStopping, MarketImpact (on main and its open revisions), BinomialToBlackScholes, PortfolioTheory (open); as in the previous review, BinomialToBlackScholes cites 4.1 to 4.3 here as the owner of the tree, the Snell envelope is OptimalStopping's and is cited here; nothing has two owners, and the change moves no object.

Source independence: changed passages only: 4 passages compared with 2 sources (Kevei; Echenim–Guiol–Peltier), none shared (the passages are the roadmap's own counterexample and have no counterpart there); largest share Cuchiero, 23 of 32 citation sites, whose text and table of contents could not be read; the arrangement was not compared again, since the change adds, removes or reorders no layer.

Research link: The README attributes the first fundamental theorem on a finite space to Harrison and Pliska, the optional decomposition to Kramkov, the tree to Cox, Ross and Rubinstein, and names Dalang–Morton–Willinger as the extension to general spaces; it gives no years or locators for them. Rests on the README's References only.

## Not verifiable

- Every locator into Cuchiero's notes: the address the README gives is on another person's university page, which is not a place the text may be read from. The change touches none of them.
- Every locator into Grasselli's notes: the address is on an institute's site whose status could not be settled. The change touches none of them.
- Agreement of `Suggested.lean` with the Lean library `formal-mathfin` named in the References: not compared.

## Source issues

- none

## For the human reviewers

- **Scope.** All 32 source citations are to three unpublished lecture notes (Cuchiero 2016 draft, Grasselli 2010, Kevei 2026); the refereed literature (Harrison–Pliska, Kramkov, Cox–Ross–Rubinstein) is attributed in prose without locators (README lines 978–981).
- **Licence.** Cuchiero's notes are cited from a PDF on another person's university page (README line 950); Grasselli's, written up by two note-takers, from an institute's site (line 953). Neither host could be classified, and neither text was read.
- **Licence.** The References name a public Apache-2.0 Lean library, `formal-mathfin`, covering the same theorems for one asset; the description says `NoArbitrage` and `IsCompleteMarket` occur there with different statements. This was not compared.
- **Not tested.** Cuchiero (23 of 32 locators) could not be read: wording and arrangement unchecked. By locator numbers, Layers 1–5 ↔ §2.1–2.2, §2.3, §2.4–2.5, §3.1, §4.2; the `*Needs:*` lines force only Layer 1 first and Layer 5 after Layer 2.
- **Licence.** Kevei's notes were read from the author's own page as a version dated November 19, 2026; the file there may change, and the README cites it by theorem and section numbers of that version.
