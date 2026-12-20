# Review of TopologicalQuantumFieldTheories (pull request #7151 at 60d4dce)
**Verdict:** accepted

**Summary.** Accepted: the 15 changed lines (the consumer entry for PositivityOfUniversalPairings, which now names §1.4, and the scope bullet bounding universal pairings by dimension four) agree with PositivityOfUniversalPairings as it stands at its open head, except for one clause that credits it with more than it owns in dimension three. Two small corrections and three format notes, none blocking; nothing is left for a human to decide.

## C01 — The scope bullet credits PositivityOfUniversalPairings with positivity "in dimensions at most three", but that roadmap does not own the unoriented case in dimension three

A reader of the bullet in Scope and ownership (line 1353), "owns universal pairings in dimensions at most four, their positivity in dimensions at most three and its failure in dimension four", will look in PositivityOfUniversalPairings for the positivity of the unoriented pairing of 3-manifolds, since this roadmap builds both `Bord_n^O` and `Bord_n^SO`. That roadmap states positivity in dimensions one and two, oriented and unoriented (its §3.1), and in dimension three for oriented manifolds (its §12.3); of the unoriented three-dimensional theorem (Calegari–Freedman–Walker, Theorem 7.1) it says "It is not a target here" (its §13.1), and its scope list puts it under "Not here", as "not proved here or elsewhere".

The smallest change: "their positivity in dimensions at most two and, for oriented manifolds, in dimension three, and its failure in dimension four".

## C02 — `metadata.toml` has no `core` key

The file holds `topic = "math.QA"` alone. What the roadmap builds is topology and algebra (bordism categories, Frobenius algebras, classifications in dimensions one and two, applications to 3-manifolds), which the repository's filing rules count as core; without the line `core = true` after the topic, workers that choose roadmaps for themselves pass it over. If it is left out on purpose, as mathematical physics, no change is needed.

## N01 — No declaration of `Suggested.lean` is named in the README

Carried over unchanged: none of the 26 names (for example the finite-dimensionality statement of §2.2 or the separation statement of §11.1) occurs in the README, so a reader cannot tell which sections have a formal counterpart or in which generality. A line per stated section naming its declaration would do.

## N02 — §5.1 and the Mathlib contract still describe a design "proposed for Mathlib"

Carried over unchanged: "the `FrobeniusAlgebra R A` design proposed for Mathlib" (§5.1, line 572, and the Mathlib contract, line 1404) dates the text and names a structure that is at no pin. Stating the shape wanted (a structure with a field `dual`) without the reference to a proposal would be timeless.

## N03 — "Kreck–Teichner" is named in the new scope sentence without a reference entry

The sentence on dimensions five and above (line 1356) names the authors, and the reference list has no entry for them. One would do: M. Kreck and P. Teichner, *Positivity of topological field theories in dimension at least 5*, J. Topology 1 (2008).

## Previous findings

The previous report had no finding (R) and no small correction; its two format notes are accounted for here.

- N01 — not repaired: see N01 above.
- N02 — not repaired: see N02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Consumer entry: PositivityOfUniversalPairings consumes §§1.4, 3.1, 3.2, 8.4, 11.1 | that roadmap's `### From TauCetiRoadmap.TopologicalQuantumFieldTheories` and its *Needs:* lines | contract lists §1.4, §3.1, §3.2, §8.4, §11.1; *Needs:* of its §2.1 cites §1.4, of §2.2 §§3.1, 3.2, of §5.2 §§3.2, 8.4, 11.1 | the five sections agree on both sides | none |
| Scope bullet: pairings owned in dimensions ≤ 4 | that roadmap's scope | "universal pairings … and their positivity, in dimensions at most four" | agrees | none |
| Scope bullet: positivity in dimensions ≤ 3 | n = 1, 2 oriented and unoriented; n = 3 oriented; n = 3 unoriented | n ≤ 2: its §3.1, both; n = 3 oriented: its §12.3; n = 3 unoriented: "not a target here" | overstated for n = 3 unoriented | C01 |
| Scope bullet: failure in dimension 4 | oriented, unoriented | its §14.4 and summary: "oriented or unoriented, is not positive" | agrees | none |
| Scope sentence: dimensions ≥ 5 treated by neither roadmap | that roadmap's "Not here" | "Kreck–Teichner's non-positivity in dimensions at least five has no owner in Tau Ceti" | agrees | none |
| §1.4 as cited by the consumer (categories and dagger) | §1.4 at this head | defines `Bord_n^O`, `Bord_n^SO`, the forgetful functor and the dagger `(Bord_n)ᵒᵖ ⥤ Bord_n` with `† ∘ † = id` | provides what the consumer's Conventions use (`A ≫ B†`) | none |

The rows for untouched statements stand as in the previous review, of `e93596c`.

The changed passages contain no `*Needs:*` line and no supplier citation of this roadmap's own (the changed entry is a consumer entry, the changed bullet a statement of what is left to another roadmap), so there is no row for a table of supplier citations of changed sections.

- Source locators checked against the text this round: 0; the diff adds no locator (the entry's "Calegari–Freedman–Walker, §3.2 and Appendix A" is unchanged and stands as read before).
- Library declarations opened at the pins: 0; the diff names none.
- Cross-roadmap statements resolved: 6 against PositivityOfUniversalPairings at its open head (summary, §2.1, §2.2, §5.2, §3.1, §13.1, §14.4, scope, supplier contract); the four cited sections of GeometrizationAndItsConsequences (§7.4) and CharacteristicSubmanifoldsOfThreeManifolds (§§3.1, 8.1, 8.2) exist at their open heads.
- Dependency check: `depcheck: 54 roadmaps, 182 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Section check: 5 UNRESOLVED lines, all "no roadmap has that name" for GeometrizationAndItsConsequences §7.4 (lines 1184, 1293) and CharacteristicSubmanifoldsOfThreeManifolds §§3.1, 8.1, 8.2 (lines 1294–1296); set aside, below.
- Elaboration: `Suggested.lean` (unchanged since `e93596c`) elaborates with 16 `sorry` warnings and nothing else.
- Pull request text: title and description read against this head; "PositivityOfUniversalPairings consumes its unitary TQFTs, the positivity of partition-function matrices and the real Dijkgraaf–Witten package" is still true (it lists less than the README's entry, and does not claim to be complete); no sentence contradicted, no change left unstated.

Overlap check: read PositivityOfUniversalPairings, CharacteristicSubmanifoldsOfThreeManifolds and GeometricTopology as far as the changed passages bear on them; nothing shared (universal pairings are owned by PositivityOfUniversalPairings alone, bordism categories and unitary TQFTs by this roadmap alone, and each README says so of the other).

Source independence: changed passages only — 2 passages compared with 0 sources (both are ownership statements about another roadmap, with no source text behind them), none shared; largest share Freed–Quinn, as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 3, 8 and 11 carry the unitary Dijkgraaf–Witten machinery that Calegari, Freedman and Walker (2010) use for positivity of the 3-dimensional universal pairing and for their Theorem B.1; Layers 5–6 are the classifications of Abrams (1996) and Turaev–Turner (2006). Rests on the README and on CFW §3.2 and Appendices A–B, which I read.

Scope: mainstream mathematics — Atiyah, Publ. Math. IHÉS 68 (1988), Numdam header; Turaev–Turner, Algebr. Geom. Topol. 6 (2006), article header; Freed–Quinn, Comm. Math. Phys. 156 (1993), and Calegari–Freedman–Walker, J. Amer. Math. Soc. 23 (2010), by Crossref; author kim-em matches no cited author.

## Not verifiable

- Kock, *Frobenius Algebras and 2D TQFTs* (CUP 2004); Turaev, *Quantum invariants of knots and 3-manifolds*; Milnor, *Topology from the Differentiable Viewpoint*; Mednykh (1978): no open copy, as in the previous review; none is touched by this change.
- Myers (1993): settled as cited by locator alone.
- Kreck–Teichner (2008), named in the new scope sentence: not opened; the sentence states only that neither roadmap treats those dimensions, which the two READMEs confirm.

Automatic checks set aside as false positives: the check that every cited section resolves reports five citations of GeometrizationAndItsConsequences and CharacteristicSubmanifoldsOfThreeManifolds as naming no roadmap, because it looks only in this branch's own tree; both are new roadmaps in open pull requests that the description lists as dependencies and the merge order places earlier, and the four cited sections exist at their heads.

## Source issues

- none

## For the human reviewers

- none
