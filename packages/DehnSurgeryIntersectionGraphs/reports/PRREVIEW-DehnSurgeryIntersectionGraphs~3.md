# Review of DehnSurgeryIntersectionGraphs (pull request #7224 at 5607c94)
**Verdict:** accepted

**Summary.** Accepted: the two findings of the previous review (the missing hypothesis on trivial loops and the empty web in §3.4) are repaired at this head, as are its two small corrections, and both of its questions are answered in the text (four labels in §3.5, the slopes of the graphic in §5.4). The 118 changed lines introduce no new defect; there is one format note, not blocking. One point stays with the human reviewers: the Culler–Gordon–Luecke–Shalen paper could not be read.

## N01 — In the first Check of §3.5, "a great `1`-web" reads as a `k`-web of §3.4 with `k = 1`

The Check (line 552) means a great `x`-web for the label `x = 1`; §3.4, two paragraphs earlier, writes `k`-web with a number in the same place. Both readings happen to be true of this graph, so nothing is false; "a great `x`-web for the label `x = 1`" would remove the ambiguity.

## Previous findings

- R01 — repaired: §3.4 opens "Let `(G_P, G_Q)` be a graph pair (§1.3) without trivial loops"; the pair with `p = q = 2`, `Δ = 1` is its third Check.
- R02 — repaired: "a subgraph `Λ` with at least one vertex, all of whose vertices have the same sign"; the Check says what the empty subgraph would give.
- C01 — repaired: §1.3 identifies a connected fat-vertex graph with an edge with `TauCeti.BipartiteRibbonGraph` and says what it adds; *From Tau Ceti* and the module docstring agree.
- C02 — repaired: §4.3 excludes spheres and discs and keeps only the case with boundary; §§4.3 and 6.1 cite GeometricTopology §8.1's product theorem for the closed torus.
- Question on §4.1 (adjacent label pairs) — settled without a change: for a separating `P̂` the faces of the two cycles lie on opposite sides of `P̂`, so the two neighbourhoods, pushed to their sides, are disjoint; pairs on one side have disjoint vertex sets.
- Question on §5.4 (horizontal cusps) — answered in the text: "made nonzero by one more perturbation `a(λ)β`".

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.3 ribbon-graph identification | `σ`, `ι` as `rotB`, `rotW`; one loop at one vertex | `facePerm = (rotW * rotB)⁻¹ = (ι∘σ)⁻¹`; `ι(σι)ι⁻¹ = ισ`; `eulerChar = V + E + F − 2E`; loop: 1 + 1 + 2 − 2 = 2 | holds | none |
| 1.3 carrier excludes isolated vertices | one vertex, no dart | `blackEnd_surjective` fails; `IsConnected` needs `Nonempty E` | "with at least one edge" is right | none |
| 3.4 Theorems 5.1, 5.6, 6.3 with the new hypotheses | Check pair `p = q = 2`, `Δ = 1` | `G_P`: 2 − 2 + 3 = 3 = 1 + c; trivial loops, `Σ = 1`; `G_Q`: characters opposite, one-vertex web leaves 2 > 0 | pair excluded by "without trivial loops" | none |
| 3.4 web definition | empty subgraph; one vertex, `k = p − 2 < Δp` | excluded; at least `Δp − (p − 2) ≥ 2` dart ends on edges of `Λ` | nonvacuous | none |
| 3.5 Theorem 2.3, four labels | Check pair: 2 positive vertices, 4 edges, `Δ = 2` | labels `1,2,1,2` and `2,1,2,1` along the edges; other graph's vertices get `1,2,1,2`, signs opposite; 4 bigons, each a `1`-cycle on `{1, 2}` | fails for 2 labels, as the Check says | N01 |
| 3.5 count | `Δ = 2`, `V = 2` | `(V − 1)Δ + 1 = 3 = 2V − 1 ≤ 4 = E` | holds | none |
| 4.1 order | `k = 1` | a loop bounding a disc face is a trivial loop, excluded; `ℤ/1` is no lens space group | `k ≥ 2` right | none |
| 4.3 Waldhausen sentence | sphere in a ball; boundary-parallel disc; once-punctured torus parallel into `F × {0}` | excluded; excluded; `π₁ = F₂ → ℤ²` not injective | holds | none |
| 5.4 slopes | cusp `c(λ) + x³ + σ(λ)x`, `σ < 0` | values `c ± (2/(3√3))(−σ)^(3/2)`: tangent slope `c′(λ₀)`; after `a(λ)β` slopes `s + a′(λ₀)`, differences of values unchanged | holds | none |
| 6.1 comparison | `∂N ⊂ T² × (0, 1)`, compact | lies in the interior of `T² × [ε, 1]`; product theorem with the ends exchanged gives `W ≅ T² × [0, 1]` | holds | none |
| Lean 6.2 `isEmpty_homeomorph_sphere_of_dehnFilling` (cited by 6.1) | `s` = meridian; unknot | excluded by the hypothesis on `s`; excluded by the hypothesis on `K` | holds, statement unchanged | none |

The rows for untouched statements stand as in the previous review, of `63d81b7`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 4.1 | GeometricTopology §8.1 | yes | yes | Alexander's theorem, innermost discs |
| 4.1 | GeometricTopology §8.2 | yes | yes | connected sums, prime decomposition |
| 4.3 | GeometricTopology §8.1 | yes | yes | product theorem for a closed incompressible torus in `T² × [0, 1]`, stated at this head |
| 4.3 | GeometricTopology §8.3 | yes | yes | incompressible surfaces, Haken manifolds |
| 4.3 | GeometricTopology §1.7.2 | yes | yes | Dehn twists |
| 4.3 | GraphManifolds §1.4 | yes | yes | fillings of `M` |
| 4.3 | GraphManifolds §3.2 | yes | yes | cable spaces |
| 5.4 | CerfTheory §2.1 | yes | yes | birth–death points |
| 5.4 | CerfTheory §2.2 | yes | yes | family normal form `c(t) + x₁³ + σ(t)x₁ + Q`, `σ′(t₀) ≠ 0` |
| 5.4 | CerfTheory §2.3 | yes | yes | crossings |
| 5.4 | CerfTheory §2.4 | yes | yes | graphic: immersion with semicubical cusps, crossings with distinct speeds |
| 5.4 | CerfTheory §2.5 | yes | yes, adapted | triad form; §5.4 proves the collar form |
| 5.4 | GeometricTopology §3.3 | yes | yes | isotopy extension |
| 6.1 | GeometricTopology §8.1 | yes | yes | product theorem |
| 6.1 | GeometricTopology §1.5 | yes | yes | tubular neighbourhoods |
| 6.1 | GeometricTopology §2.1 | yes | yes | Brown's collaring theorem |
| 6.1 | GeometricTopology §5.2 | yes | yes | uniqueness of fillings |
| 6.1 | GeometricTopology §11.2 | yes | yes | smooth structures, relative form |
| 6.1 | GeometricTopology §11.2.1 | yes | yes | smooth structures on surfaces |

- Source locators checked against the text: Gordon97, definition of a `k`-web (lines 485–488, no vertex required), Theorem 5.1 "graphs as in Section 2", and the sketch of proof of Theorem 6.5 (lines 874–892: `p = 2` apart, then `p ≥ 4`, `Δ ≥ 2`, distinct intervals).
- Library declarations opened at the pin: `TauCeti.BipartiteRibbonGraph`, `facePerm`, `Face`, `eulerChar`, `IsConnected` (`TauCeti/Combinatorics/RibbonGraph/Basic.lean`); `genus`, `IsConnected.two_sub_two_mul_genus` (`TauCeti/Combinatorics/RibbonGraph/Genus.lean`).
- Cross-roadmap citations resolved: the 19 rows above, GeometricTopology at this head, CerfTheory and GraphManifolds on main.
- Automatic checks: all passed. Dependency check: `depcheck: 51 roadmaps, 176 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the two folders of the pull request.
- Elaboration of `Suggested.lean`: 6 `sorry` warnings, no errors. The change to the file is in its module docstring only; no statement changed.
- Pull request's title and description read against this head: they name the ribbon-graph modules and the product theorem cited by §§4.3 and 6.1; nothing stale.
- Overlap check: read GeometricTopologyPartII (open), GeometricTopology (main, this head, and the open revisions listed for it), GraphManifolds and SurfacesInFourManifolds. The proofs of the Gordon–Luecke filling theorem and of Property P are owned here; cable spaces and fillings of a general `M` by GraphManifolds §§3.2 and 1.4; the product theorem for tori in `T² × I` by GeometricTopology §8.1, which §§4.3 and 6.1 now cite.

Source independence: changed passages only; 4 passages compared with 1 source (Gordon97: the web definition, the hypotheses of Theorem 5.1, the sketch of Theorem 6.5, (Sa)–(Sd)), none shared. Largest share: Gordon97, about 35 of about 95 source citations; Culler–Gordon–Luecke–Shalen has 20 and could not be read. The diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 3–6 carry out the intersection-graph method of Culler–Gordon–Luecke–Shalen (1987) and Gordon–Luecke (1987, 1989, 1996), which proves the knot complement theorem; Kronheimer–Mrowka (2004, p. 296) record that Property P follows from it with the Poincaré conjecture. Rests on the README's summary, Gordon97 §6 and KM04 p. 296.

Scope: mainstream mathematics — Gordon–Luecke, J. Amer. Math. Soc. 2 (1989) and Kronheimer–Mrowka, Geom. Topol. 8 (2004), venues read from the papers' headers; Culler–Gordon–Luecke–Shalen (Ann. of Math. 125, 1987), Gordon–Luecke (Math. Proc. Cambridge 102, 1987) and Parry (Proc. AMS 110, 1990) through Gordon's bibliography. No source is by the pull request's author.

## Not verifiable

- Gordon–Luecke, Topology 35 (1996), §2, pp. 390–391 (Theorems 2.3 and 2.4, cited by the changed §3.5): paywalled publisher. The hypothesis `p ≥ 4` is corroborated by Gordon's sketch of proof of Theorem 6.5.
- Waldhausen (1968), Proposition 3.1 (the changed sentence of §4.3): paywalled; the statement with spheres and discs excluded was checked by computation only.
- Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987): only on JSTOR; as in the previous review.

## Source issues

- none

## For the human reviewers

- Not tested: Culler–Gordon–Luecke–Shalen (Ann. of Math. 1987) carries 20 of about 95 source citations, the second largest share. No legal copy was found, so neither the wording nor the arrangement of §§3.1, 3.2 and 4.3 was compared with it.
