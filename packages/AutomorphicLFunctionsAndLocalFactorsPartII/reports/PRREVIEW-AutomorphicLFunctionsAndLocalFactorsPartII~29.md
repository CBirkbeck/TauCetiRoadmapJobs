# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `b41d2ab`; the folder is identical to the text already accepted, and none of the four roadmaps the pull request changed since then is cited here. This round read the title and description against the whole change to the folder (145 lines against the merge base): each statement they make about this folder agrees with the head, and the supplier the change adds is named. There is no finding and no small correction; two format notes are carried, not blocking, and nothing is left for a human to decide.

## N01 — The *Needs:* line of §10.8 lists four sections of the base roadmap after a bare opener

In the *Needs:* line of §10.8 (line 1791), a line this pull request edits (its Tate-factor item became "§§AL.1.3.1 and AL.1.3.2"), the item "AutomorphicLFunctionsAndLocalFactors AL.3.1.1 (…), AL.3.1.2 (…), AL.3.2.1 (…) and AL.3.3.2 (…)" carries no sign, and so does "AutomorphicLFunctionsAndLocalFactors AL.3.7.2" in the *Needs:* line of §10.6 (line 1760). Every other narrowed citation of the change is written with `§` or `§§`. All five sections exist and the supplier edge is read today; writing `§§AL.3.1.1, AL.3.1.2, AL.3.2.1 and AL.3.3.2` with the glosses after the list, and `§AL.3.7.2`, would make these two lines uniform with the rest. Carried from the previous review, which placed the §10.8 line in untouched text; the line is the pull request's own.

## N02 — Untouched text: source citations by line of a text extraction

Carried from the previous review. The README cites sources by "CFK line N" and the like on 106 lines, which a reader holding the paper cannot resolve; the theorem, equation or printed page beside each suffices. For a separate change.

## Previous findings

- N01 — not repaired: the *Needs:* lines of §§10.6 and 10.8 and the "line N" citations are as they were; written again as N01 and N02 above.

The previous review had no finding (R) and no small correction (C).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §7.1 first-block identity `e₁(g) u(X) = u(gX) e₁(g)` (the description's bullet on §7.1) | k=2, c=1, g=3, X=5; general block form | left `[[3,15],[0,1]]`; right `[[1,15],[0,1]]·diag(3,1) = [[3,15],[0,1]]`; block (1,2): gX on both sides | agrees | none |
| §7.1 `W_Φ(e₁(g)) = Φ(g) W(e₁(g))` | Fourier inversion with the self-dual measure for `(Y,X) ↦ ψ(tr(YX))` | `∫Φ̂⁻(X)ψ(tr(gX))dX = ∫∫Φ(Y)ψ(tr((g−Y)X))dY dX = Φ(g)`; with a measure scaled by c the value is c²Φ(g) | agrees; self-duality is needed and stated | none |
| §7.1 check `W(diag(g,1)u(x)) = ψ(gx) W(diag(g,1))` | k=2, c=1 | `diag(g,1)u(x) = u(gx)diag(g,1)`; ψ-equivariance gives ψ(gx) | agrees | none |

No statement changed since `b41d2ab`; the rows of the previous reviews for untouched statements stand as in the previous review, of `b41d2ab`.

No section of this roadmap changed since `b41d2ab`. The rows below are the supplier citations the description singles out for this folder, resolved again at this head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.1 | AnalyticNumberTheoryPartII §5.3g | yes | yes | self-dual measure and Fourier inversion on a finite-dimensional `F_v`-space with a nondegenerate pairing; covers `Mat_c(F)` with `tr(YX)`; on main, not changed by this pull request |
| 7.1 | AutomorphicFormsOnReductiveGroups §2.7 | yes | yes | smooth Fréchet representations, Casselman–Wallach globalization and finite-sum factorization by compactly supported smooth functions |
| 2.1 | AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 | yes | yes | the Schwartz–Bruhat space; the heading stands at this head |

- Head against `b41d2ab`: the folder has an empty diff. Outside it, four roadmap READMEs of the pull request changed (LevelOneAutomorphicFormsForClassicalGroups, ModularSymbolsPadicLFunctions, ModularityAndLanglandsExtensions, TwistedAutomorphicDescents); this README cites none of them (0 mentions).
- Pull request text against the folder's change from the merge base `c1c913c` (87 insertions, 58 deletions, one heading added, no layer removed, retitled or added, no Lean declaration changed): the narrowing of the `AL.0`–`AL.4` citations (85 replaced citation fragments read), the replacement of Layer AL.0 by AnalyticNumberTheoryPartII §5.3g (12 places, with the new supplier subsection), and the §7.1 convolution identity with its three proof inputs each agree with the head. The title describes the change.
- Source locators checked against the text: none new; no target of the seeded sample lies in a passage changed since `b41d2ab`.
- Library declarations opened: none (`Suggested.lean` states no declaration).
- Cross-roadmap citations resolved: the 3 rows above.
- Dependency check: `depcheck: 154 roadmaps, 806 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean`: exit 0, no output. The head merges into main without conflict; the only change outside the pull request's roadmap folders is its own fingerprint record.
- Filed text: none found.

Overlap check: read the changed passages of AutomorphicLFunctionsAndLocalFactors at this head; the scopes of AutomorphicSpectralTheory and GanGrossPrasadUnitaryGroups were not read again, since the change adds no object; nothing shared. No id this README cites is dropped by an open pull request; the conflict reported with another open pull request lies in another folder.

Source independence: changed passages only: the folder did not change since `b41d2ab`, so no new passage was there to compare; none shared; largest share CFK, 150 of about 330 mentions of source keys; contents not compared (the diff adds, removes and reorders no layer).

Research link: the roadmap plans the doubling constructions of unitary standard L-functions (Eischen–Harris–Li–Skinner 2020) and the generalized doubling method giving weak functorial transfer of non-generic cuspidal representations to GL_N (Cai–Friedberg–Kaplan 2024); README summary and references.

Scope: mainstream mathematics — the change adds no section, target or source. Headline sources as the README's references give them: EHLS, Forum of Mathematics Pi 8 (2020); CFK22, Geom. Funct. Anal. 32 (2022); GK, J. Eur. Math. Soc. 25 (2023); CFK read as arXiv:1802.02637v5. Venues not re-verified at the publishers in this review of the change.

## Filed text

Filed text: none found.

## Not verifiable

- The fingerprint changes: the worker's fingerprint report could not be made (the check failed or ran out of time), so the kinds in the pull request's record were not checked.

## Source issues

- none

## For the human reviewers

- none
