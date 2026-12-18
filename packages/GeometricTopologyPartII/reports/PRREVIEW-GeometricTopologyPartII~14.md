# Review of GeometricTopologyPartII (pull request #3784 at 06bf81f)

**Verdict:** accepted

**Summary.** Accepted: this head repairs both findings of the previous review by removing §9.2, so that the theorem on complements has one owner (GeometricTopology 8.1, as revised by the DehnSurgeryIntersectionGraphs pull request, which the description names and which merges first), and it repairs the three small corrections and the format note. No new finding, no small correction and no format note; one question on §5.3 is carried over. `Suggested.lean` elaborates with `sorry` as its only warning. The human reviewers' points are the two on geometrization and the one on unread sources, as before.

## Questions for the author

- §5.3 (line 949) states that the dual surface can be chosen `∂`-incompressible for every compact orientable irreducible `M̄`. With torus boundary this follows from incompressibility (Hatcher, Lemma 1.11). Boyer–Zhang's Proposition 4.7 does not include `∂`-incompressibility. Is the statement meant only for torus boundary, as in the rest of Layer 5? Culler–Shalen's Proposition 2.3.1 could not be read.

## Previous findings

- R01 — repaired: §9.2 and its route from a homeomorphism of exteriors are gone; the scope section now gives "the deduction … that knots in `S³` are determined by their complements" to GeometricTopology 8.1. The step from complements to exteriors is owed there, not in this folder.
- R02 — repaired: the disposition row reads "Gordon–Luecke theorem on complements | GeometricTopology 8.1, deduced there from the DehnSurgeryIntersectionGraphs roadmap §6.2"; the summary, guide, "owns" list, consumers' paragraph and Lean docstring no longer claim it.
- C01 — repaired: §9.1 now has "an essential torus in the interior of `M̄` compressing in two fillings at distance at least two cobounds a cable space with `∂M̄`", which is the supplier's §4.3 statement.
- C02 — repaired: the contract reads "§6.2 … and §6.5 … are named in *Scope and ownership* and the disposition table and not consumed here"; no sentence says otherwise.
- C03 — repaired: the description has "SchurWeyl Layer 10 and SurfaceGroupCharacterVarieties, both on main", "GraphManifolds and CerfTheory on main", and its summary block no longer lists Gordon–Luecke.
- N01 — repaired: the guide has "in §8.4 also GeometricTopology 7.3 and geometrization as GeometricTopology 8.6 states it".

## Verified sound

| Statement | Instances tried | Values computed (source or supplier side / roadmap side) | Result | Change |
|---|---|---|---|---|
| 9.1 gloss of CGLS Theorem 2.0.1 | `T² × I`; the `(a, b)`-cable space, `b ≥ 2`; Boyer–Zhang p. 779 | `T² × {0}` compresses in every filling of `T² × {1}`, not a cable space: refutes the old boundary form, not the new one (no essential torus inside) | new gloss agrees with DehnSurgeryIntersectionGraphs §4.3 | none |
| 9.1 cyclic surgery theorem (sampled) | `T(2, 3)`, slopes `∞`, `5`, `7` | `Δ(5, 7) = 2`, `Δ(∞, 5) = Δ(∞, 7) = 1`; exterior Seifert fibred, so excluded | holds | none |
| Disposition row for 8.1 (complements) | GeometricTopology 8.1 on main and at the head of #7224 | main: proof "is GeometricTopology, Part II's"; #7224: "the third is deduced below from the Gordon–Luecke filling theorem" / README: GeometricTopology 8.1 | true once #7224 merges; the description says so | none |
| Supplier contract, DehnSurgeryIntersectionGraphs | §§4.3, 6.2, 6.5 at its head | §4.3 states Theorem 2.0.1 for essential `S ⊂ int M`; both named declarations are in its `Suggested.lean` / contract same | holds | none |
| Lean docstring, theorems "not restated" | GeometricTopology's `Suggested.lean` on main | `cyclic_surgery_theorem`, `jsj_theorem`, `thurston_euler_class_inequality_of_isSphereBoundsBall` all declared there | holds | none |

The rows for untouched statements stand as in the previous review, of `01721b4`.

- Source locators checked against the text: Boyer–Zhang's four uses of CGLS Theorem 2.0.1 (§7, p. 779, BoyerZhang line 1667; §9, lines 2098, 2368, 2390), each for a torus in the interior cutting off a cable space. Of the seeded sample only §9.1 falls in the changed passages.
- Cross-roadmap citations resolved: DehnSurgeryIntersectionGraphs §§4.3, 6.2, 6.5 and its scope sentence on the complement form (head of #7224); GeometricTopology 8.1 (main and head of #7224); GeometricTopology 7.3, 8.6 for the guide's line on §8.4.
- Library and supplier declarations opened: `cyclic_surgery_theorem`, `gordon_luecke`, `jsj_theorem`, `thurston_euler_class_inequality_of_isSphereBoundsBall` (GeometricTopology's `Suggested.lean` on main); `isEmpty_homeomorph_sphere_of_dehnFilling`, `not_simplyConnectedSpace_of_dehnFilling` (DehnSurgeryIntersectionGraphs' `Suggested.lean`).
- Elaboration: `Suggested.lean` elaborates at the pins, ten `sorry` warnings and nothing else; no `set_option`. One-tactic probe on a copy of the file (`rfl`, `trivial`, `simp`, `infer_instance`, `decide`): none of the ten theorems closes. Since `01721b4` the file changed only in its module docstring.
- Dependency check: `depcheck: 41 roadmaps, 136 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed on this head. Nothing in the pull request lies outside the roadmap folder.
- Pull request text against this head: title, summary block and prose agree with it (the removal of the Gordon–Luecke deduction and the single supplier section §4.3 are stated).
- No text of the README still cites §9.2; the remaining citations "Layer 9.1" (lines 607, 1670, 1695) resolve.

Overlap check: read DehnSurgeryIntersectionGraphs, GeometricTopology (main and its revision in #7224), TanglesLongKnotsAndSatellites and GraphManifolds as in the previous review, and again the first two for the changed passages. The Gordon–Luecke filling theorem and Property P: DehnSurgeryIntersectionGraphs. The deduction of `gordon_luecke`: GeometricTopology 8.1 at the head of #7224, no longer claimed here. CGLS Theorem 2.0.1: DehnSurgeryIntersectionGraphs §4.3, cited here. Nothing else shared changed. (GeometricTopology 8.5.2, on main and at the head of #7224, still calls the filling theorem "proved in GeometricTopology, Part II"; this roadmap's disposition table names DehnSurgeryIntersectionGraphs for it.)

Source independence: changed passages only: 2 passages (the gloss of Theorem 2.0.1 in §9.1 and in the supplier contract) compared with 1 source (Boyer–Zhang, §§7 and 9), nothing shared; Culler–Gordon–Luecke–Shalen itself could not be read. No layer was added or reordered (one subsection removed), so the arrangement was not compared again; largest share Thurston's notes, as in the previous review.

Research link: Layers 3–7 and 9 prove the deformation and character-variety theory of Thurston 1979, Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Boyer–Zhang 1998 and Macasieb–Petersen–van Luijk 2011; §12.3 proves Piccirillo 2020. Basis: the README, and Thurston's notes, Boyer–Zhang and Macasieb–Petersen–van Luijk, which I read.

Scope: mainstream mathematics — three-manifold topology: Culler–Shalen, Ann. of Math. 117 (1983); Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987); Gordon–Luecke, J. Amer. Math. Soc. 2 (1989); Piccirillo, Ann. of Math. 191 (2020), venues verified through Crossref; Boyer–Zhang, Ann. of Math. 148 (1998), from its running heads. No cited work is by the pull request's author.

## Not verifiable

- Culler–Gordon–Luecke–Shalen 1987, Theorem 2.0.1 and the Cyclic Surgery Theorem (§9.1): waived; the gloss was checked as DehnSurgeryIntersectionGraphs §4.3 and Boyer–Zhang restate and use the theorem.
- Culler–Shalen 1983, Proposition 2.3.1 (the question on §5.3): waived, not read.
- The other unread texts are those the previous review lists; no changed passage rests on them.

## Source issues

- none

## For the human reviewers

- Scope: §8.4 derives the hyperbolicity of atoroidal pieces from `TauCeti.GeometrizationConjecture`, so the proof of the cyclic surgery theorem rests on geometrization, which GeometricTopology states and whose proof no roadmap plans (README lines 1249, 1718).
- Scope: GeometricTopology 8.5.2 uses the cyclic surgery theorem and says "Neither geometrization nor closed hyperbolization is a premise"; with §8.4's route that sentence no longer holds for the finished library.
- Not tested: Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Goldman's book, Thurston's norm memoir and Milnor 1966 could not be read; their locators and wording were not compared. Thurston's notes, the largest share, were read.
