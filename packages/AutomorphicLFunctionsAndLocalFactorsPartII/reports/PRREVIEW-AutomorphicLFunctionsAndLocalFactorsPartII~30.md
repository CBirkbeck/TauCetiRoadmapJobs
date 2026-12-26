# Review of AutomorphicLFunctionsAndLocalFactorsPartII (pull request #7284 at 26b4db1)
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `26b4db1`; the folder is the text already accepted, and this round read the pull request's title and description against it. They agree with the head except in one place: the description says §AL.0.3.1 is kept only for positive characteristic, while §2.1 of this roadmap, in characteristic zero, still cites it and the Layer 2 dependency summary cites AnalyticNumberTheoryPartII §5.3g instead. There is no finding; one small correction and two format notes, none blocking, and nothing is left for a human to decide.

## C01 — §2.1 cites §AL.0.3.1 for Fourier analysis in characteristic zero, against the Layer 2 dependency summary and the description

A reader of the description expects every characteristic-zero use of local Fourier analysis to cite AnalyticNumberTheoryPartII §5.3g; in this folder one does not, and the layer's own summary disagrees with its section. The description says "retain §AL.0.3.1 where the argument uses local Fourier analysis in positive characteristic". The Conventions (line 25) put every local field of this roadmap in characteristic zero, yet the *Needs:* line of §2.1 (line 342) still reads "AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 (vector-space Fourier analysis)", while the Dependencies paragraph of Layer 2 (line 408), which this pull request rewrote, lists "AnalyticNumberTheoryPartII §5.3g (vector-space Fourier analysis)" and no §AL.0.3.1; no other section of Layer 2 cites either. §AL.0.3.1 itself says that at completions of number fields its spaces are those of §5.3g and proves lattice duality and Fourier inversion only in positive characteristic, so for §2.1 the inversion statement is §5.3g's.

The smallest change is in the *Needs:* line of §2.1: write `AnalyticNumberTheoryPartII §5.3g (vector-space Fourier analysis)` there, as §§1.2, 5.4 and 7.1 do. The description is then right as it stands. If the Schwartz–Bruhat carrier of §AL.0.3.1 is meant to stay, add it to the Layer 2 Dependencies paragraph beside §5.3g and say in the description that §AL.0.3.1 is also kept as the carrier in one characteristic-zero section.

## N01 — The *Needs:* lines of §§10.6 and 10.8 list sections of the base roadmap after a bare opener

Carried from the previous review. In the *Needs:* line of §10.8 (line 1791) the item "AutomorphicLFunctionsAndLocalFactors AL.3.1.1 (…), AL.3.1.2 (…), AL.3.2.1 (…) and AL.3.3.2 (…)" carries no sign, and neither does "AutomorphicLFunctionsAndLocalFactors AL.3.7.2" in the *Needs:* line of §10.6 (line 1760). All five sections exist and the supplier edge is read today; `§§AL.3.1.1, AL.3.1.2, AL.3.2.1 and AL.3.3.2` with the glosses after the list, and `§AL.3.7.2`, would make these lines uniform with the other narrowed citations.

## N02 — Untouched text: source citations by line of a text extraction

Carried from the previous review. The README cites sources by "CFK line N" and the like on 106 lines, which a reader holding the paper cannot resolve; the theorem, equation or printed page beside each suffices. For a separate change.

## Previous findings

- N01 — not repaired: "AutomorphicLFunctionsAndLocalFactors AL.3.7.2" (line 1760) and the unsigned list of line 1791 stand; written again as N01.
- N02 — not repaired: 106 lines still carry "line N" source citations; written again as N02.

The previous review had no finding (R) and no small correction (C).

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| §7.1 first-block identity `e₁(g) u(X) = u(gX) e₁(g)` (the description's bullet on §7.1) | k=2, c=1, g=3, X=5 | left `diag(3,1)·[[1,5],[0,1]] = [[3,15],[0,1]]`; right `[[1,15],[0,1]]·diag(3,1) = [[3,15],[0,1]]` | agrees | none |
| §7.1 `W_Φ(e₁(g)) = Φ(g) W(e₁(g))` | Fourier inversion, self-dual measure for `ψ(tr(YX))` | `∫Φ̂⁻(X)ψ(tr(gX))dX = Φ(g)`; a measure scaled by c gives `c²Φ(g)`, so self-duality is needed and is stated | agrees | none |
| §2.1 *Needs:* against Layer 2 Dependencies (C01) | which supplier section gives Fourier inversion on a characteristic-zero local field | §AL.0.3.1: inversion proved for positive characteristic only, defers to §5.3g otherwise; §5.3g: inversion with self-dual measure at every place of a number field | the two lines name different sections for one input | C01 |

The diff since `26b4db1` changes no statement; the rows of the earlier reviews for untouched statements stand as in the previous review, of `26b4db1`.

No section changed since `26b4db1`. The rows below are the supplier citations the description singles out for this folder and the one C01 touches, resolved at this head.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 7.1 | AnalyticNumberTheoryPartII §5.3g | yes | yes | local characters, self-dual measures and Fourier inversion on a finite-dimensional `F_v`-space with a nondegenerate pairing; covers `Mat_c(F)` with `tr(YX)` |
| 7.1 | AutomorphicFormsOnReductiveGroups §2.7 | yes | yes | Casselman–Wallach globalization and Dixmier–Malliavin, as the *Needs:* gloss says |
| 2.1 | AutomorphicLFunctionsAndLocalFactors §AL.0.3.1 | yes | in part | defines `S(V)` and identifies it with §5.3g's spaces at number-field completions; inversion in characteristic zero is §5.3g's (C01) |

- Head against `26b4db1`: identical (empty diff in the folder, no file changed outside it).
- Pull request text against the folder's change from the merge base `c1c913c` (87 insertions, 58 deletions, one heading added, no layer removed, retitled or added, no Lean declaration changed): the narrowing of whole-layer citations to sections, the new supplier AnalyticNumberTheoryPartII §5.3g (13 lines cite it, with its own subsection in the supplier contracts) and the §7.1 convolution identity with its three proof inputs agree with the head; "Some supplier summaries still cite whole layers" is true here (the contract paragraph for the base roadmap names AL.3 whole). One sentence does not fit this folder: C01. The title describes the change.
- Source locators checked against the text: none new; no target of the seeded sample lies in a passage changed since `26b4db1`.
- Library declarations opened: none (`Suggested.lean` states no declaration).
- Cross-roadmap citations resolved: the 3 rows above; AnalyticNumberTheoryPartII is on main and is not changed by this pull request.
- Dependency check: `depcheck: 162 roadmaps, 862 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against c1c913c51960 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/AutomorphicLFunctionsAndLocalFactorsPartII/Suggested.lean`: exit 0, no output. Outside the roadmap folders the pull request changes only its own fingerprint record.
- Filed text: none found.

Overlap check: read the cited passages of AutomorphicLFunctionsAndLocalFactors at this head; the scopes of AutomorphicSpectralTheory and GanGrossPrasadUnitaryGroups were not read again, since the change adds no object; nothing shared. No id this README cites is dropped by an open pull request; the one conflict reported with another open pull request lies in another folder.

Source independence: changed passages only: the folder did not change since `26b4db1`, so no new passage was there to compare; none shared; largest share CFK, 150 of about 330 mentions of source keys; contents not compared (the diff adds, removes and reorders no layer).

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
