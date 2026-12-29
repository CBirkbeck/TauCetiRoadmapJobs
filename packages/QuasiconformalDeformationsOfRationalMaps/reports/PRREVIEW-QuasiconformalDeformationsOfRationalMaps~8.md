# Review of QuasiconformalDeformationsOfRationalMaps (pull request #7280 at 89e4dea)
**Verdict:** accepted

**Summary.** Accepted: the folder has no changes since the accepted review of `e177323`, and no blocking finding remains. The PR description needs one small correction identifying the changed provider of the critical-point count; there are no format notes. The earlier limitation on checking McMullen's course notes remains for human reviewers.

## C01 — The description omits the changed provider of the critical-point count

The description explains the added holomorphy signature but leaves the other change to this folder unstated. In `TauCetiRoadmap/QuasiconformalDeformationsOfRationalMaps/README.md`, §4.1, lines 469–475, now obtains the critical-point count directly from Tau Ceti; the supplier contracts at lines 981–983 and 998–1000 reflect that change. Add: “In QuasiconformalDeformationsOfRationalMaps §4.1, the count of critical points now cites Tau Ceti's `TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two` directly instead of FatouComponentsOfRationalMaps §0.1; the supplier contracts follow. The mathematical statement is unchanged.”

## Previous findings

- None: the review of `e177323` had no findings, small corrections or format notes. The folder and its three supplier READMEs are unchanged since that head.

## Verified sound

| statement | instances tried | stated side | computed side | result | change |
|---|---|---|---|---|---|
| §3.2 holomorphy, described in the PR | `P=1, Q=X², μ=0, φ_t=id, z=2` | Coprime degree-two representation; holomorphic coefficients; conjugacy off poles | `p_t=1, q_t=X²`; coefficient derivatives `0`; degree `2`; denominator `4`; both conjugacy sides `1/4` | agrees | none |
| §4.1 critical-point count, C01 | `B(z)=z³` on the sphere | Total `2d−2=4`; disc count `d−1=2` | Local indices at `0,∞` are `3,3`; contributions `2+2=4`; disc contribution `2` | agrees | description only |

The rows for untouched statements stand as in the previous review, of `e177323`.

- Incremental change: 0 lines; pins unchanged. Base change: 39 insertions and 10 deletions, no heading or declaration removed, one theorem added; all outside changes belong to the named folders or fingerprint record.
- Seeded sample: no sampled passage changed; §3.2's description and signature were compared. Source locators newly checked: 0; the prior source limitations remain.
- Library declaration opened: `TauCeti.RiemannSurface.FiniteHolomorphicMap.ramificationDegree_eq_two_mul_degree_sub_two`, `TauCeti/Analysis/Complex/RiemannSurface/Differential/Canonical/Degree.lean`, lines 110–115.
- Supplier passages reopened: PlanarQuasiconformalMaps §§3.4 and 5.2, FatouComponentsOfRationalMaps §0.1; all three still provide the inputs of §3.2.
- Automatic checks at this head: all passed, including the targeted build and supplier-gap check. Fresh dependency check: `depcheck: 168 roadmaps, 1148 edges, 0 problem(s)`.
- Fresh section check: `sections: 0 finding(s) against 4d6c8b43c618 (CYCLE, UNRESOLVED and HELD block)`. Direct elaboration of `Suggested.lean`: exit 0, exactly 13 `sorry` warnings.
- Fingerprints: §3.2 editorial changes only the name identifying the existing holomorphy claim; §4.1 and supplier entry §0.1 remain classified strengthened. No unclassified transition; `metadata.toml` has `core = true`.
- Filed text: none found.

Overlap check: reread PlanarQuasiconformalMaps, FatouComponentsOfRationalMaps and ArithmeticDynamics scope statements; the ownership checked at `e177323` is unchanged. PlanarQuasiconformalMaps owns parameter dependence of the normalized solution; FatouComponentsOfRationalMaps owns the sphere/rational-function dictionary; ArithmeticDynamics owns Fatou and Julia sets; this roadmap owns deformed rational families. No new ownership claim was added.

Source independence: changed passages only; 0 roadmap passages changed and 0 new source comparisons. Largest share remains McMullen's course notes, 9 layer locators, not readable in the previous review; arrangement comparison not repeated because no layer was added, removed or reordered.

Research link: Layer 5 proves Sullivan's no-wandering-domains theorem (Sullivan 1985); Layer 4 the straightening theorem of Douady and Hubbard (1985), the basis of renormalization; §5.4 bounds Herman rings, a weak form of Shishikura (1987), Theorem 3. Rests on the README's sources and the Douady–Hubbard text read.

Scope: mainstream mathematics — the change adds no section, target or source. Sullivan, Ann. of Math. 122 (1985), and McMullen–Sullivan, Adv. Math. 135 (1998), confirmed through Crossref; Douady–Hubbard, Ann. Sci. ÉNS (4) 18 (1985), read on Numdam. No cited author is the pull request's author.

## Filed text

Filed text: none found.

## Not verifiable

- Carried from the previous review: McMullen, *Riemann Surfaces, Dynamics and Geometry*, §5.10, had no legal copy readable by the sources service; no new source passage is reviewed here.
- Carried from the previous review: McMullen–Sullivan §6 is paywalled; no new request or claim of verification.

## Source issues

- none

## For the human reviewers

- Not tested: McMullen's course notes carry the largest share of locators and had no legal copy readable by the sources service. Section 3.2 cites them; the previous review checked its statement by computation, not against that text.
