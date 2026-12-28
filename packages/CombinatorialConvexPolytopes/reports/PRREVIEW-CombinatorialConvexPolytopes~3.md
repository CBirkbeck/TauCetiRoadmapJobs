# Review of CombinatorialConvexPolytopes (pull request #4859 at d8cc149)

**Verdict:** accepted

**Summary.** Accepted: the revised Euler transport and boundary-case explanations introduce no blocking defect. The previous description correction and dated wording are repaired; one format note remains, with no small corrections. Source-access and external-code licence questions remain for human reviewers.

## N01 — The label on 2.1 still leaves the prior-formalization distinction implicit

In TauCetiRoadmap/CombinatorialConvexPolytopes/README.md, line 147, “[New.]” remains unqualified although lines 514–517 credit an external Euclidean proof. As in the preceding review's N02, “New in this transported form” would make the intended distinction clear at the target.

## Previous findings

- R01 — repaired: the previously repaired ownership issue stays repaired; §2.1 now transports RandomTessellations §1.3 through a continuous linear equivalence and the face-count bijection, rather than supplying another proof of Euler's relation.
- C01 — repaired: the description now says “It builds on EulerianPosetsAndCdIndex on main”; the obsolete dependency list is empty.
- N01 — repaired: the Scope paragraphs no longer call RandomTessellations “on main” or OrderAndChainPolytopes “an open pull request”.
- N02 — not repaired: §2.1 still ends “[New.]”; the distinction from the credited external proof remains in Prior formalization. Carried as N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §1.2 interval models | Square: lower face empty, a vertex, or the upper face itself | Interval sizes: 10, 4, 1; square, segment and empty-polytope face lattices: 10, 4, 1 | Equal; dimensions 2, 1, and empty | Empty/equal endpoints separated |
| §2.1 transport preserves exposed faces and dimension | Square under e(x,y)=(2x,y); top edge, whole square, empty face | Exposing functional y stays y; dimensions 1,2,0 on both sides; face counts (4,4,1) on both sides | Bijection; compactness supplies the supplier carrier | Transport replaces independent proof |
| §2.1 Euler relation, including ambient-dimension distinction | Point in dimension 0; segment; planar square in dimension 3; cube; empty set | 1=1; 2−1=1; 4−4+1=1; 8−12+6−1=1; empty sum 0≠1 | Nonemptiness excludes the negative control | Supplier hypotheses match |
| §3.1 empty proper face | Point P; F=∅; S=∅ | Vertex count 0; convex hull ∅; rank 0=card S; P has 0 nonempty facets | Empty case bypasses facet containment | Explicit base case |
| §3.3 rewrapped coefficient identity | Cube, f=(8,12,6,1), k=0,1,2,3 | Left and right values both (1,−3,3,−1) | Equal | Wording only |
| §3.4 first facet and restriction count | Square edges 01,12,23,30 | Restriction sizes (0,1,1,2); counts (1,2,1)=h; first intersection ∅, later intersections 1,1,2 vertices | First facet correctly exempted | Boundary case repaired |
| §3.5 rephrased binomial identity | (d,n)=(0,1),(1,2),(2,4),(4,7),(5,8), k≤d/2 | Alternating sums and binomials both (1), (1), (1,2), (1,3,6), (1,3,6) | Equal | Wording only |
| Reformatted Eulerian supplier identity | Segment face poset, rank 2, W=(1,2) | 1+2(X−1)=2X−1; −1+2X=2X−1 | Same polynomial | Formatting only |

Untouched statements stand as in the previous review, of 4eecc1c.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | RandomTessellations §1.1 | yes, README §1.1; Suggested.lean:372 | yes | Nonempty compact exposed subsets, dimension by vectorSpan |
| 2.1 | RandomTessellations §1.3 | yes, README:167 | yes | Nonempty finite hull, intrinsic dimension, alternating count 1 |
| Layer 2 Dependencies | RandomTessellations §1.1, §1.3 | yes | yes | Same two inputs, specifically assigned to 2.1 |
| Layer 2 Dependencies | EulerianPosetsAndCdIndex, Conventions (Eulerian) | yes, README:58; Suggested.lean:58 | yes | Möbius sign predicate used in 2.2 |
| Exact supplier contracts / 3.2 | EulerianPosetsAndCdIndex §2.2 | yes, Suggested.lean:70 | yes | Boolean proper lower intervals and both polynomial sums agree |

- Sources: five locators reopened in two readable texts: Gallier2008 Theorem 7.4, Corollary 7.5(2), Propositions 7.9–7.10; Pak2009 Theorem 8.1. The changed Ziegler explanations and McMullen locator remain uncertified.
- Library inputs: seven transport declarations opened at the pins: Mathlib/Topology/Algebra/Module/FiniteDimension.lean:430; Analysis/InnerProductSpace/PiL2.lean:228; Analysis/Convex/Hull.lean:163; LinearAlgebra/AffineSpace/AffineSubspace/Basic.lean:532; LinearAlgebra/Dimension/Finrank.lean:120; Analysis/Convex/Topology.lean:368; Analysis/Convex/Exposed.lean:169. Also read IsExposed at line 55 and isExposed_empty at line 72 of the latter file.
- Signatures: independently elaborated all 30 declarations with #check; all 14 theorem signatures retain their required finite-dimensional hypotheses. IsEulerian omits Fintype and BoundedOrder exactly as its supplier does; its face-lattice theorem explicitly includes them.
- Automatic checks: every worker check passed, including the targeted build and supplier-gap check; independent elaboration produced only 14 sorry warnings. No failed check was set aside.
- Dependency output: `depcheck: 170 roadmaps, 1020 edges, 0 problem(s)`. No UPWARD or CYCLE.
- Section output: `sections: 0 finding(s) against 9c0ef690386a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- Scope/change evidence: no new headline, section or source in this folder; classical geometry and enumerative combinatorics, built directly on native convex hulls and exposed sets. Cited authors and repository owners do not match brettkoonce. The description states the new supplier and transport; the outside-folder diff excludes only the two authorized folders and their record and is empty; core=true is appropriate.
- Filed text: none found.

Overlap check: read EulerianPosetsAndCdIndex, DelaunayTriangulations (#4857), RegularCellComplexes (#7635 and #7637), DiscreteAndEuclideanGeometryDictionary (#7843), UnimodularTriangulationsAndKnudsenMumfordWaterman, LatticePointEnumeration and RandomTessellations. Eulerian predicates and the poset Dehn–Sommerville identity belong to EulerianPosetsAndCdIndex; the Euclidean Euler relation belongs to RandomTessellations §1.3, with transport here. Abstract shellability belongs to RegularCellComplexes; this roadmap's changed passage concerns geometric polytope shellings. The dictionary assigns its polygon extension to this roadmap's subject. No new duplicate ownership arises from the changed passages.

Source independence: changed passages only; three source-dependent passages (§§3.3–3.5) compared with two readable sources, with no copied exposition identified; the transport and its Scope/contract descriptions were compared with the pinned library and supplier definitions. Largest share: ZieglerDiscGeoI, 11 of 21 explicit keyed citation sites before References; its text and contents remain unread. No layer was added, removed or reordered, so arrangement was not re-reviewed.

Research link: 3.6 is McMullen's upper bound theorem (McMullen 1970), proved through line shellings (Bruggesser–Mani 1971); 2.2 supplies polytope face lattices to the Eulerian-poset theory (Stanley, Bayer–Billera, Bayer–Klapper) of EulerianPosetsAndCdIndex. Rests on the README's references and Gallier §7.4.

Scope: mainstream mathematics — classical polytope theory: Ziegler, Springer GTM 152 (1995), covers the central theory; McMullen, Mathematika 17 (1970), the upper bound theorem; Bruggesser–Mani, Math. Scand. 29 (1971), shellability. Venues verified through [Springer metadata](https://link.springer.com/book/10.1007/978-1-4613-8431-1), [Cambridge](https://www.cambridge.org/core/journals/mathematika/volume/542A8225AA64FF78FBA87FED40A2DA5A), and the [journal record](https://journals.msp.org/mscand/article/view/2310).

## Not verifiable

- ZieglerDiscGeoI: the previously unavailable FU Berlin notes were not read; changed uses of Theorem 2.43, Corollary 2.45, Lemma 2.41 and Definition 3.77 remain uncertified.
- BruggesserMani1971 and McMullen1970: publication records verified, full texts not read; the preceding source-access limitations remain.
- External Lean repository claims and licence compatibility in Prior formalization were not independently checked; no external declaration was added by this diff.

## Source issues

- **Misprint** in Gallier2008 at the proof of Corollary 7.5(2), printed p. 119: the source says the supporting facets are partitioned according to whether they contain the exterior point x; it should be according to whether they contain the vertex v; affects the proof.
- **Error** in Gallier2008 at Proposition 7.9, printed p. 130: the source says all sampled moment-curve points are vertices for n>d; it should require d≥2 or n=d+1 for that conclusion; affects nothing. The roadmap already supplies this restriction; d=1 with parameters 0,1,2 has only two vertices.

## For the human reviewers

- Not tested: Ziegler's preliminary lecture notes carry 11 of 21 explicit citation sites; their wording and arrangement remain unchecked, including the changed interval and shelling explanations.
- Licence/access: the earlier source-service classification questions concern the FU Berlin notes and Bruggesser–Mani's journals.msp.org copy; the latter's journal landing page is verified here, but the full text was not read.
- Licence: README Scope, “Relation to PaperLib”, lines 531–540, says faceRank and IsShelling coincide in content with google-deepmind/formal-papers definitions (Apache-2.0); that repository was not read.
