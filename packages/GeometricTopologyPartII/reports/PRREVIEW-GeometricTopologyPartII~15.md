# Review of GeometricTopologyPartII (pull request #3784 at 10d27b2)

**Verdict:** needs changes

**Summary.** Needs changes, for one point of build order: §3.2 lists §4.1 among its needs (for openness), §4.1 needs all of Layer 3, and §3.3 needs §3.2, so the sections cannot be scheduled in any order. The mathematics is not circular, and the repair is to move the openness statement into a section of its own after §4.1. The one change since the previous review, `core = true` in `metadata.toml`, is correct. No small correction and no format note; one question on §5.3 is carried over, and the human reviewers' points are as before.

## R01 (P2) — §3.2 and §4.1 each list the other among their needs, so neither can be scheduled first

The project schedules work section by section from the `*Needs:*` lines. The line of §3.2 (README line 675) has "§4.1 for openness"; the line of §4.1 (line 742) has "Layer 3", which contains §3.2; and §3.3 (line 706) needs §3.2 while §4.1 is proved "from §3.3". So §3.2 → §4.1 → §3.3 → §3.2 is a cycle among sections, and an implementer of §3.2 is blocked behind §4.1 and conversely. Narrowing "Layer 3" in §4.1 to §3.3 does not break it.

The text itself shows the way out: §3.2 says that openness "follows from §4.1, which uses only the dimension statement here (through §3.3)". The dimension statement, the isolated point of the fibre and the independence of the lift need nothing from Layer 4; only the clause "and is open at `χ₀` in the classical topology" does. The smallest change: keep §3.2 with those three statements and remove "§4.1 for openness" and Mathlib `AnalyticAt.eventually_constant_or_nhds_le_map_nhds` from its `*Needs:*` line; move the openness clause and its route (the last sentence of the route, "Openness at `χ₀` follows from §4.1 …") into a new section at the end of Layer 4 (§4.7, say), with `*Needs:* §§3.2, 4.1` and the Mathlib lemma; and let any section that uses openness cite the new section rather than §3.2. No existing section number changes.

## Questions for the author

- §5.3 (line 949) states that the dual surface can be chosen `∂`-incompressible for every compact orientable irreducible `M̄`. With torus boundary this follows from incompressibility (Hatcher, Lemma 1.11). Boyer–Zhang's Proposition 4.7 does not include `∂`-incompressibility. Is the statement meant only for torus boundary, as in the rest of Layer 5? Culler–Shalen's Proposition 2.3.1 could not be read.

## Previous findings

- The previous report, of `06bf81f`, had no finding, no small correction and no format note open; its one question (§5.3) is carried above.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 3.2 openness of `(I_{μ_i})` at `χ₀`, as cited from §4.1 | figure-eight knot, `k = 1`, `m = e^{u/2}` | `I_μ = m + m⁻¹ = 2 cosh(u/2)`: value `2`, derivative `sinh(0) = 0`, second derivative `1/2 ≠ 0` at `u = 0`; nonconstant, so open in `u` | statement true; needs chain 3.2 → 4.1 → 3.3 → 3.2 is a cycle | R01: own section after §4.1 |
| 3.2 dimension statement without §4.1 | route read clause by clause | uses §§1.5, 3.1, Layer 2.1 and the fibre-dimension formula only; §3.3 cites "the local dimension given by §3.2" | no use of Layer 4 | stays in §3.2 |
| `metadata.toml`, `core = true` | topic `math.GT`; what the roadmap builds | three-manifold topology (Dehn surgery, character varieties, JSJ, lens spaces): topology is a core field | correct | none |

The rows for untouched statements stand as in the previous review, of `06bf81f`.

- Change since `06bf81f`: one line, `core = true` in `metadata.toml`; README and `Suggested.lean` are unchanged, and nothing in the pull request lies outside the folder.
- Section check, run on this head: `CYCLE: GeometricTopologyPartII.3.2 -> GeometricTopologyPartII.4.1 -> GeometricTopologyPartII.3.2` (README lines 675 and 742), raised as R01; `UNRESOLVED: … README.md:1055: TanglesLongKnotsAndSatellites §6.4: no roadmap has that name`, set aside below.
- Dependency check: `depcheck: 51 roadmaps, 178 edges, 0 problem(s)`; no UPWARD or CYCLE line between roadmaps. The roadmap is not in the merge order yet and is placed after its last supplier.
- Cross-roadmap citation resolved: TanglesLongKnotsAndSatellites §§6.1–6.4 exist at the head of its open pull request (§6.4 "Riley's polynomial").
- Elaboration: `Suggested.lean` elaborates at the pins, ten `sorry` warnings and nothing else; no `set_option`.
- The other automatic checks pass on this head; `import Mathlib` is noted as form only.
- Pull request text against this head: title and description agree with it; the change of `metadata.toml` needs no sentence. TanglesLongKnotsAndSatellites, EquivariantKhovanovHomology and DehnSurgeryIntersectionGraphs are named as open suppliers that merge first.
- Seeded sample: none of the sampled targets falls in the changed line; §3.2 was read for R01.

Overlap check: read DehnSurgeryIntersectionGraphs, GeometricTopology (main and its open revision) and TanglesLongKnotsAndSatellites as in the previous review; nothing shared changed, owners as stated there (Gordon–Luecke filling theorem and CGLS Theorem 2.0.1: DehnSurgeryIntersectionGraphs; theorem on complements: GeometricTopology 8.1; Riley's polynomial: TanglesLongKnotsAndSatellites §6.4).

Source independence: changed passages only: the change adds no prose, so 0 passages compared; no layer was added, removed or reordered, so the arrangement was not compared again; largest share Thurston's notes, as in the previous review.

Research link: Layers 3–7 and 9 prove the deformation and character-variety theory of Thurston 1979, Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Boyer–Zhang 1998 and Macasieb–Petersen–van Luijk 2011; §12.3 proves Piccirillo 2020. Basis: the README, and Thurston's notes, Boyer–Zhang and Macasieb–Petersen–van Luijk, which I read.

Scope: mainstream mathematics — three-manifold topology: Culler–Shalen, Ann. of Math. 117 (1983); Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987); Gordon–Luecke, J. Amer. Math. Soc. 2 (1989); Piccirillo, Ann. of Math. 191 (2020), venues verified through Crossref; Boyer–Zhang, Ann. of Math. 148 (1998), from its running heads. No cited work is by the pull request's author.

## Not verifiable

- Culler–Shalen 1983, Proposition 2.3.1 (the question on §5.3): waived, not read.
- The other unread texts are those the previous reviews list; the changed line rests on none of them.

Automatic checks set aside as false positives: the section check reports the citation of TanglesLongKnotsAndSatellites §6.4 in the needs of §7.1 as naming no roadmap; that roadmap is an open pull request adding a new folder, earlier in the merge order and named in the description as merging first, and its §6.4 exists at its head, so the citation holds once it merges.

## Source issues

- none

## For the human reviewers

- Scope: §8.4 derives the hyperbolicity of atoroidal pieces from `TauCeti.GeometrizationConjecture`, so the proof of the cyclic surgery theorem rests on geometrization, which GeometricTopology states and whose proof no roadmap plans (README lines 1249, 1718).
- Scope: GeometricTopology 8.5.2 uses the cyclic surgery theorem and says "Neither geometrization nor closed hyperbolization is a premise"; with §8.4's route that sentence no longer holds for the finished library.
- Not tested: Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Goldman's book, Thurston's norm memoir and Milnor 1966 could not be read; their locators and wording were not compared. Thurston's notes, the largest share, were read.
