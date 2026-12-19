# Review of RedeiReciprocityAndEightRanks (pull request #7019 at 3506a9d)

**Verdict:** accepted

**Summary.** An incremental re-review: the folder has not changed since `9d49247`, and this round read the pull request's title and description, as they stand now, against the folder's change from `main`. Accepted with no finding. The title's count of fifteen roadmaps and each of the six sentences of the description's row for this roadmap match the diff; the arithmetic of the `D = 505` parenthesis and of the `m = 1` row was recomputed. No small correction; one format note carried over, not blocking; nothing is left for a human to decide.

## N01 — The paragraph of 5.2 on the equation `x² − dy² = −1` gives no locator for its two background facts and no computation for the non-solubility at 505

Equations (17) and (20) of [St], p. 6, are the equation and the equivalence of its integral solubility with total reality of the narrow Hilbert class field; citing them at lines 496–498 (and in the References entry) would let a reader check those sentences. In the sentence on `D = 505` (lines 499–501) the non-solubility is the one claim without its computation; "(the fundamental unit is `809 + 36√505`, of norm `1`)" would supply it.

## Previous findings

- N01 — not repaired: lines 496–501 are unchanged ("It has an integer solution exactly when `ℚ(√D)` has a unit of norm `−1` …"; "`x² − 505y² = −1` has no integer solution"). Written again as N01. (The previous report had no finding and no small correction.)

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.2 remark at `D = 505` (the description's parenthesis, and N01) | `5·101` | `5²⁵ ≡ 1 mod 101` (5⁴≡19, 5⁸≡58, 5¹⁶≡31, 5²⁴≡81); `101 ≡ 1 mod 5`; `809² = 654481 = 505·36² + 1` | both quartic symbols 0, norm of the unit `+1`: README and description true | N01 |
| 4.4 row of `m = 1` (the description's "its row is zero") | `𝔪 = (1)` | `[𝔪] = 0`, so `j(φ₈[𝔪]) = 0`; `redeiValue F_e 1`: empty Artin sum, archimedean defect 0 | both sides 0, as the description says | none |
| Description: "Four page locators of the References are corrected" | the References entry at the merge base and at the head | Cor. 7.4 p. 18→17; Thm 7.9 p. 18→19; (44)–(48) pp. 18–21→18–20; Thm 1.1 p. 23→2 | four, as stated | none |
| Description: "§5.2 drops §3.5" | needs line, route, Dependencies of Layer 5 | needs `§3.1, §3.3, §3.4, §4.3, §5.1`; route "linearity in `c` (§3.1)"; Dependencies "§§3.1, 3.3, 3.4, 4.3, 5.1" | three places agree | none |

The rows of the previous review for untouched statements stand as in that review, of `9d49247`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.4 | ArithmeticStatisticsPartIV §3.10 | yes, on main | yes: the prime-power rank of a finite abelian group | citation unchanged by this pull request; heading reread on main this round |

- The pull request's text: the title's "fifteen roadmaps" equals the fifteen roadmap folders the diff against `main` changes (the table has fifteen rows); the row for this roadmap has six sentences, each matched to a hunk of the 30-line diff (19 insertions, 11 deletions, README only): the `m = 1` case of §4.4, the paragraph of §5.2 with `D = 505`, §3.5 dropped from §5.2, the parameter `c → t` in §3.2, four page locators, the shortened Prior formalization paragraph. "Nothing here changes what a target states mathematically" holds for this folder: no statement, heading or Lean declaration changed.
- Cross-roadmap citations: 1 of 1 resolved on main.
- Library declarations: none in changed text; `Suggested.lean` is not changed by the pull request.
- Automatic checks: all passed. Dependency check: `depcheck: 51 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)` (no CYCLE, UNRESOLVED or HELD).
- Elaboration of `Suggested.lean`: 13 `sorry` warnings, no other message.
- Record: 5 layers at the merge base, all kept with their titles; no heading or declaration removed.
- Changes outside the folder: none besides the fourteen other roadmap folders this pull request revises. No other open pull request changes this roadmap; no cited id is dropped by one.

Overlap check: read MultiquadraticPartII, GlobalQuadraticForms, ArithmeticStatisticsPartV, ClassFieldTheory; nothing shared.

Source independence: changed passages only. The folder has no passage changed since `9d49247`, so none was compared this round; an earlier review compared 5 passages with 1 source ([St]), none shared beyond standard terms. Largest share: St, all locators. Arrangement not compared: no layer added, removed or reordered.

Research link: The symbol and its reciprocity law are those of Stevenhagen (2022), building on Rédei's symbol; the source says they underlie Smith's work on 2-power class groups and connect, through its Section 10, to Fouvry–Klüners (2010) on the negative Pell equation. Rests on the README and on St §1, §3 and §10.

Scope: mainstream mathematics — every headline is carried by Stevenhagen, Math. Proc. Cambridge Philos. Soc. (the journal reference is on the arXiv abstract page, 2021; the README gives vol. 172, 2022). The subject is the algebraic number theory of quadratic fields. The venue was verified on the arXiv abstract page.

## Not verifiable

- The journal version of [St]: not read. Every locator was checked by an earlier review in arXiv v3, which the README cites; whether the journal's pages agree is unchecked.

## Source issues

- none

## For the human reviewers

- none
