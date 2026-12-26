# Review of GeometricTopologyPartII (pull request #3784 at ae42de6)

**Verdict:** accepted

**Summary.** Accepted: the retained source supports the openness statement in §4.7, and the supplier-citation repairs introduce no new defect. All four previous small corrections are repaired, including the PR description; no findings, small corrections or format notes remain. The earlier source-access question and two points for human reviewers remain.

## Questions for the author

- Carried over: §5.3 states that the dual surface can be chosen `∂`-incompressible for every compact orientable irreducible manifold. Is torus boundary intended, as elsewhere in Layer 5? The previous review verified Hatcher's Lemma 1.11 for torus boundary, but could not read Culler–Shalen's Proposition 2.3.1 for the stated generality.

## Previous findings

- R01 — repaired: §7.1 retains `TanglesLongKnotsAndSatellites §6.4` in its needs line; that supplier still owns Riley's normal form and polynomial. The repair accepted at `f96367e` remains intact.
- C01 — repaired: the changed supplier lists now use explicit plural section signs; §8.3 names CerfTheory §5.3, and §12.3 names EquivariantKhovanovHomology §§7.4–7.5 directly.
- C02 — repaired: §4.7, lines 891–899, retains Thurston's proof of Theorem 5.8.2 and removes the off-target Boileau–Porti citation.
- C03 — repaired: the four supplier headings at lines 1883, 1889, 1897 and 1917 now end with the roadmap name, followed by separate contract paragraphs.
- C04 — repaired: the description now places DehnSurgeryIntersectionGraphs on main, assigns it the filling theorem, and assigns GeometricTopology §8.1 the deduction of the complement theorem.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §4.7 trace-map openness | One cusp, either lift sign `s = ±1`, at `u = 0` | `2s cosh(u/2) = 2s + s u²/4 + O(u⁴)`; value `2s`, second derivative `s/2 ≠ 0` | Nonconstant holomorphic germ; open despite zero first derivative | None |
| §4.7 trace-map openness | Positive lift; `u = 0.2` and `0.2i` | Traces `2.010008336111607` and `1.990008330556052`; differences from `2` have opposite signs | Real and imaginary deformations reach opposite sides of the complete trace | None |
| §4.7 product and empty cases | Two cusps; zero cusps | Two independent quadratic germs have local degree `2·2 = 4`; `ℂ⁰ → ℂ⁰` sends the sole point to itself | Product openness; empty case open | None |

The rows for untouched statements stand as in the previous review, of `f96367e`.

- Source locators read: Thurston1979, proof of Theorem 5.8.2 (lines 2642–2662), and BoileauPorti, Chapter II, Theorem 1.1 (lines 447–455); the former explicitly supplies §4.7's openness.
- Pinned library declaration opened: `AnalyticAt.eventually_constant_or_nhds_le_map_nhds`, `Mathlib/Analysis/Complex/OpenMapping.lean:118`; its nonconstant branch gives the required neighborhood-image assertion.
- Modified supplier references resolved in eight roadmaps: GeometricTopology, CharacteristicClasses, SmoothBundlesConnections, CerfTheory, GraphManifolds and DehnSurgeryIntersectionGraphs on main; TanglesLongKnotsAndSatellites §§6.1–6.4 and EquivariantKhovanovHomology §§7.4–7.5 at their supplied open heads.
- Dependency check: `depcheck: 153 roadmaps, 794 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against d6212b789d01 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`; open suppliers read at TanglesLongKnotsAndSatellites `174b3e8` and EquivariantKhovanovHomology `3948207`.
- Automatic checks all passed, including the targeted build. Independent elaboration of `Suggested.lean` succeeded with ten `sorry` warnings only; its sixteen declarations and elaborated signatures are unchanged, with no changed binders or new padding to probe.
- The 83 changed lines add no target, source or layer. The title and description, including `roadmap-summary`, agree with the head and base-to-head change; no unauthorized outside-folder change, no fingerprint transition for this folder, and `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: read GeometricTopology, TanglesLongKnotsAndSatellites, GraphManifolds and DehnSurgeryIntersectionGraphs; ownership is unchanged: Riley's polynomial belongs to TanglesLongKnotsAndSatellites §6.4, plumbed three-manifolds to GraphManifolds, the filling theorem and CGLS Theorem 2.0.1 to DehnSurgeryIntersectionGraphs, and the complement deduction to GeometricTopology §8.1. No new construction or overlapping target is added.

Source independence: changed passages only; one retained mathematical passage (§4.7) compared with Thurston1979, with no copied expression. The other edits change supplier citations and headings only. Largest locator share remains Thurston's notes, as in the previous review; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: Layers 3–7 and 9 prove the deformation and character-variety theory of Thurston 1979, Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Boyer–Zhang 1998 and Macasieb–Petersen–van Luijk 2011; §12.3 proves Piccirillo 2020. Basis: the README, and Thurston's notes, Boyer–Zhang and Macasieb–Petersen–van Luijk, which I read.

Scope: mainstream mathematics — three-manifold topology: Culler–Shalen, Ann. of Math. 117 (1983); Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987); Gordon–Luecke, J. Amer. Math. Soc. 2 (1989); Piccirillo, Ann. of Math. 191 (2020), venues verified through Crossref; Boyer–Zhang, Ann. of Math. 148 (1998), from its running heads. No cited work is by the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Culler–Shalen 1983, Proposition 2.3.1: settled as waived; the carried question on §5.3 remains unverified. No new source request.

## Source issues

- none

## For the human reviewers

- §8.4 derives hyperbolicity from `TauCeti.GeometrizationConjecture`; the cyclic surgery proof therefore rests on geometrization. GeometricTopology §8.6 states it but does not plan its proof; §8.5.2 records this dependency.
- Not tested: Culler–Shalen 1983, Culler–Gordon–Luecke–Shalen 1987, Goldman's book, Thurston's norm memoir and Milnor 1966 could not be read; their locators and wording were not compared. Thurston's notes, the largest share, were read.
