# Review of RedeiReciprocityAndEightRanks (pull request #7019 at 9d49247)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `635f4b1`, and this round read the pull request's title and description against the folder's change from `main`. Accepted with no finding. Each of the six sentences of the description's row for this roadmap matches the diff (the mathematics of its `D = 505` parenthesis was recomputed), and the row now states the shortened "Prior formalization" paragraph, which repairs the previous small correction. No small correction; one format note carried over, not blocking; nothing is left for a human to decide.

## N01 — The paragraph of 5.2 on the equation `x² − dy² = −1` gives no locator for its two background facts and no computation for the non-solubility at 505

Equations (17) and (20) of [St], p. 6, are the equation and the equivalence of its integral solubility with total reality of the narrow Hilbert class field; citing them at lines 496–498 (and in the References entry) would let a reader check those sentences. In the sentence on `D = 505` (lines 499–501) the non-solubility is the one claim without its computation; "(the fundamental unit is `809 + 36√505`, of norm `1`)" would supply it.

## Previous findings

- C01 — repaired: the description's row now ends "The Prior formalization paragraph no longer reports what a search for Lean "Rédei" declarations returned."
- N01 — not repaired: lines 496–501 are unchanged ("It has an integer solution exactly when `ℚ(√D)` has a unit of norm `−1` …"; "`x² − 505y² = −1` has no integer solution"). Written again as N01.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.2 remark at `D = 505` (the description's parenthesis, and N01) | `5·101` | `√505 = [22; 2, 8, 2, 44]`, period 4 (even); `5²⁵ ≡ 1 mod 101`, `101 ≡ 1 mod 5`: both quartic symbols 0; `809² − 505·36² = +1` | README and description agree and are true | N01 |
| 4.4 row of `m = 1` (the description's "its row is zero") | `𝔪 = (1)` | `[𝔪] = 0` so `j(φ₈[𝔪]) = 0`; `redeiValue F_e 1` is an empty sum plus an archimedean defect 0 | both sides 0, as the description says | none |
| Description: "Four page locators of the References are corrected" | the References entry at the merge base and at the head | changed: Cor. 7.4 p. 18→17; Thm 7.9 p. 18→19; (44)–(48) pp. 18–21→18–20; Thm 1.1 p. 23→2. Unchanged: Lem. 7.7, Def. 7.8, Prop. 7.10, Lem. 8.1, Thm 10.1 | four, as stated | none |
| Description: "§5.2 drops §3.5" | the needs line, the route and the Dependencies of Layer 5 | needs `§3.1, §3.3, §3.4, §4.3, §5.1`; route "linearity in `c` (§3.1)"; Dependencies "§§3.1, 3.3, 3.4, 4.3, 5.1" | three places agree | none |

The rows of the previous review for untouched statements stand as in that review, of `635f4b1`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | ArithmeticStatisticsPartIV §3.10 | yes, on main | yes: `rk_{p^k}(A) = log_p #((A^{p^{k−1}})[p])` for finite abelian `A`, `k ≥ 1` | unchanged by this pull request; reread on main this round |

- The pull request's text: the title's count (fifteen roadmap folders changed: this one and fourteen others) matches the diff against `main`; the row for this roadmap has six sentences, each matched to a hunk of the 30-line diff (19 insertions, 11 deletions, README only); "Nothing here changes what a target states" holds for this folder (no statement, heading or Lean declaration changed).
- Cross-roadmap citations: 1 of 1 resolved on main.
- Library declarations: none in changed text; `Suggested.lean` is not changed by the pull request.
- Automatic checks: all passed. Dependency check: `depcheck: 43 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean`: 13 `sorry` warnings, no other message.
- Record: 5 layers at the merge base, all kept with their titles; no heading or declaration removed.
- Changes outside the folder: none besides the fourteen other roadmap folders this pull request revises.

Overlap check: read MultiquadraticPartII, NumberFieldArithmetic, GlobalQuadraticForms, ClassFieldTheory; nothing shared.

Source independence: changed passages only. The folder has no passage changed since `635f4b1`, so none was compared this round; the previous review compared 5 passages with 1 source ([St]), none shared beyond standard terms. Largest share: St, all locators. Arrangement not compared: no layer added, removed or reordered.

Research link: The symbol and its reciprocity law are those of Stevenhagen (2022), building on Rédei's symbol; the source says they underlie Smith's work on 2-power class groups and connect, through its Section 10, to Fouvry–Klüners (2010) on the negative Pell equation. Rests on the README and on St §1, §3 and §10.

Scope: mainstream mathematics — every headline is carried by Stevenhagen, Math. Proc. Cambridge Philos. Soc. (the journal reference is on the arXiv abstract page, 2021; the README gives vol. 172, 2022). The subject is the algebraic number theory of quadratic fields. The venue was verified on the arXiv abstract page.

## Not verifiable

- The journal version of [St]: not read. Every locator was checked by the previous review in arXiv v3, which the README cites; whether the journal's pages agree is unchecked.

## Source issues

- none

## For the human reviewers

- none
