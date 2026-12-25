# Review of GeometricTopologyPartII (pull request #3784 at f96367e)

**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and no finding remains. The needs line of §7.1 again gives §7.1 its need of Riley's polynomial (TanglesLongKnotsAndSatellites §6.4), and the same rewording restored the supplier edges of §§7.3, 9.1 and 12.2; the 62 changed lines change wording only and no statement. Four small corrections and no format note, none blocking: several needs lines still lose `GeometricTopology` sections to the same misreading, the second locator of §4.7 is still not to the point, the rewording joined four supplier-contract headings to their paragraphs, and the description is out of date about DehnSurgeryIntersectionGraphs. One question on §5.3 is carried over, and two points remain for the human reviewers.

## C01 — Several needs lines still lose `GeometricTopology` sections, and §12.3 its need of EquivariantKhovanovHomology

Work is scheduled from the `*Needs:*` lines, read mechanically, and an id with no sign of its own after `GeometricTopology` is dropped whenever this roadmap has a section of that number. I read the README with the content repository's own reader, in a copy of main to which this folder, TanglesLongKnotsAndSatellites and EquivariantKhovanovHomology at their open heads were added. In the lines this revision touched:

- §7.3 (line 1122) now gets TanglesLongKnotsAndSatellites §§6.1–6.3, but neither GeometricTopology 4.4.8 nor 4.10 (the name ends one line and the ids begin the next). Written `GeometricTopology §§4.4.8 and 4.10` it gets both.
- §9.1 (line 1315) now gets DehnSurgeryIntersectionGraphs §4.3 and GraphManifolds §3.3, and of "GeometricTopology 5.2, 5.4, 7.3 (…), 8.4 (…) and 8.6" it gets 5.2, 8.4 and 8.6 only: 5.4 and 7.3 are also sections here. Written `GeometricTopology §§5.2, 5.4, 7.3 (…), 8.4 (…) and 8.6` it gets all five.

The wording of those two lists is older than this revision, which is why this does not block. The same holds in untouched lines: §5.3 (line 985, as in the previous review) gets GeometricTopology 8.1 and not 8.3; §8.3 (line 1256) gets GeometricTopology 1.7.2 only, and nothing from "the CerfTheory roadmap (Cerf's theorem)"; §12.3 (line 1632) gets nothing from "the EquivariantKhovanovHomology roadmap, its §§7.4–7.5". With `GeometricTopology §§8.1 (…) and 8.3 (…)`, `GeometricTopology §§1.7.2, 8.1, 8.3 and 11.2; CerfTheory §5.3 (Cerf's theorem)` and `EquivariantKhovanovHomology §§7.4–7.5` every one of them is read, and nothing is unresolved. Other lists of the form `GeometricTopology 1.1, 7.1` lose ids in the same way (§§1.1, 4.5, 12.1 among them); the sign `§§` after the name repairs each.

## C02 — Boileau–Porti's Theorem 1.1 does not state the openness that §4.7 cites it for

Unchanged since the previous review. §4.7 (line 894) cites, beside Thurston's proof of Theorem 5.8.2, "Boileau–Porti, Chapter II, Theorem 1.1, in the arXiv version". Thurston's proof asserts the openness (Thurston1979 lines 2651–2662). Boileau–Porti's Theorem 1.1 in the arXiv version (BoileauPorti lines 447–450) says that the deformations are parametrized by generalized Dehn filling coefficients near `(∞, …, ∞)`, with no statement about the trace map. Would you keep Thurston alone for §4.7, or say that Boileau–Porti is cited for the filling theorem as a whole?

## C03 — Four headings of the supplier contracts have swallowed the first line of their paragraph

The rewording joined each heading to the text below it. Line 1884 is now the heading "From GraphManifolds §5.1 (Neumann plumbing graphs and the embedding of `TauCeti.PlumbingGraph`); §5.2 (the plumbed", and the paragraph under it begins in mid-sentence with "manifold `M(Γ)`, Convention 9)". The same happened at lines 1888 (DehnSurgeryIntersectionGraphs), 1894 (EquivariantKhovanovHomology, where the whole contract is now the heading and no text follows) and 1912 (TanglesLongKnotsAndSatellites). A reader of the rendered page sees a heading that breaks off inside a parenthesis. Put a blank line after the roadmap's name in each: `### From GraphManifolds`, then the paragraph beginning `§5.1 (Neumann plumbing graphs …`, as the neighbouring `### From TauCetiRoadmap.FourManifolds` has it.

## C04 — The description still calls DehnSurgeryIntersectionGraphs an open pull request that revises GeometricTopology 8.1

The description lists "the open sibling roadmaps EquivariantKhovanovHomology …, TanglesLongKnotsAndSatellites … and DehnSurgeryIntersectionGraphs", and says "The DehnSurgeryIntersectionGraphs pull request, which merges first, proves the filling form (its §6.2) and revises GeometricTopology 8.1 …; on main, GeometricTopology 8.1 leaves that deduction to Part II." Since this head merged main, DehnSurgeryIntersectionGraphs is on main, and GeometricTopology 8.1 on main already says that the theorem on complements "is deduced below from the Gordon–Luecke filling theorem, whose proof is DehnSurgeryIntersectionGraphs §6.2". Text that would be right: name DehnSurgeryIntersectionGraphs with GraphManifolds and CerfTheory among the roadmaps on main, and replace the second sentence by "DehnSurgeryIntersectionGraphs, on main, proves the filling form (its §6.2), and GeometricTopology 8.1 deduces the theorem on complements from it."

## Questions for the author

- §5.3 (line 959) states that the dual surface can be chosen `∂`-incompressible for every compact orientable irreducible `M̄`. With torus boundary this follows from incompressibility (Hatcher, Lemma 1.11). Boyer–Zhang's essential surfaces (§2) and Proposition 4.7 do not include `∂`-incompressibility. Is the statement meant only for torus boundary, as in the rest of Layer 5? Culler–Shalen's Proposition 2.3.1 could not be read.

## Previous findings

- R01 — repaired: §7.1 `*Needs:* Layer 2; TanglesLongKnotsAndSatellites §6.4; GeometricTopology 4.4.8.` The reader gives §7.1 the edges §§2.1–2.4, GeometricTopology 4.4.8 and TanglesLongKnotsAndSatellites §6.4. The rewording joined four headings to their paragraphs (C03).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 7.1 needs line | reader run, suppliers at their heads | edges: 2.1, 2.2, 2.3, 2.4, GeometricTopology 4.4.8, TanglesLongKnotsAndSatellites 6.4 | edge restored | none |
| 7.1 dictionary (cited by the changed line) | `u = r − 2` in `u² + (3 − y)u + 3 − y` | `r² − 4r + 4 + 3r − 6 − yr + 2y + 3 − y = (1 − r)y + r² − r + 1` | equal | none |
| 7.3 needs line | reader run; proposed rewrite | head: TanglesLongKnotsAndSatellites 6.1, 6.2, 6.3 only; rewrite adds GeometricTopology 4.4.8, 4.10 | two edges lost, older wording | C01 |
| 9.1 needs line | reader run; proposed rewrite | head: DehnSurgeryIntersectionGraphs 4.3, GraphManifolds 3.3, GeometricTopology 5.2, 8.4, 8.6, own 5.3, 5.4, 8.1, 8.2, 8.4; rewrite adds GeometricTopology 5.4, 7.3 | two edges lost, older wording | C01 |
| 12.2 needs line | reader run | GraphManifolds 5.1–5.6, FourManifolds 1.4, 1.6, GeometricTopology 1.3, 1.7, own 12.1 | all read | none |
| 12.2 Check, sign convention (reworded line) | triangle, weights 1 | all `+`: rows equal, `det = 0`; one edge `−`: `1·0 − (−1)(−2) + 1·(−2) = −4` | as stated | none |
| 12.2 Check, chains (cites reworded text) | `k = 1, 2, 3` chain of `−2` | `det = −2, 3, −4`, so `|det| = k + 1` | as stated | none |
| 8.3, 12.3, 5.3 needs lines (untouched) | reader run; proposed rewrites | 8.3: GeometricTopology 1.7.2 only; 12.3: no EquivariantKhovanovHomology edge; 5.3: 8.1 not 8.3; rewrites give all | edges lost, older wording | C01 |

The rows for untouched statements stand as in the previous review, of `508203d`.

- Source locators read at the text: none new (the diff changes no locator); C02 rests on the two read in the previous review.
- Cross-roadmap citations resolved, by heading: GraphManifolds §§3.2, 3.3, 5.1–5.6 and DehnSurgeryIntersectionGraphs §§4.3, 6.2, 6.5 on main; CerfTheory §5.3 on main; TanglesLongKnotsAndSatellites §§6.1–6.4 and EquivariantKhovanovHomology §§7.4, 7.5 at their open heads; GeometricTopology 8.1 on main for C04.
- Dependency check: `depcheck: 136 roadmaps, 671 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s)`; no CYCLE, UNRESOLVED or HELD line; TanglesLongKnotsAndSatellites read at its open head.
- Elaboration: `Suggested.lean` is unchanged since `508203d` and elaborates at the pins with ten `sorry` warnings and nothing else; no `set_option`. Library declarations opened: none new.
- Outside the folder: only the edit of GeometricTopology and its fingerprint-change record, both the pull request's own; no unit of this folder changes fingerprint. `metadata.toml` has `core = true`.
- Seeded sample in the changed passages: §§7.3 and 7.1 (needs lines), checked as above; no sampled statement changed.
- Filed text: none found.

Overlap check: read TanglesLongKnotsAndSatellites, GeometricTopology, DehnSurgeryIntersectionGraphs and GraphManifolds; nothing shared changed, owners as in the previous review (Riley's polynomial: TanglesLongKnotsAndSatellites §6.4; Gordon–Luecke filling theorem and CGLS Theorem 2.0.1: DehnSurgeryIntersectionGraphs; theorem on complements: GeometricTopology 8.1; plumbed three-manifolds: GraphManifolds).

Source independence: changed passages only: the diff changes roadmap names in 20 places and no prose taken from a source, so no passage was compared anew; no layer was added, removed or reordered, so the arrangement was not compared again; largest share Thurston's notes, as in the previous review.

Research link: Layers 3–7 and 9 prove the deformation and character-variety theory of Thurston 1979, Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Boyer–Zhang 1998 and Macasieb–Petersen–van Luijk 2011; §12.3 proves Piccirillo 2020. Basis: the README, and Thurston's notes, Boyer–Zhang and Macasieb–Petersen–van Luijk, which I read.

Scope: mainstream mathematics — three-manifold topology: Culler–Shalen, Ann. of Math. 117 (1983); Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987); Gordon–Luecke, J. Amer. Math. Soc. 2 (1989); Piccirillo, Ann. of Math. 191 (2020), venues verified through Crossref; Boyer–Zhang, Ann. of Math. 148 (1998), from its running heads. No cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Culler–Shalen 1983, Proposition 2.3.1 (the question on §5.3): waived, not read.
- The Astérisque version of Boileau–Porti: not read; C02 rests on the arXiv version, which is the one the README cites.

## Source issues

- none

## For the human reviewers

- Scope: §8.4 derives the hyperbolicity of atoroidal pieces from `TauCeti.GeometrizationConjecture`, so the proof of the cyclic surgery theorem rests on geometrization, which GeometricTopology states and whose proof no roadmap plans. GeometricTopology 8.5.2 now says so, by this pull request's edit.
- Not tested: Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Goldman's book, Thurston's norm memoir and Milnor 1966 could not be read; their locators and wording were not compared. Thurston's notes, the largest share, were read.
