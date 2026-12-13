# Review of GeneralizedRiemannHypothesisFromWindowBounds (pull request #3027 at f9436a3)
Folder: `TauCetiRoadmap/RiemannHypothesisForDirichletLFunctions/GeneralizedRiemannHypothesisFromWindowBounds/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 2 changed lines since `f0da4ff`. The only change is in the opening paragraph of Layer 5, which now cites ZerosOfLFunctions §9.5 where it cited §9.1; this follows the supplier, whose section on primitive Dirichlet characters (completed and uncompleted hypothesis) is §9.5 at this head, §9.1 now being the certificates of zeros in rectangles. No statement and no Lean declaration changed. There are no findings, no small corrections and no format notes; the questions left to the human reviewers are those of the previous report.

## Previous findings

- The previous report, of `f0da4ff`, has no finding of its own.
- R01 (carried there from an earlier round) — repaired: settled by a decision of the human reviewers. This head still lacks Layer 6 and §§5.4–5.6 and nothing else; the change since `f0da4ff` is one section number in a citation.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 5 opening: the completed-L-function form is drawn from 5.1 and 5.2 "through ZerosOfLFunctions §9.5" | §9.5 (iii) ⇒ (i) for primitive `χ`; `q = 1`; principal character mod 2 | 5.1 gives order of `L(·, χ)` ≤ 0 on `Re s > 1/2`, which is (iii) verbatim; `q = 1`: order −1 at `s = 1` satisfies (iii), (i) is RH via the `ζ` bridge; mod 2: zeros `2πik/log 2` on `Re s = 0`, (i) fails, primitivity needed and assumed | true | none |
| The former citation, §9.1, at this head | ZerosOfLFunctions §9.1 as it now reads | defines the rectangle certificate *HasZerosInRects*; states nothing on Dirichlet characters; the old §9.1 text is under §9.5 unchanged in subject | the renumbered citation is the right one | none |

The rows for the untouched statements stand as in the previous review, of `f0da4ff`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 5, opening paragraph | ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §§0.1–0.3 | yes, at this head | yes | 0.1 completed L-functions, 0.2 Dedekind zeta of abelian fields, 0.3 Hecke characters of abelian extensions of `ℚ`; each lists this roadmap's §§5.1, 5.2 in its needs |
| Layer 5, opening paragraph | ZerosOfLFunctions §9.5 | yes, at this head | yes | equivalence (i) ⇔ (ii) ⇔ (iii) for primitive `χ`; Consequences §0.1 routes through it from (iii) to (i) |
| Layer 5, opening paragraph | AnalyticNumberTheoryPartI §2.42 | yes | yes | extended Riemann hypothesis for Dedekind and Hecke L-functions; used by Consequences §0.2 |
| Layer 5, opening paragraph | QuasiRiemannHypothesis §§5.4, 5.4a | yes | yes | norm-composed characters and base-change factorization; characters of abelian extensions of `ℚ`; used by Consequences §0.3 |

- Cross-roadmap citations resolved at this head: 4 (the table above). ZerosOfLFunctions at `f0da4ff` had the section as §9.1; at this head, after the merge of main, Layer 9 has §§9.1–9.4 from main and the section is §9.5. No other line of this README cites a section of ZerosOfLFunctions Layer 9; the supplier contracts list §§6.5, 7.5, 7.6, 8.6a only, and the changed paragraph is a pointer to a consumer, not a needs line.
- Seeded sample: none of its targets (0.2, 0.3, 0.4, 0.6, 1.1, 2.3, 3.1, 3.2, 3.4, 3.5, 4.1, 4.2, 5.1, 5.2, 5.3) falls in the changed passage; 5.1 and 5.2 were read again as what the changed paragraph draws from, and are unchanged.
- Source locators checked against the text: 0 (the change adds none).
- Library declarations opened: 0 (the change names none).
- Automatic checks: all passed. Dependency check: `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`, no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean` gives 7 `sorry` warnings only (lines 83, 143, 161, 171, 178, 188, 197); the file is unchanged since `f0da4ff`, so signatures and the one-tactic probe stand as before.
- Pull request's text against this head: the description does not mention the ZerosOfLFunctions section number, and nothing it says about this folder (the `C·y²` bound of 0.4, the former §5.6 now ConsequencesOfTheRiemannHypothesisForDirichletLFunctions §0.3, the credit to Kaczorowski and Pintz) is changed by this head. The description as supplied to the review is truncated; its remainder was not read in this round.
- Overlap check: read RiemannHypothesisStatementsAndConsequences, PositivityOfDirichletSeriesWithKernels, RieszSumsOverPrimesAndExceptionalZeros and ZerosOfLFunctions; nothing shared beyond the objects the previous report lists, each with one owner cited here. No open pull request changes this folder or drops an id it cites.

Source independence: changed passages only; 1 passage (the citation in the opening paragraph of Layer 5) compared with 0 sources, since it holds a section number and no prose from a source; largest share FormalProof, 42 of about 66 locators, as in the previous report; no layer is added, removed or reordered since `f0da4ff`, so the arrangement was not compared again.

Research link: The headlines are the Riemann hypothesis and GRH for Dirichlet L-functions, announced as proved and formalised in Lean by Alpöge (2026) (README Summary; Announcement lines 9–13). Layers 1–3 put the Landau (1905) and Ingham (1932) equivalences in windowed form; the README derives the window theorem from Kaczorowski and Pintz (1986).

## Not verifiable

- Kaczorowski and Pintz, *Oscillatory properties of arithmetical functions* I (1986) and II (1987): publisher paywall, as in the previous report; the change does not touch the passages that cite them.
- FormalProof, Landau (1905), Pintz (1980), Ihara–Murty–Shimura (2009), Ihara (2006), Ingham (1932), Davenport (2000), Montgomery–Vaughan (2007), Knapowski–Turán (1962): not read in this round; the change adds no locator into them.
- The part of the pull request's description beyond the truncation of the copy supplied to the review.

## Source issues

- none

## For the human reviewers

- Decision applied: the move of Layer 6 (§§6.1–6.32) and §§5.4–5.6 to ConsequencesOfTheRiemannHypothesisForDirichletLFunctions Layers 0–4 was not raised; the head removes those sections, their supplier contracts and four declarations, and nothing else.
- Scope: the headline is the Riemann hypothesis. It rests on ThetaChainsAndFrobeniusPrimeSums §10.11 and on an unrefereed announcement (Announcement lines 9–13). No refereed source states it.
- Not tested: 2.1–2.3, 3.1, 3.3 and 3.5 credit Kaczorowski and Pintz (1986), Theorem 1 and Corollary 1, and say its proof uses a hypothesis its statement omits. The paper is paywalled and was not read.
- Licence: the README cites 42 file and declaration locators of an external Lean formalisation (FormalProof), and `Suggested.lean` says three declarations match it binder for binder. Its repository states no licence.
- Not tested: of FormalProof, the source with the largest share of locators, only the locators added in earlier incremental rounds were read; wording and arrangement of the untouched text were not compared with it again.
