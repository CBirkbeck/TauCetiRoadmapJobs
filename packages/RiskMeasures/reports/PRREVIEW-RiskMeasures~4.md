# Review of RiskMeasures (pull request #7134 at 82b40e5)
**Verdict:** accepted

**Summary.** An incremental re-review of the 42 lines the folder changed since `78f175a`. Accepted: all 42 lines lie in the two generated files `PROGRESS.md` and `STATUS.md`, which a merge of `main` brought in and which are identical to `main`'s; `README.md` and `Suggested.lean` are unchanged since the previous review, the pull request's own change to the folder is still the one rewritten boundary bullet of `## Scope and ownership` (11 lines), and the description's line for this roadmap still says what the head shows. No finding and no small correction; one format note on untouched text, carried from the previous review and not blocking. One licence question, in text this change does not touch, stays with the human reviewers.

## N01 — Untouched text: `TauCetiRoadmap/RiskMeasures/README.md`, 5.1, the three statements carry no source locator

The three bullets of 5.1 give a route and a *Needs* line but no parenthesised locator, unlike the statements of Layers 1 to 4, so a reader cannot tell which of them the cited survey states and which are derived here. An earlier review of this roadmap read the first two in Föllmer–Schied on p. 3 around (2.1) and the third as the maximal form of (5.5), p. 6; those locators, with "derived here" for the identification of the zero-penalty set, would match the other layers. This pull request did not write the passage; it is a remark for a separate change.

## Previous findings

The previous report (of `78f175a`) had no finding and no small correction.

- N01 (format note, 5.1 without locators) — not repaired: the three bullets of 5.1 still end with "*Needs:* §1.1, §2.1, §2.2, §3.1, §4.2, §4.3." and no locator; untouched text, written again as N01 above.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.1 Rockafellar–Uryasev formula (cited by the changed status text; untouched statement) | `μ = ½δ₋₁ + ½δ₁`, `t = ½`; `g(z) = z + 2·E[(−x−z)⁺]` at `z = −2, −1, 0, 1, 2` | `VaR_s = 1` for `s < ½`, so `AVaR_½ = 1`; `g = 2, 1, 1, 1, 2`; `VaR_½ = −q⁺(½) = −1`, `−q⁻(½) = 1` | minimum `1 = AVaR_½`, minimizers `[−1, 1] = [VaR_½, −q⁻(½)]`: agrees with README and Lean | none |

The rows of the previous review, of `78f175a`, stand for the untouched statements (the changed boundary bullet on the entropic risk measure and 2.3 `entropicRisk`).

- Change since `78f175a`: `README.md` and `Suggested.lean` have an empty diff; the 42 lines are in `PROGRESS.md` (7) and `STATUS.md` (35), both equal to `main`'s copies, so the diff adds no section, no target, no source and changes no statement. The library pins are unchanged.
- Against `main`: the folder differs by the 11 lines of the one boundary bullet in `README.md`; 5 layers at the merge base and at the head, no heading or Lean declaration removed, added or restated; the name of the roadmap the bullet used to cite occurs nowhere in the folder.
- Library at the pin: the pinned Tau Ceti has no `Probability/Finance/RiskMeasure` directory, so none of the 12 statements of `Suggested.lean` is proved at the pin and none is a restatement to remove.
- Cross-roadmap citations: no changed section cites another roadmap (no table of supplier citations is due). Dependency check: `depcheck: 137 roadmaps, 667 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with 12 `sorry` warnings and nothing else. Automatic checks: all passed.
- Pull request text: the title ("eleven roadmaps") matches the eleven README files the pull request changes; the row for RiskMeasures ("states the certainty-equivalent equation directly") matches the bullet at the head; "No Lean file changes" holds; the only other changed file is the pull request's fingerprint-change record. Nothing changes outside the eleven folders and that record.
- `metadata.toml`: topic `math.PR`, no `core` key, as a roadmap on finance has it.
- Fingerprints: no unit of this folder changes fingerprint. Source locators: none lies in a changed passage and no target of the seeded sample falls in one; 0 re-read this round.
- Filed text: none found.

Overlap check: read InventoryTheory, RefinedMinimaxLowerBounds, LargeDeviations, PACBayesBounds, OnlineConvexOptimization, PortfolioTheory; nothing shared (as in the previous review; no open pull request changes this roadmap, drops an id it cites, or adds an id it adds).

Source independence: changed passages only: 0 passages of the roadmap's text changed since `78f175a` (the changed files are generated status and progress reports), so no source text was compared this round; largest share Föllmer–Schied, 15 of 37 locators by the earlier count; arrangement not compared (no layer added, removed or reordered).

Research link: the headline targets are the representation theorem of Artzner, Delbaen, Eber and Heath (1999), its convex extension surveyed by Föllmer and Schied, and the expected-shortfall results of Acerbi and Tasche (2002) and Rockafellar and Uryasev (2002); rests on the README's summary and References.

Scope: mainstream mathematics — the change adds no target. Headlines: Artzner–Delbaen–Eber–Heath, Mathematical Finance 9, 1999; Acerbi–Tasche and Rockafellar–Uryasev, Journal of Banking & Finance 26, 2002; Föllmer–Schied, Encyclopedia of Quantitative Finance, Wiley 2010; venues verified at Crossref by DOI. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The source locators of Layers 1 to 5: not re-read this round (untouched text; the texts were not at hand), so N01 gives its locators as an earlier review read them.
- The prior formalization named under References (formal-mathfin): its files were not opened.
- The statements of `STATUS.md` and `PROGRESS.md` about what the library now proves: generated text from `main`, about a library newer than the pin; not checked against that library.

## Source issues

- none

## For the human reviewers

- **Licence.** The References (untouched by this change) name a prior Lean formalization, formal-mathfin (Apache 2.0), with the same theorems in the loss convention; its files were not compared with `TauCetiRoadmap/RiskMeasures/Suggested.lean`.
