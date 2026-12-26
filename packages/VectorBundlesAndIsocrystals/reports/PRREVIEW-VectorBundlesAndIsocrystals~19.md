# Review of VectorBundlesAndIsocrystals (pull request #9029 at 615af3c)
**Verdict:** accepted

**Summary.** An incremental re-review of the 2 lines changed since `4032e91`, with the pull request's title and description read against this head. The one small correction of the previous review is repaired: the third Check of *Relative annuli and their section rings* now assumes `|ϖy| = |ϖ||y|` for every `y ∈ R`, which gives `|ϖ^(−n)| = |ϖ|^(−n)` and excludes the instance on which the Check failed. The title, the description and the fingerprint record agree with the head. Accepted, with no small correction and no format note; nothing is left for a human to decide beyond the final approval.

## Previous findings

The previous review had no finding. Its one small correction:

- C01 — repaired: "When `|ϖy| = |ϖ||y|` for every `y ∈ R` and `|ϖ|^s = |π|` for the larger endpoint `s` of `I`, the expansion `Σ_{n≥0} π^n[ϖ^(−n)]` has both endpoint norms equal to `1`" (README line 73). The repair introduces no new problem.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Line 73: the added hypothesis gives `\|ϖ^(−n)\| = \|ϖ\|^(−n)` | `y = 1`; `y = ϖ^(−n)` | `\|ϖ\| = \|ϖ\|\|1\|` so `\|1\| = 1`; `\|ϖ^(−(n−1))\| = \|ϖ\|\|ϖ^(−n)\|`, induction from `\|1\| = 1` | true | none |
| Line 73: both endpoint norms of `Σ π^n[ϖ^(−n)]` are 1, each term at s is 1 | `\|π\| = \|ϖ\| = 1/2`, `s = 1`, `r = 1/2`; `r = s` | at s: `(\|π\|/\|ϖ\|^s)^n = 1`; at r: `(\|ϖ\|^(s−r))^n = 2^(−n/2)`, sup 1 at `n = 0`; `r = s`: 1 | true under the stated hypotheses | none |
| Line 73: the hypothesis excludes the earlier failing instance | `R = K×K`, `ϖ = (t,t²)`, larger field norm, `y = (0,1)` | `\|ϖy\| = \|t\|²`, `\|ϖ\|\|y\| = \|t\|`; unequal since `\|t\| < 1` | instance no longer admitted | none |
| Line 73: distance at least 1 from bounded expansions | `x = w + y`, `\|w\|_s = ε`, y bounded by C | terms of `w + y` at s at most `max(ε, \|π\|^n C^s)`, lim sup at most ε; terms of x are 1, so `ε ≥ 1` | true | none |
| Line 73 against line 65 (the ring completed, which the Check cites) | the same x | finite endpoint norms; terms at s do not tend to 0, so x is outside the completion of the bounded ring | Check and definition agree | none |
| Fingerprint record: Layer 0 `strengthened` | merge-base line 65 against the head | the completed ring changes from the finite-norm expansions to the bounded ring; the record's note names the hypothesis of the Check as the head has it | right kind | none |

The rows of the previous review for untouched statements stand as in that review, of `4032e91`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Relative annuli and their section rings | PadicHodgeTheory §7.5 | yes (main) | yes: the p-typical relative carriers | citation unchanged since `4032e91` |
| Relative annuli and their section rings | AdicSpacesPartIII §§R3.1–R3.5 | yes (main) | yes | citation unchanged |
| Relative annuli and their section rings | AdicSpacesPartII §§R0.3–R0.5 | yes (main) | yes | citation unchanged |
| Relative annuli and their section rings | PerfectoidSpaces Layers P1–P3 | yes (main) | yes | citation unchanged |
| Relative annuli and their section rings | SchemeAndStackFoundations §§2.2 and 2.5 | yes (main) | yes | citation unchanged |

- Changed passages since `4032e91`: `README.md` line 73, one hypothesis added to one Check. `Suggested.lean` unchanged. No heading, layer, target, source or declaration added or removed. Outside the folder only the pull request's own fingerprint record changed.
- Source locators checked: none new; the change adds no locator. The seeded sample names API paragraphs only, and none lies in the changed line.
- Automatic checks: all passed at this head. Dependency check, run again: `depcheck: 149 roadmaps, 763 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check, run again: `sections: 0 finding(s) against 333c0edb2835 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `TauCetiRoadmap/VectorBundlesAndIsocrystals/Suggested.lean`: one warning, `declaration uses sorry` at line 81; the file is unchanged by the pull request.
- Pull request text, read against this head: the title and each sentence of the description hold (a correction to a roadmap on main; one Layer 0 target changed and one Check added, the Check with both hypotheses as line 73 has them; `Suggested.lean` untouched; no section, headline or supplier added or removed; the record `strengthened`).
- Other open pull requests that change this roadmap: two, both merging cleanly with this head.
- Filed text: none found.

Overlap check: read VectorBundlesAndIsocrystalsPartII, RelativeFarguesFontaine, RelativeFarguesFontainePartII, CstConjectureForDaggerVarieties and PadicHodgeTheory, as in the previous review. One object is shared, the relative annulus ring: its owner for general E is this roadmap's Layer 0; RelativeFarguesFontaine §1.2 and RelativeFarguesFontainePartII §§0.1–0.2 consume it, and PadicHodgeTheory §7.5 owns the p-typical carriers this section consumes. The change adds no object.

Source independence: changed passages only. 1 passage (the hypothesis added to the Check) compared with 1 source, KL Definition 5.1.1; nothing shared, the clause is a formula of the roadmap's own. Largest share of the locators: FS, as on main; the change adds no locator. No layer added, removed or reordered, so the arrangement was not compared.

Research link: Layers 2–6 are the vector-bundle, Banach–Colmez and family foundations of Fargues–Scholze's geometrization of local Langlands (2021, Ch. II) and Fargues–Fontaine's classification (Astérisque 406, 2018); the corrected Layer 0 ring is Kedlaya–Liu's interval ring (Relative p-adic Hodge theory: Foundations, Def. 5.1.1). Rests on the README's summary and references and on KL §5.1.

Scope: mainstream mathematics — Fargues–Fontaine, Astérisque 406 (SMF, 2018; publisher's page); Caraiani–Scholze, Annals of Math. 186 (2017; journal page); Colmez–Nizioł, Duke Math. J. 174 (2025; arXiv journal reference); Fargues–Scholze, accepted preprint. No cited author is the pull request's author; the change adds no target.

## Filed text

Filed text: none found.

## Not verifiable

- The description's account of where the error report came from (a commit of the library and an entry of the jobs board) was not opened; no statement of the roadmap rests on it.

## Source issues

- none

## For the human reviewers

- none
