# Review of DelaunayTriangulations (pull request #4857 at 897f9cb)
**Verdict:** needs changes

**Summary.** Changes are needed on one point of generality: existence, uniqueness and the Delaunay lemma are stated only in a Euclidean plane, although the definitions, the lifting criterion and 1.2–1.3 are dimension-free and the source states all three in `E^d`; uniqueness in particular follows from 1.1 and 1.3 in every dimension. Every statement, route, Check and worked example I recomputed is correct, all locators into Shewchuk's notes hold, and `Suggested.lean` elaborates with `sorry` as its only warning. There are three small corrections and two format notes, none blocking, one question for the author, and two points for a human (the licence of the single source, and outside formalisations that were not opened).

## R01 (P2) — Existence (2.5), uniqueness (2.6) and the Delaunay lemma (2.2) are narrowed to the plane, below what the source states and below what Layer 1 already proves

A reader who needs a Delaunay triangulation of a finite set in `ℝ³` (the eight vertices of a cube, say) finds the definitions of Layer 0 and the theorems 1.1–1.3 available, but no existence and no uniqueness theorem: 2.2, 2.5 and 2.6 all assume `Module.finrank ℝ E = 2`. The Scope section says why ("this roadmap states them in the plane, where its routes are complete"), which makes the planar case a choice of route, not of mathematics. The source states the three results in `E^d`: existence through the lower faces of the lifted hull (§4.2, p. 61), the Delaunay lemma for facets (Theorem 23) and uniqueness for generic sets (Definition 39, Corollary 26).

For uniqueness the general statement costs nothing new. Let `k` be the dimension of the affine span of `V` and suppose no subset of `V` with `k + 2` points is Delaunay with respect to `V`. A face `τ` with `k + 1` points of a Delaunay triangulation is then strongly Delaunay (a further point of `V` on its empty sphere would give such a subset). For a nonempty `ρ ⊆ τ`, take `L` from the strong form of 1.1 for `τ` and an affine `h` with `h = 0` on `ρ` and `h = −1` on `τ \ ρ` (`τ` is affinely independent); `L + εh` for small `ε > 0` equals `‖·‖²` on `ρ` and is strictly below it on `V \ ρ`, so `ρ` is strongly Delaunay by 1.1. Every face lies in a face with `k + 1` points (the argument of F3, first half, in the affine span), and 1.3 finishes. For `k = 2` this is 2.6, and it replaces the pencil argument for edges.

The smallest change: state 2.6 in any real inner product space with the hypothesis above, and state existence of a Delaunay triangulation for every finite subset of a finite-dimensional real inner product space, and the Delaunay lemma for facets, as targets with their own routes (the lifting criterion 1.1 is the natural input); the planar statements, the flips and Layer 3 stay as they are, as the cases in which flips and angles are available. The first headline bullets of the Summary and the two `Suggested.lean` statements follow.

## C01 — The paragraph on UnimodularTriangulationsAndKnudsenMumfordWaterman describes it as a proposal that is not on main; it is on main

In Scope and ownership, "Neighbouring proposal" (line 662) says "The roadmap proposal UnimodularTriangulationsAndKnudsenMumfordWaterman, not on main, plans regular triangulations of a lattice polytope in `Fin d → ℝ`". That roadmap is on main; its lattice triangulations are taken for a lattice `L` in a general space (`IsLatticeTriangulation L K P`: finitely many faces, vertices in `L`, space `P`), and its §2.2 proves that every lattice polytope has a regular lattice triangulation whose vertices are exactly its lattice points. The comparison the paragraph draws stays true (a full triangulation in that sense is a triangulation of the lattice points of `P` in the sense of 0.1, and 2.1 here asks for no lattice and no regularity); only the status and the carrier are out of date. Suggested text: "UnimodularTriangulationsAndKnudsenMumfordWaterman §2.2 gives, for a lattice polytope, a regular triangulation whose vertices are its lattice points; …". The pull request's description has the same sentence ("The open roadmap … plans full regular triangulations") and would be corrected with it.

## C02 — `metadata.toml` lacks `core = true`

The file holds `topic = "math.MG"` alone. The roadmap is Euclidean and discrete geometry, which is core; without the key, workers that choose a roadmap for themselves pass it over. Add the line `core = true` after the topic.

## C03 — `List.Lex.asymm` and `List.Lex.trichotomous` are attributed to Lean core; at the pin they are Mathlib instances

The supplier contracts (line 732) list "`List.Lex`, `List.Lex.asymm`, `List.Lex.trichotomous` (Lean core)". Core has `List.Lex` and the theorems `List.lex_asymm`, `List.lex_trans`, `List.lex_irrefl`; the two names cited are the instances `Std.Asymm (List.Lex r)` and `Std.Trichotomous (List.Lex r)` of `Mathlib/Data/List/Lex.lean`, each under the same class on `r`. An implementer of 3.3 and 3.4 who looks for them in core finds nothing. Move the two names to the Mathlib file already cited beside them for `List.lt_iff_lex_lt`.

## N01 — Two locators

Section 1.1 gives no locator although its identity `‖x‖² − L(x) = ‖x − c‖² − r²` is the one of Shewchuk, Lemma 1, and the statement is the form of his Theorem 2; "(Shewchuk, Lemma 1 and Theorem 2; the affine-function form and the route are proved here)" would do. In the References, "§4.3 (Theorems 23–26)" should read "Theorems 23–25, Corollary 26" (the description has the same slip).

## N02 — Layer 0 sections

Sections 0.1–0.6 say "As in the conventions" and carry no `*Needs:*` line; a reader who lands on 0.4 from a citation finds no statement there. One sentence of definition in each section, and "*Needs:* nothing beyond Mathlib" (0.3 needs 0.1 and 0.2, 0.5 needs 0.4, 0.6 nothing), would make each citable by itself.

## Questions for the author

- The angle vector (0.6) and the lexicographic statements 3.2–3.4 cite no source: Shewchuk's Theorem 7 is the max–min form only. I believe the lexicographic form with the angle vector is in de Berg, Cheong, van Kreveld, Overmars, *Computational Geometry*, 3rd ed., Springer 2008, §9.1–9.2, but I could not open that book. Is there a refereed locator you have read that can stand at 0.6 and 3.3?

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `IsTriangulation` (Shewchuk Def. 26) | `V = ∅`; one point; 3 collinear points | empty complex: vertices `∅`, space `conv ∅ = ∅`; collinear: 3 points, 2 segments, long segment meets `{(1,0)}` outside common hull | matches source and Check 2.1 | none |
| 0.2 `IsDelaunay`, `IsStronglyDelaunay` (Defs. 28, 29) | `σ = ∅`; `σ = {v}`; 4 cocircular points; plus centre | radius 0: ball `∅`; radius −1: closed ball `∅`; `{v}`: closed ball `{v}`; centre at distance 0 < 1 | conventions and Check true | none |
| 0.4 `IsLocallyDelaunay` (Def. 30) | Check 0.4, `e = {(0,0),(4,0)}` | `φ(2,3) = 5/6`, `φ(2,−3) = −5/6`, `φ(3/10,1/2) = −43/50`; `t = 0` avoids apexes; `−43/50 < −5/6` | locally Delaunay, not Delaunay; `(3/10,1/2)` lies outside the kite (`0.5 > 0.45`), so `T` triangulates `V` | none |
| 0.5 `IsFlip` (Shewchuk §2.5, p. 32) | reflex quadrilateral; `c`, `a`, `d` collinear | `a` in interior of `conv{b,c,d}` meets face `{a}` outside common hull; `{a,c,d}` dependent | definition forces a strictly convex quadrilateral | none |
| 0.6 `cornerAngle`, `angleVector` | right triangle; unit square with a diagonal | `(π/2 + π/2)/2 = π/2`; `[π/4,π/4,π/4,π/4,π/2,π/2]` | Check true | none |
| Pencil computation (i)–(iii) | general `x = m + αu + σn` | `‖x−c_t‖² − r_t² = ‖x−m‖² − h² − 2tσ`; inner product `α²+σ²−h²`; determinant `2hσ` | all three as stated, signs included | none |
| 1.1 lifting criterion | `σ = ∅`; nonempty `σ`; infinite dimension; square diagonal | `∅`: both sides hold; `‖x‖² − L(x) = ‖x−c‖² − (β+‖c‖²)` on span; `L(1,0)+L(0,1) = 2` forced | true without dimension hypothesis; Check true | none |
| 1.2 strongly Delaunay ∩ Delaunay (Thm 9) | `σ` or `τ` empty; `σ ∩ τ = ∅`; two triangles of the square | `f ≤ 0` on `σ`, `f > 0` on `τ \ σ`, `f = 0` on `σ ∩ τ`; square: overlap triangle `(0,0),(1,0),(1/2,1/2)` | true in every dimension; strong hypothesis needed | none |
| 1.3 forced simplices (Thm 10) | 4 cocircular points; `σ = ∅` | centroid weights `1/#σ > 0` force `σ ⊆ τ`; dependent set is no face; `∅` no face | both side conditions needed | none |
| 2.1 existence of triangulations (§2.1) | `V = ∅`, one point, collinear; algebra of step (b) | `α = u/(λ+(1−λ)u) < 1 ⇔ u < 1`; coefficients of `p`, `x'`, `w` agree with `β = α(1−λ)` | route correct; `IsConeApex`, `cone`, `glue` hypotheses met as cited | none |
| 2.2 Delaunay lemma (Thm 3) | collinear `V`; Check 2.2 | `φ(2,1) = −3/2`, `φ(2,−1) = 3/2`: no `t`; circumcentre `(2,−3/2)`, radius `5/2`, `(2,−1)` at distance `1/2` | TFAE holds, walk step `t_{i−1} ≤ t_i` checked | R01 (generality) |
| 2.3 flip lemma (Lemma 4) | `λ` computation | `2⟪d−c,O−c⟫ > ‖d−c‖² > 0`; `‖d−O'‖² = λ²r²`; `‖a−O'‖ ≥ λr` | new edge locally Delaunay; complex conditions hold | none |
| 2.4 termination (Thm 5) | convex pentagon of the Check, all 5 triangulations enumerated | one Delaunay; longest Lawson sequence 2; `C(5,2) = 10`; `g_T = min(L,M)` on `Q` | bound and Check true | none |
| 2.5 existence (Cor. 6) | fewer than 3 points; collinear | no edge in two triangles, zero flips, 2.2 applies | true in the plane | R01 |
| 2.6 uniqueness (Cor. 11) | square; square with centre; collinear `V` | square: 2 Delaunay triangulations, 4-set Delaunay; with centre: no Delaunay 4-set, fan unique | true; holds in every dimension by the route in R01 | R01 |
| 3.1 flip raises smallest angle (Lemma 8) | Layer 3 example | old min `arctan(1/2) ≈ 0.4636`; new angles `0.9273`, `1.1071` | six comparisons checked with chords `ac, bc, ad, bd` | none |
| 3.2 angle vector increases | all Lawson flips of the pentagon | every flip strictly increases the sorted vector lexicographically | true; counting argument `k + j` correct | none |
| 3.3 maximisers are Delaunay (Thm 7) | six cocircular points of the examples | 14 triangulations, 14 Delaunay, 2 with maximal vector | theorem and Check true | none |
| 3.4 strict maximiser | unit square | equal vectors, hypothesis fails | true; Check true | none |
| `Suggested.lean`, 15 theorems | one tactic each (`rfl`, `simp`, `simp` with the definitions, `exact?`) on a copy | 15 of 15 not closed | no padding | none |

- Source locators checked against the text: 22 (Definitions 26–30, Lemmas 1, 4, 8, Theorems 2, 3, 5, 7, 9, 10, 23–25, Corollaries 6, 11, 26, Definition 39, §2.1, §2.5, Figure 2.8(b)); all hold (Shewchuk2012 lines 973–1355, 2137–2188). Bibliography entries [43] and [73] agree with the README's (lines 4460, 4534).
- Library declarations opened at the pins: 27 of Mathlib (all exist; two are instances of `Mathlib/Data/List/Lex.lean`, C03), 9 of Tau Ceti in `TauCeti/Analysis/Convex/SimplicialComplex/` (`Carrier.lean`, `Cone.lean`, `Glue.lean`), all with the hypotheses the README states. Neither library has a Delaunay notion or a triangulation of a finite point set.
- Cross-roadmap citations: none on any `*Needs:*` line. `| section | cites | found | states what is used? | note |` has no row: no section cites another roadmap.
- Dependency check: `depcheck: 156 roadmaps, 808 edges, 0 problem(s)`. The section check is unavailable in this checkout and was not run.
- Elaboration: `Suggested.lean` elaborates, 15 `sorry` warnings and nothing else; the 26 elaborated signatures were compared with the README (the definitions `IsDelaunay` and `IsStronglyDelaunay` use only the metric, which is harmless).
- Overlap check: read CotangentLaplacianOfPlanarTriangulations, CombinatorialConvexPolytopes, UnimodularTriangulationsAndKnudsenMumfordWaterman, DiscreteAndEuclideanGeometryDictionary, TotalCurvatureAndFaryMilnor, LatticePointEnumeration; nothing shared (the first cites this roadmap's §§0.1–0.6, 1.3, 2.2 and owns none of them; the third owns lattice triangulations, a different carrier, C01).
- Downstream use: existence 2.5, 3 clauses: finite `V` → `Finset E`; Euclidean plane → `finrank` hypothesis; Delaunay triangulation → 0.1–0.3, stated in Lean. Uniqueness 2.6, 4 clauses: plane; two Delaunay triangulations → 0.3; no Delaunay 4-subset → 0.2; equality → Mathlib `Geometry.SimplicialComplex.ext`. Strict angle optimality 3.4, 5 clauses: plane; `D` Delaunay → 0.3; `T ≠ D` triangulation → 0.1; genericity → 0.2; lexicographic order → 0.6 and `List.Lex`. All in `Suggested.lean`. The README declares no consumer; the open roadmap CotangentLaplacianOfPlanarTriangulations uses 0.1–0.6, 1.3 and 2.2 as they stand.
- Filed text: none found.

Source independence: 14 passages compared with 1 source, none shared; largest share Shewchuk2012, all 12 locators of the layers; contents compared with Shewchuk2012 chapter 2: independent (Layer 1 draws on §2.3 and §2.7, Layer 2 on §§2.1, 2.4, 2.5, 2.7, Layer 3 on §2.6; no run in the same order).

Research link: Delaunay's empty-sphere triangulations (Delaunay 1934) and Lawson's flips and max–min angle property (Lawson 1977), as Shewchuk 2012 gives them; the base of Delaunay mesh generation (Cheng–Dey–Shewchuk 2012) and of Rippa's theorem in the open roadmap CotangentLaplacianOfPlanarTriangulations. Rests on the README's sources and that roadmap's README.

Scope: mainstream mathematics — Delaunay, Izv. Akad. Nauk SSSR 1934, and Lawson, in Mathematical Software III, Academic Press 1977 (entries read in Shewchuk's bibliography); Cheng–Dey–Shewchuk, Delaunay Mesh Generation, CRC Press 2012, chapter 2 (publisher, year and chapter topics read on an author's page). The pull request's author is none of these authors.

## Filed text

Filed text: none found.

## Not verifiable

- The paragraph "Prior formalization" (google-deepmind/formal-papers, facebookresearch/atlas-lean, the Coq development of Dufourd and Bertot): the repositories and the paper were not opened, so what they contain and lack is unchecked.
- Lawson 1977 and Delaunay 1934 were not read; the README cites them as Shewchuk cites them, and no statement rests on a locator into them.
- The section check: unavailable in this checkout.

## Source issues

- **Gap** in Shewchuk2012 at §2.2, p. 27: the source says uniqueness holds if and only if no four points lie on a common empty circle, proven in §2.7; it should be that §2.7 (Corollary 11) proves only the "if" direction; affects nothing.

## For the human reviewers

- Licence: the one source read is a set of lecture notes on its author's university page, marked "Copyright 1997, 2012 Jonathan Richard Shewchuk"; the address names the author only by the initials `jrs`. No passage of it is reproduced.
- Licence: the README names outside Lean developments (PaperLib, atlas-lean) with overlapping definitions; they were not opened, so the declarations of `Suggested.lean` were not compared with them.
