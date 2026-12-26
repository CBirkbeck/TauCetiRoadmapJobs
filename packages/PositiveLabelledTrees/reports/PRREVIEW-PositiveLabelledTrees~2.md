# Review of PositiveLabelledTrees (pull request #7913 at cb496f0)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no new one arises. With main merged, `Suggested.lean` elaborates with `sorry` as its only warning and every BrownianSnake citation resolves; the three small corrections are also repaired, and the locators the repair added (C, Corollary 5.2, Lemma 6.2, pp. 22–23; G, the appendix) support the sentences that cite them. No small corrections and two format notes, carried over, none blocking. Nothing is left for a human to decide beyond the final approval.

## N01 — The README writes its mathematics in TeX

Inline `$…$` and display `$$…$$` are used throughout, including in the sentences this revision adds (§§1.3, 2.1, 3.2), where the house style is Unicode with code spans and indented code blocks for displays.

## N02 — The Lean file imports another roadmap's module

The header is the single line `import TauCetiRoadmap.BrownianSnake.Suggested`, where the rule is Mathlib and `TauCeti.*` modules only. Every carrier used (`LabelledTree`, `scaledContours`, `reroot`, `History`, `PointedQuad`, `IsCVSEquiv`) lives in the roadmap files reached through it, and BrownianSnake on main imports PlanarMaps and ContinuumRandomTrees the same way, so there is no short alternative.

## Previous findings

- R01 — repaired: main is merged; `Suggested.lean` elaborates with 25 `sorry` warnings and nothing else, and the section check reports no unresolved citation. The description's sentence about the base is gone.
- C01 — repaired: the Summary now opens "Le Gall's description of geodesics to the root of the Brownian map uses the joint scaling limit … and a conditional bound on the drop in contour height."
- C02 — repaired: §1.2 "We derive both bounds here", §1.3 "We derive this comparison here", §2.1 "Derive this fixed-address law here", each with the place in C it replaces or corresponds to.
- C03 — repaired: §3.2 cites "[G, pp. 54–56]" for the bound and p. 59 for its use; the reference list gives the appendix as pp. 54–60.
- N01 — not repaired: written again above as N01.
- N02 — not repaired: written again above as N02.

## Verified sound

| statement | instances tried | values computed | result |
|---|---|---|---|
| §1.3 `positive_comparison`, by the Cauchy–Schwarz route now written out | n = 1, A = {labels (1,1)} and A = {labels (1,2)} | Q² = 1/4 both; E_Q M = 3/2, E_P M = 4/3; middle term (9/8)·D = 3/8 and 3/4; 9D = 3 and 6 | holds; equality in Cauchy–Schwarz at (1,1) |
| §1.3 identity `D_n(y) = E_P M · Q_n(y)/M(y)`, used by the new sentence | n = 1, both trees | D₁ = 1/3, 2/3 by direct rotation; formula (4/3)/2·(1/2) = 1/3, (4/3)/1·(1/2) = 2/3 | holds |
| §1.2 `mean_minima_le`, "both bounds derived here" | n = 1 | 1 + 2 = 3 ≤ B₂ = 9; E_Q M = 3/2 ≤ 9/2 = 6·3/4 | holds |
| §2.1 `firstHit_law` against C, Corollary 5.2 | chain 1,2,2 at b = 2 | fringe 1 edge, 2 vertices; child ∈ {1,2,3}, 1/3 each = Q_{1,2}; C conditions on vertex counts, laws indexed by edges | agrees, with the m ↔ m+1 conversion the text states |
| §2.1 `giant_firstHit` against C, pp. 22–23 | grid points in [2ns, 2n(1−s)] | one excursion interval contains them all; ≥ 2n(1−2s) − 2 steps, so ≥ (1−δ)n edges for 2s < δ, n large; C has 2(1−3δ)n | same argument |
| §3.2 `positive_lower_bound` against G's label lemma | p = 2, x = i/m^(1/4), ε = β; m = 1, i = 1 | G: Π(min ≤ −x m^(1/4)) ≤ 1 − exp(−C(ε)x⁻⁴), so P(min > −i) ≥ exp(−C m/i⁴); x ≥ ε iff i ≥ βm^(1/4); 2/3 ≥ exp(−K) for K ≥ 0.41 | agrees; m = 0 gives 1 = 1 |
| §2.3 "The comparison in §§1.2–1.3 replaces…" | constants | E_Q M/E_P M = 3(2n+1)(n+2)/(2n(n+3)): 27/8, 3, → 3; C Lemma 6.2 has constant c plus a remainder O(n^(5/2)e^(−n^α₀)) | consistent |

The rows for the untouched statements stand as in the previous review, of `a152efd`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.2 | PlanarMaps §§1.3, 1.4, 3.1, 3.2, 3.5 | yes, main | yes | §3.5 is the root-edge deletion recurrence; §3.2 Tutte's formula |
| 1.3 | BrownianSnake §§3.2, 4.1, 4.2, 5.2 | yes, main | yes | rerooting, cyclic rerooting, joint limit |
| 1.3 | BrownianSnakeExcursions §6.1 | yes, open head | yes | unique minimizing time |
| 1.3 | ContinuumRandomTrees §4.1 | yes, main | yes | first minimizer |
| 1.3 | SkorokhodSpace §2.2 | yes, main | yes | almost sure realization |
| 2.1 | BienaymeGaltonWatsonTrees §§1.1, 2.3 | yes, main | yes | plane trees, contour |
| 2.1 | PlanarMaps §2.1 | yes, main | yes | labelled trees |
| 2.1 | BrownianSnake §4.1 | yes, main | yes | interpolated pair |
| 2.3 | BrownianSnakeExcursions §6.3 | yes, open head | yes | conditioning to stay positive |
| 2.3 | ContinuumRandomTrees §4.1 | yes, main | yes | |
| 3.2 | BrownianSnake §§4.3, 5.2 | yes, main | yes | §4.3 with p = 2 bounds the eighth moment of label increments |
| 3.2 | BrownianSnakeExcursions §6.1 | yes, open head | yes | law of the minimum |

- Source locators checked against the text: C Corollary 5.2 (p. 16), Lemma 6.2 (p. 17), the argument on pp. 22–23, with Theorem 2.2 (p. 8), Lemma 7.1 (p. 21) and p. 27 seen again; G, the label lemma of the appendix, its proof and its use. C in arXiv math/0503263v1, G in arXiv 0804.3012v2 (see Not verifiable).
- Supplier sections opened: PlanarMaps §3.5; BrownianSnake §4.3; headings of every section in the table above; BrownianSnakeExcursions §§6.1 and 6.3 at its open head.
- Elaboration: `sorry` the only warning (25 admitted theorems); the diff touches no Lean line, so the one-tactic probe and the signature comparison stand as in the previous review.
- Dependency check: `depcheck: 143 roadmaps, 709 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s)`, with BrownianSnakeExcursions read at the head of the open pull request that adds it.
- Changes outside the folder against main: none. `metadata.toml`: `topic = "math.PR"`, `core = true`.
- Pull request text against this head: the build claim, the count of 25 admitted statements, the 17 BrownianSnake references and the four BrownianSnakeExcursions references (§§1.3, 2.2, 2.3, 3.2) all hold; nothing to correct.
- Overlap check: read BrownianMap (open), BrownianSnakeExcursions (open), BrownianSnake (main); nothing shared: the continuous conditioning is owned by BrownianSnakeExcursions §6.3 and rerooting by BrownianSnake, each cited, and BrownianMap cites this roadmap's §§1.1, 2.3–2.4, 3.1, 3.3, all present with their ids.
- Filed text: none found.

Source independence: changed passages only: 5 passages compared with 2 sources, none shared; largest share now C, 5 of 9 in-text locators; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: The limit is Le Gall's conditional invariance principle (2006) for well-labelled trees, and §3.3 is Lemma 5.5 of Le Gall (2010), used there for geodesics in the Brownian map; rests on sources C and G as read, and on the README's consumers section.

Scope: mainstream mathematics — headline targets are Theorem 2.2 of Le Gall, Stochastic Process. Appl. 116 (2006) 539–567, and Lemma 5.5 of Le Gall, Acta Math. 205 (2010) 287–360; venues verified on the publishers' records; the sources' author is not the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- The author's versions the README links could not be opened in this round (the host timed out twice). The new locators were read in the arXiv versions instead. For C the pages agree. For G the arXiv version runs one page and one equation number earlier (the appendix opens on p. 53, the moment bound is (44), the lemma is applied on p. 58, Lemma 5.5 is on p. 31), which matches the README's author's-version locators under a uniform shift; the previous review read the author's version and found the lemma on p. 54 with the bound numbered (45).
- The description's "exact finite checks through six edges" were not reproduced; the instances above go to one edge.

## Source issues

- **Misprint** in C at Corollary 5.2, p. 16 (arXiv math/0503263v1): the source says the exit subtrees with `n_i` vertices have the conditioned laws of index `n_i`, the index counting edges by its p. 8 definition; it should be index `n_i − 1`, as its own p. 22–23 use takes it; affects nothing.

## For the human reviewers

- none
