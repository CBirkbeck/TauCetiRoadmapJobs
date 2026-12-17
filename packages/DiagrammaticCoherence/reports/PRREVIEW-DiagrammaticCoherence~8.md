# Review of DiagrammaticCoherence (pull request #6630 at 69c5430)

**Verdict:** accepted

**Summary.** An incremental re-review of the 141 lines changed since `4e74d73`: accepted. Both small corrections of the previous review are repaired, and the new Layer 9 (the unframed, unoriented tangle category of EGNO Example 2.3.14, its tensor, and the forgetful functor from the framed oriented model) states nothing false on the instances computed. There are six small corrections and three format notes, none blocking; the main ones are that §9.1 fixes the endpoints where the source lets them move, uses the source's coordinates against the roadmap's own convention, and does not relate its tangles to those of GeometricTopology 4.2.8, and that §9.3 does not say which signature its source category has. The placement of Layer 9 and of §0.4 in this roadmap stays with the human reviewers.

## C01 — §9.1 places the boundary points "on `y=0`", which in this roadmap's coordinates is a height, not the plane of the page

The Conventions fix "standard oriented coordinates `(x,y,z)`, height y and projection `(x,y,z)↦(x,y)`, with larger z over" (lines 100–101). In §9.1 (lines 1349–1351) the representatives live in `ℝ²×[0,1]` with "the `p` fixed lower and `q` fixed upper points on `y=0`". That is EGNO's coordinate system, where z is the height and y the depth (EGNO Example 2.3.14, printed p. 29); read with the roadmap's convention, all `p+q` points would lie at height 0. Either write the condition in the roadmap's coordinates (points `(i,0,0)` and `(j,1,0)`, depth `z=0`, ambient `ℝ×[0,1]×ℝ`), or add a clause that §9.1 uses the source's coordinates and how they map to those of the Conventions; §9.3 compares with §7.1, which uses the roadmap's.

## C02 — §9.1 says it constructs the category of EGNO Example 2.3.14, but its representatives and isotopies are not the source's, and the comparison it asks for covers only half of the difference

In the source the inputs and outputs are any points with vanishing depth coordinate, and during an isotopy they may move along that line without meeting (EGNO Example 2.3.14, printed p. 29). §9.1 has fixed endpoints and isotopies "fixing those boundary points" (lines 1350, 1357). The two give the same Hom sets, because the space of `p` distinct ordered points on a line is contractible, but that is a statement to prove, and the comparison §9.1 requires "with the source's boundary-to-boundary/interior-to-interior presentation" (lines 1365–1366) mentions transversality and jets only. Add the moving-endpoint model to that comparison: every tangle with endpoints on the line is isotopic, through such tangles, to one with the standard endpoints, and two standard ones isotopic with moving endpoints are isotopic with fixed ones.

## C03 — The sentence of §9.2 that no constant translation gives both boundaries fails when the right-hand factor has no lower or no upper endpoints

"when `p≠q` a single constant horizontal translation cannot give both prescribed boundaries" (lines 1397–1398). For `t` the cap `2→0` and `u` the cup `0→2` one has `p=2≠0=q`, and `u` untranslated has its two upper endpoints at positions 1 and 2, as prescribed; it has no lower endpoint to place. The sentence is true exactly when `u : r→s` has `r>0` and `s>0` (then the lower shift `p` and the upper shift `q` are both forced). Add "and `r,s>0`". The Check with the cap and the identity strand (`r=s=1`, shifts 2 and 0) is correct as it stands.

## C04 — §9.3 does not say which signature its source category has, and its lifting and non-faithfulness statements depend on it

The source is "the coupon-free framed oriented tangle category of §7.1" with objects "signed boundary words" (lines 1427–1429). §7.1 builds that category for an arbitrary set of object generators and specialises to one object afterwards. With no object generator the only coupon-free tangle is the empty one, so a circle has no lift and the functor is faithful, against lines 1435–1437 and 1444–1445; with several generators a lift also needs a colour on each component, which "choosing an orientation and normal field on each component" omits. The signed words without colours suggest the one-object case is meant: say "one object generator and no coupons" in the first sentence (or, for a general nonempty set of generators, add the choice of a colour per component and send a coloured signed word to its length).

## C05 — §9.3 attributes the framing-forgetful maps on closed links to §8.2, and its *Needs:* line lists no section that has them

"Compare this functor with the framing-forgetful closed-link maps already used in §8.2" (lines 1432–1433). §8.2 does not name such a map: it passes from framed to ordinary oriented knots through the writhe correction and the zero-framing formulation. The maps are named in §1.5 ("the framing-forgetful maps", line 692), for oriented links, so the comparison also forgets orientation. The *Needs:* line (lines 1452–1453) lists §§9.1–9.2 and §7.1 only. Point the sentence at §1.5 and at §8.2's zero-framing formulation, and add both to the *Needs:* line, marked as used by this comparison only.

## C06 — §9.1 defines unoriented tangles and their isotopy without naming GeometricTopology 4.2.8, which defines relative tangles and says the tangle categories are built on its carriers

GeometricTopology 4.2.8 (Artin.T) defines a relative tangle in `D²×[0,1]`, straight in the collars, up to ambient isotopy fixed on the side wall and both faces, states its result "for framed and for unoriented relative tangles", and says that "the tangle categories and coherence theorems on its carriers belong to" this roadmap. §9.1 works in `ℝ²×[0,1]` with isotopies through embeddings fixing only the endpoints, and its *Needs:* line (lines 1384–1385) cites §§1.1–1.2 alone, so a reader cannot tell whether `Hom(n,n)` of Layer 9 contains the braid group through Artin.T. §9.1 already asks for "ambient extension comparisons" with their confinement hypotheses; name the other side: add to it the bijection between its classes and the unoriented relative tangle classes of GeometricTopology 4.2.8 (compressing the compact image into a disc cylinder, and isotopy extension), and cite that section on the *Needs:* line for this comparison.

## N01 — Exercise 2.3.15 runs over printed pp. 29–30

Part (2), the associativity isomorphism and the monoidal structure, which is what §9.2 cites it for, is on printed p. 30; write "printed pp. 29–30" in §9.2 (line 1392) and in the reference entry (line 1648).

## N02 — §9.3 carries no locator

The functor is constructed here and no cited source states it; EGNO Remark 8.10.3 (printed p. 216) is where the source relates its framed tangle category to that of Example 2.3.14, and would serve as the locator, with a clause that the functor and its properties are targets of this section.

## N03 — Layer 9 is missing from the guide to the layers, and stands first in the Lean docstring's list

"How to read the build" (lines 80–88) and the labels C0–C7 stop at Layer 8. In the module docstring of `Suggested.lean` the Layer 9 item precedes Layer 2 and begins "also need", with nothing before it for "also" to refer to; it would read better last.

## Previous findings

The previous report had no finding; its two small corrections are accounted for.

- C01 — repaired: "StableHomotopyKTheory §4.23 for the symmetric word-model comparison only" on the *Needs:* line of §0.4, in the Layer 0 Dependencies, in the boundary table and under "Exact supplier contracts" (lines 359, 377–378, 1516, 1535–1539).
- C02 — repaired: the description now says of §0.4 "functoriality and transported braiding/duals. Its symmetric comparison consumes StableHomotopyKTheory §4.23."

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §9.1 Check: no representative when `p+q` is odd | k intervals, c circles | endpoints `2k`, mapped bijectively to `p+q` points, so `p+q=2k`; (1,0): none; (1,1): one strand | True | None |
| §9.1 Checks: `T_{0,0}`, cup then cap, two identity intervals | `p=q=0`; cup `0→2`, cap `2→0`; `id₁∘id₁` | all `c≥0` occur, identity has `c=0`; glued graph: 2 arcs, 2 gluing points, one cycle, so 1 circle; path of 2 edges, so 1 interval | True | None |
| §9.1: fixed endpoints against the source's moving ones | `p=2` | ordered pairs `x₁<x₂` on a line: convex set, contractible, so the same classes; README fixes, source moves | Same Hom sets; comparison unstated | C02 |
| §9.1: coordinates | point "on `y=0`" | Conventions: height y, so `y=0` is the bottom level; EGNO: height z, `y=0` the depth plane | Clash of notation | C01 |
| §9.2: boundary order and shifts | cap⊗id (`p=2,q=0,r=s=1`); cap⊗cup (`r=0,s=2`) | lower shift 2, upper 0; no constant translation: 2≠0. cap⊗cup: translation by 0 places the two upper endpoints at 1, 2 | True for `r,s>0`; fails as worded at `r=0` | C03 |
| §9.2: unit and associator | objects `(p+r)+v`, `p+(r+v)`; object 0 | equal naturals, associator the identity strands on `p+r+v` points; `t⊗∅ = t`; circle in `Hom(0,0)` differs from `id₀=∅` by component count 1≠0 | True | None |
| §9.2 Checks: component counts | two intervals; two circles; (cup;cap)⊗∅ | 2; 2; 1 circle, 0 after erasing, so erasure violates additivity of the count | True | None |
| §9.3: functor on objects, strong monoidal | words `(+,−)`, `(+)` | lengths 2, 1; length of the concatenation 3 = 2+1, so the tensorator is an identity on objects | True | None |
| §9.3: lifts exist | arc, circle; one colour; no colour | normal bundle of an interval or circle in 3-space is trivial of rank 2, fibre minus 0 connected, so a nowhere-zero section with prescribed end values exists; with no colour, a circle has no lift | True for one generator | C04 |
| §9.3: not faithful | unknots of framing 0 and 1 | framing number is a framed-isotopy invariant, 0≠1; underlying circle the same | True (one generator) | C04 |
| §9.3: not full | source words ∅ and `(+,+)`, target cup `0→2` | an oriented arc has one endpoint leaving and one entering, so its top word is `(+,−)` or `(−,+)`, never `(+,+)`; no preimage | True | None |
| §0.4 *Needs:* (changed line) | the comparison paragraph | cites StableHomotopyKTheory §4.23, which states the word category with left-parenthesised evaluation | Agrees | None |

The rows of the previous review for the untouched statements stand as in the previous review, of `4e74d73`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §0.4 | StableHomotopyKTheory §4.23 | yes, on `main` (`TauCetiRoadmap/StableHomotopyKTheory/README.md`, heading "4.23 Independence of the group completion from strictification") | yes, as verified in the previous review; hypothesis symmetric monoidal | now on the *Needs:* line |

Layer 9 cites no other roadmap: its *Needs:* lines name §§1.1–1.2, §7.1 and §§9.1–9.2 of this README, all earlier sections (no cycle; no earlier layer cites Layer 9).

- Source locators checked against the text: 2 of 2 new ones. EGNO Example 2.3.14 at EGNO line 1857, under the running head of printed p. 29 (line 1840); Exercise 2.3.15 at line 1884, part (2) at line 1891 under the running head of p. 30 (N01). Also opened: Remark 8.10.3, line 10749, printed p. 216.
- Seeded sample: of the fifteen sampled targets, §0.4 (one changed line), §9.2 and §9.3 lie in the changed passages and were checked as above; the others are untouched.
- Cross-roadmap citations resolved: 1 (StableHomotopyKTheory §4.23, on `main`, earlier in the merge order). GeometricTopology 4.2.8 on `main` was read for C06. GrCategoriesAndCrossedModules of this pull request still cites §0.4 only.
- Record check: 9 layers at the merge base, all kept with their titles; Layer 9 is new and takes a new id; the 17 earlier numbered sections are unchanged apart from the two lines of Layer 0 that name the supplier.
- Pull request text against the head: the count of 17 earlier statements and of seven direct prerequisites of the three new targets (2+2+3) agree with the README; nothing in the description is contradicted by this folder at this head. Its last paragraph speaks of a later head and of the other folder.
- Automatic checks: all passed; one note about the bare `import Mathlib`. Elaboration of `TauCetiRoadmap/DiagrammaticCoherence/Suggested.lean`: exit 0, no warning; the file declares nothing, so there is no signature to compare and nothing to probe for padding.
- Dependency check output: `depcheck: 41 roadmaps, 147 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- No file changed outside the two folders of the pull request.

Overlap check: read KnottedSurfaceMovies, TuraevViroCentreComparison, AnnularKhovanovHomology, TanglesLongKnotsAndSatellites, GlNLinkHomologyFunctoriality (open), KhovanovHomology, Foams, GeometricTopology (main); the third list is empty. Shared: the tangle categories, owner this roadmap (GeometricTopology 4.2.8 and TanglesLongKnotsAndSatellites §1.1 both say so and build none); relative tangles and their isotopy in a disc cylinder, owner GeometricTopology 4.2.8, not cited by §9.1 (C06); tangles in a compact 3-manifold rel boundary, owner the open KnottedSurfaceMovies §1.1, which a roadmap on main does not consume; the symmetric word model, owner StableHomotopyKTheory §4.23, cited.

Source independence: changed passages only; 6 passages compared with 1 source (EGNO Example 2.3.14 and Exercise 2.3.15, lines 1857–1892), none shared (longest common run three words, "p vertical intervals"); largest share of the changed locators EGNO, 2 of 2; arrangement compared because a layer is added: Layer 9's three sections correspond to one example and one exercise of EGNO §2.3 and to nothing for §9.3, so no run of the source's sections is followed.

Research link: Layer 9 is the tangle category of Etingof–Gelaki–Nikshych–Ostrik (2015), Example 2.3.14, which their Example 8.2.4 and Remark 8.10.3 use as the braided category of tangles and compare with framed tangles, the universal ribbon category of Shum (1994) and Reshetikhin–Turaev (1990). Rests on EGNO as read and on the README's references.

Scope: mainstream mathematics — the added layer is stated in Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS 2015 (authors' final version read, carrying the AMS notice); the six rows rest on Joyal–Street, Adv. Math. 88 (1991), Freyd–Yetter and Shum, J. Pure Appl. Algebra (1992, 1994), Reshetikhin–Turaev, Commun. Math. Phys. 127 (1990), as the README lists them, not reopened here.

## Not verifiable

- The description's counts of finite endpoint-gluing controls (69, 56 and 441 cases) are in no file of the pull request and were not reproduced.
- The venues of the sources other than EGNO were not reopened in this re-review; they are as the README's references give them.

## Source issues

- **Misprint** in EGNO at Exercise 2.3.15(2), printed p. 30: the source says the unit object of the category of tangles is the empty tangle; it should be the object 0, whose identity morphism is the empty tangle; affects nothing.

## For the human reviewers

- **Scope.** §0.4 is a theorem about arbitrary monoidal categories, with no diagram or signature in it, placed in Layer 0 of a roadmap on diagrammatic coherence (`TauCetiRoadmap/DiagrammaticCoherence/README.md`, line 310) because a new roadmap of the same pull request needs it. Whether it lives here is yours to decide.
- **Scope.** Layer 9 (`TauCetiRoadmap/DiagrammaticCoherence/README.md`, line 1342) adds a tangle category with no coherence theorem attached; GeometricTopology 4.2.8 and the open TanglesLongKnotsAndSatellites name this roadmap as the home of tangle categories. Whether it belongs here or in a Part II is yours to decide.
- **Licence.** EGNO was read in the authors' final version on Etingof's own page, which carries the publisher's notice on redistribution; only locators are cited.
