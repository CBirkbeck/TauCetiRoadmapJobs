# Review of GeometricTopology (pull request #7657 at d4bfef3)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 103 changed lines since `9ba955a`. The collar construction, marked control, seam statements, subdivision examples and pinned inputs were checked. Changes are needed for the claim that every nonconstant depth gives a non-PL push, which fails on a disconnected collar base, and for the edit to `goals/GRH-items.md` outside the authorized folder. There are two small corrections and one format note, none blocking; the unavailable Rourke–Sanderson text remains for human review.

## R01 (P2) — A nonconstant depth function can still give a PL push

The obstruction asserted in README §1.6a, lines 747–750, is too strong: “which is not PL when `a` is not constant” includes locally constant depths on a disconnected base. Take the two-point boundary of an interval, with depths `0` and `1/4`. On the first component the pinned push is the identity; on the second it is `s+1/4` for `s≤0`, `1/4+s/2` for `0≤s≤1/2`, and `s` above `1/2`. These are compatible affine pieces, so the whole push is PL although the depth is nonconstant. The formulas are the three branches in `TauCeti/Geometry/Manifold/Boundary/Collar/Brown.lean`, lines 85–94.

Replace that clause with “which need not be PL for a nonconstant depth function”. Keep the example `a(x)=x/4` and the simplicial replacement: that example establishes the obstruction the route actually needs.

## R02 (P2) — The pull request changes the shared goals list outside this roadmap's scope

The change also alters scheduling data for other work. In `goals/GRH-items.md`, line 1101 adds `GeometricTopology.1.6a` to the needs of `DGFloer.1.5`; lines 1762–1772 add two GeometricTopology entries and extend another needs list. The diff against the merge base contains four added lines and two removed lines in this file. This is neither this roadmap's folder nor a supplier addition nor its fingerprint record. Restore `goals/GRH-items.md` to the base version in this pull request.

## Deferred findings

- D01 — resolved: the new fingerprint record classifies the Tau Ceti supplier unit as editorial, and the classification is read correctly.

## C01 — The description incorrectly says that the fingerprint record is absent

The description says “the pull request has no fingerprint-change record file classifying it.” The head contains `goals/fingerprint-changes/GeometricTopology-pl-boundary-pinned.toml`, with `kind = "editorial"` for `GeometricTopology.commitf98bd9c3`. Replace that clause with “the pull request records this editorial change in `goals/fingerprint-changes/GeometricTopology-pl-boundary-pinned.toml`.”

## C02 — Untouched text: Suggested.lean, line 184, restates the pinned slope-equivariance theorem

The target `slopeEquivStd_congr` asks for a theorem already proved with the same signature by `TauCeti.slopeEquivStd_congr` in `TauCeti/LowDimTopology/DehnSurgery/Slope.lean`, line 384. Its entire proof closes with `exact TauCeti.slopeEquivStd_congr g s`. In a separate pull request, keep the mathematical statement in README §5.1 and name the pinned declaration there; remove its admitted duplicate from `Suggested.lean`. This revision does not change that target.

## N01 — The ownership sentence uses “cites” where it means “needs”

In `TauCetiRoadmap/GeometricTopology/README.md`, lines 11220–11221, “which cites none of its sections” occurs in the sentence citing SurgeryTheory §1.2. “Which needs none of its sections” would express the intended dependency distinction.

## Previous findings

- R01 from the earlier collar review remains repaired: “The pinned theorem supplies the scheme and not the maps” and the vertex prescription at README lines 747–757 replace the non-PL damped push. The prism calculation below verifies the replacement.
- R02 from that review remains repaired: “Regular neighbourhoods, the uniqueness of PL collars and their existence on PL manifolds other than these realizations” are assigned to SurgeryTheory §1.2, README lines 11218–11220; its consumption is recorded at lines 11188–11190.
- C01 of the immediately preceding report is repaired by the editorial record (D01 resolved); only the description remains stale, as C01 above records.
- C02 is repaired at its cited place: the Layer 4 Dependencies now say “TypeAHeckeAlgebras Layers 1 and 2”, README line 6587.
- N01 is not repaired: “which cites none of its sections” remains; N01 above.
- The earlier seam repair remains: “restricts on the open subsets `M₁ ∖ B₁` and `M₂ ∖ B₂`”, README line 764.

## Verified sound

The review covers the added unit and changed bookkeeping, with §§1.6, 11.1, 11.1a and 11.3 as context. None of the fifteen seeded targets is changed or has a statement altered by this addition. No previously published heading or statement is removed; §1.6a is the sole added heading.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.6a compatible star atlases | interval charts `x`, `1−x` | transition `1−x`; inverse `1−x`; both affine | compatible | none |
| §1.6a boundary dimension and identification | single edge; triangulated square | boundary: two points, dimension 0; square boundary: cycle, dimension 1 | `n−1` in both cases | none |
| §1.6a interval PL atlas | `t=1/4` in the chart overlap | left coordinate `1/4`, right `3/4=1−1/4`; return `1/4` | affine transition | none |
| §1.6a product atlas | boundary of interval times interval | two disjoint intervals; dimension `0+1=1` | product model fits | none |
| §1.6a collar existence | edge `[0,1]`, second barycentric subdivision | `c(0,t)=t/4`, `c(1,t)=1−t/4`; image `[0,1/4]∪[3/4,1]` | embedding and boundary neighbourhood | none |
| §1.6a empty boundary | triangulated circle | domain `∅×[0,1]=∅`; image `∅`; required boundary `∅` | no nonemptiness assumption needed | none |
| §1.6a marked collar | square; vertical middle arc | lower/upper collars meet arc exactly above/below its two endpoints | preimage equals `∂L×[0,1]` | none |
| §1.6a dimensions of marked submanifold | `L=K`; interior vertex `k=0` | preimages: whole collar domain; empty after shrinking collar, respectively | both endpoint cases covered | none |
| §1.6a standard half pair | `n=2,k=1`; boundary-parallel arc | interior point: `E∩∂D=∅=∂E`; endpoint: `E∩∂D=E≠∅` | wrong face pair excluded | none |
| §1.6a local marked collar | `H²`, vertical `H¹` | `h((x,0),t)=(x,t)`; membership in `H¹` iff `x=0` | preimage `{0}×[0,∞)` | none |
| §1.6a partition and push depths | two nodal hats on an edge | `φ₀=1−x`, `φ₁=x`; sum `1`; sum of depths `1/4` | positive bounded translation budget | none |
| §1.6a nonconstant-depth assertion, R01 | two-point base; depths `0,1/4` | first fibre: identity; second: `s+1/4`, `1/4+s/2`, `s`; all affine pieces despite unequal depths | universal assertion false | say “need not be PL” |
| §1.6a pinned push obstruction | `a(x)=x/4` | `s'=x/4+s−xs/2`; mixed derivative `−1/2`, versus `0` for affine maps | example really fails PL | none |
| §1.6a simplicial push | ordered edge; `a(0)=0,a(1)=1/4` | lower triangle: `s'=x/4+s/2`; upper: `s'=s`; common diagonal `s=x/2` gives `s'=x/2` | PL bijection onto `x/4≤s≤1/2` | none |
| §1.6a general prism | ordered vertices; barycentric fibre segment at vertex `i` | slope `1−2aᵢ≥1/2`; fibre endpoints map from `0,1/2` to `a(x),1/2` | strictly increasing, compatible faces | none |
| §1.6a joining the three depth regions | `s=0`, `s=1/2`, `a=0` | adjoining values `a,a`; `1/2,1/2`; at zero depth function every piece is identity | PL pasting, support control | none |
| §1.6a marked-set preservation | vertical model `∂Hᵏ×ℝ` | each push leaves base `x` fixed; membership depends only on `x∈∂Hᵏ` | push and inverse preserve marked set | none |
| §1.6a first derived Check | two-triangle square | 12 first-derived triangles; all 12 touch boundary vertices; Euler characteristic `1` versus annulus `0` | first neighbourhood is entire disc | none |
| §1.6a second derived Check | barycentric subdivision twice | 72 triangles; 40 in boundary neighbourhood; inner frontier 24 edges; collar Euler characteristic `0` | annulus | none |
| §1.6a inner-frontier coordinates | the two named frontier vertices | `(1/4,1/4)`: distance `1/4`; `(7/12,1/6)`: distance `1/6` | no constant-width inset square | none |
| §1.6a chosen derived points | inset parameter `ε=1/100` | every inner-frontier vertex has boundary distance `ε`; every frontier edge lies on one inset-square side | prescribed square annulus exists | none |
| §1.6a neatness Check | bent arc meeting boundary at its midpoint | `c((0,−1),0)∈L`; `(0,−1)∉∂L` | required preimage equality fails without neatness | none |
| §1.6a seam restrictions and inclusions | two intervals glued at their right endpoints | `i₁(x)=x`, `i₂(x)=2−x`; overlap `{1}`; open pieces `[0,1)`, `(1,2]` | PL inclusions, correct restricted atlases | none |
| Added signed-cylinder supplier statement | same gluing | signed coordinate `s↦1+s`; `(−1,1)≅(0,2)`; `s=0↦1` | open seam neighbourhood | none |
| Added boundary-inclusion supplier statement | `H²` | boundary chart inclusion `x↦(x,0)`; boundary dimension `2−1=1` | linear inclusion | none |
| Added SurgeryTheory ownership and consumption | §§1.2 and supplier list on main | collars: existence and uniqueness; listed GeometricTopology inputs: `1.3,1.5,1.6,2.1,3.3,3.4,11.3` | seven inputs match | none |
| Added Hatcher locator | prisms of dimensions `0,1,2` | respectively `1,2,3` simplices; formula `n+1` | proof of Theorem 2.10, p.112 | none |
| Unchanged slope target, C02 | shear `[[1,−2],[0,1]]`; reciprocal matrix | `3↦1=3−2`; `∞↦0` under coordinate swap | agrees with pinned theorem; exact proof closes | separate correction |
| Outside scheduling change, R02 | compare goals list to base | `DGFloer.1.5` needs: 10→11; folder diff: 4 insertions, 2 deletions | outside authorized scope | restore goals file |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.6a | §1.6 | yes | yes: PL maps, inverses and gluing with supplied collars | own section |
| 1.6a | §11.1 | yes | yes: realizations, subdivision, stars and links | own section |
| 1.6a | §11.1a | yes | yes: finite polyhedral triangulations and prescribed derived points | own section |
| 1.6a | §11.3 | yes | yes: combinatorial manifolds, star atlases, half-space transport and boundary identification | own section |
| Scope and ownership | SurgeryTheory §1.2 | yes, main | yes: general PL collars and regular neighbourhoods | ownership citation, not a prerequisite |
| Downstream consumers | SurgeryTheory supplier contracts | yes, main | yes: the seven listed GeometricTopology sections | consumer direction |

- Source locators: 1 checked against accessible text, Hatcher, proof of Theorem 2.10, printed p.112; 2 Rourke–Sanderson locators remain uncertified. Seeded targets: 0 of 15 in changed or affected text.
- Pinned library files opened: 6; interval charts in Mathlib `Geometry/Manifold/Instances/Real.lean`, lines 347, 425, 489; Tau Ceti `PLGroupoid/Boundary.lean`, lines 83, 98; `PLGroupoid/Product.lean`, line 57; `Boundary/Collar/Brown.lean`, lines 78–92, 459; `Boundary/Collar/Pushout.lean`, line 261; `LowDimTopology/DehnSurgery/Slope.lean`, line 384.
- Cross-roadmap evidence: SurgeryTheory §1.2 and its seven GeometricTopology inputs resolved on main; no external supplier appears in the new unit's Needs.
- Automatic checks: the targeted build, dependency, section and supplier-gap checks passed; the outside-file check is confirmed by R02. Independent outputs: `depcheck: 157 roadmaps, 1034 edges, 0 problem(s)`; `sections: 0 finding(s) against 9ba955ae56d7 (CYCLE, UNRESOLVED and HELD block)`.
- Lean: the original file elaborates with 40 `sorry` warnings only; all 40 real theorem signatures inspected with `#check @name`. The simple tactic probes close none; the exact pinned slope lemma closes C02.
- Record and form: 11 original layers retained, 1 section added, 0 Lean declarations changed; `core = true`; 1 editorial fingerprint transition verified against main, with no changed proof obligation in that supplier unit.
- Description and overlaps: prose checked against this head; stale record claim is C01. All seven shared-folder leads considered; the description states that whichever conflicting pull request merges second rebases.
- Filed text: none found.

Headline context: the unchanged README names Markov and the knot-invariant comparisons, Mostow rigidity, Kneser–Milnor decomposition, Moise triangulation, Heegaard stabilization and pants decompositions, and the named three-manifold end theorems. The added finite PL collar and seam interfaces support the existing cut-and-glue foundation; this change adds no Lean headline declaration.

Downstream use: PL collar of a finite combinatorial manifold, 5 clauses: finite realization → §11.1; intended PL atlas and boundary → §11.3; product atlas → pinned PL product and §1.6a's interval atlas; PL embedding and boundary identity → §1.6a; neighbourhood image with derived description → §1.6a.

Downstream use: marked collar, 4 clauses: combinatorial subcomplex → §§11.1 and 11.3; boundary intersection and standard link pair → §1.6a; local marked charts → §1.6a's half-space route; global preimage equality → §1.6a's fibre-preserving pushes.

Downstream use: PL boundary gluing, 4 clauses: PL attaching homeomorphism and supplied collars → §1.6; pushout neighbourhood → pinned `IsCollar.glueHomeomorph`; restricted atlases → §1.6a; inclusion embeddings and seam intersection → §1.6a.

Overlap check: read GeometricTopologyPartII, TanglesLongKnotsAndSatellites, DehnSurgeryIntersectionGraphs, SuturedManifoldsAndTautFoliations, TopologicalManifolds, SurfacesInFourManifolds and SurgeryTheory. GeometricTopology owns the finite simplicial boundary neighbourhood and its marked PL form; SurgeryTheory §1.2 owns general regular neighbourhoods and collar uniqueness. SurfacesInFourManifolds §1.3 treats smooth marked collars; TopologicalManifolds §1.1 treats topological collars. The other closest scopes add no owner of the new PL construction.

Source independence: changed passages only; 7 passages compared with Hatcher and 5 pinned API files, with no copied nontechnical prose found. Rourke–Sanderson supplies 2 of the 3 distinct added mathematical locators, the largest share, but its text is unread. No layer is added, removed or reordered, so arrangement comparison is inapplicable.

Research link: PL boundary collars and gluing supply the PL and triangulation comparisons of §§1.6 and 11.3 and the surgery foundations of SurgeryTheory §1.2. This is the role the READMEs assign to Rourke–Sanderson (1972), Chapters 2–3.

Scope: mainstream mathematics — the collar theorem, its pair form and the gluing of PL manifolds are textbook PL topology: Rourke–Sanderson, *Introduction to Piecewise-Linear Topology*, Springer Berlin Heidelberg 1972 (book, DOI 10.1007/978-3-642-81735-9, venue verified through Crossref). The change adds no new source.

## Not verifiable

- Rourke–Sanderson, Chapter 2, Corollary 2.26, and Chapter 3, Corollary 3.17: settled as uncertified; no cached text, and the Springer book text is unavailable. Neither locator nor wording was certified.
- The largest-share source's table of contents was not inspected; this revision changes no layer arrangement.

## Source issues

- none

## For the human reviewers

- Rourke–Sanderson carries the collar statements of README §1.6a, lines 729–730. Its two locators and wording remain uncertified; the text was unavailable.
