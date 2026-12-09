# Review of DelaunayTriangulations (pull request #4857 at 897f9cb)

**Verdict:** accepted

**Summary.** Accepted: no finding. Every statement, proof route, Check and worked example was recomputed and holds, the Lean file elaborates with `sorry` as its only warning, and no statement duplicates the pinned libraries or another roadmap. There is one small correction (two list-order facts attributed to the wrong library) and one format note, neither blocking. The source the roadmap cites for all its locators (Shewchuk's lecture notes) could not be read from a place the sources service accepts, so no locator, wording or arrangement was compared with it; that, and the question of scope, are left to the human reviewers.

## C01 — The asymmetry and trichotomy of the lexicographic order are Mathlib's, not Lean core's

In the Mathlib supplier contract (line 732) the README lists "`List.Lex`, `List.Lex.asymm`, `List.Lex.trichotomous` (Lean core)". Only `List.Lex` is core. At the pin, `List.Lex.asymm` and `List.Lex.trichotomous` are instances declared in `Mathlib/Data/List/Lex.lean`, of types `[Std.Asymm r] → Std.Asymm (List.Lex r)` and `[Std.Trichotomous r] → Std.Trichotomous (List.Lex r)`; an implementer who looks for them in core finds only the differently shaped `List.lex_trichotomous` about the Boolean `lex`. Moving the two names next to `List.lt_iff_lex_lt` under `Mathlib/Data/List/Lex.lean`, and saying that they are instances, makes the contract exact. The routes of 3.3 and 3.4 use them correctly.

## N01 — The scope paragraph on the neighbouring roadmap describes its status rather than its content

"The roadmap proposal UnimodularTriangulationsAndKnudsenMumfordWaterman, not on main" (line 662) will be out of date once that roadmap is merged. Naming it as the roadmap UnimodularTriangulationsAndKnudsenMumfordWaterman, §2.2, says the same and does not age.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 0.1 triangulation | `V = ∅`, one point, three collinear points, square with centre | empty complex; `{v}`; chord `(0,0)–(2,0)` meets `{(1,0)}` outside common points; only the fan of 4 | as stated | none |
| 0.2 Delaunay, strongly Delaunay | `σ = ∅`, `{v}`, cocircular four points, plus centre | radius `−1` gives empty sphere and balls (Lean example elaborated); radius `0`; unit circle; centre at distance `0 < 1` | as stated | none |
| 0.4 locally Delaunay Check | circles `C_t` through `(0,0),(4,0)` | `(2,3)` inside iff `t > 5/6`; `(2,−3)` iff `t < −5/6`; `(3/10,1/2)` iff `t > −43/50`; `−0.86 < −0.833` | local yes, global no | none |
| 0.5 flips | faces removed and added in Lean against prose | 3 removed, 3 added, `c ≠ d`, both cards `3` in both | agree | none |
| 0.6 angle vectors | right triangle; unit square by a diagonal | double sum `π/2 + π/2`, halved `π/2`; `[π/4,π/4,π/4,π/4,π/2,π/2]` | as stated | none |
| 1.1 lifting criterion | `σ = ∅`; square diagonal; infinite dimension | constant `−1`; `L = x + y` gives `0, 2, 1, 1`; `L(1,0)+L(0,1) = 2` forced; `‖x‖²−L = ‖x−c‖²−(β+‖c‖²)` on span | both directions hold | none |
| 1.2 common face | empty sets; two triangles of the square | both sides `∅`; hulls meet in triangle `(0,0),(1,0),(1/2,1/2)` ≠ segment | strong hypothesis needed | none |
| 1.3 forced simplices | `σ = ∅`; four cocircular points; a vertex | never a face; dependent; `{v}` face | side conditions needed | none |
| 2.1 existence of triangulations | identity `(1−α)p+αx = (1−β)z+βw` | coefficients of `x'`: `(1−β)u = αλ`; `α<1` iff `u<1`; `λ = δ/(1+δ)` | route correct; cone and gluing as in Tau Ceti | none |
| 2.2 Delaunay lemma | collinear `V`; Check with five points | no triangle, diameter circles; circumcentre `(2,−3/2)`, radius `5/2`, `(2,−1)` at `1/2`; `φ = ∓3/2` | (B), (D) fail together | none |
| 2.3 flip lemma | new circle through `c, d` | `‖d−O'‖² = λ²r²`; `2⟪d−c,O−c⟫ > ‖d−c‖²` so `0<λ<1`; `‖a−O'‖ ≥ λr` | `{c,d}` locally Delaunay | none |
| 2.4 termination | `m = 0`; convex pentagon | `0 ≤ C(n,2)`; 5 triangulations, longest Lawson chains `2,1,2,0,1`, max `2 < 10` | as stated | none |
| 2.5 existence | Check of 2.2 after one flip | circumcentres `(5/4,0)` r `5/4`, `(1/4,2)` r² `65/16`; other points outside | Delaunay | none |
| 2.6 uniqueness | square; square with centre; `#V < 4`; 4 collinear | 2 Delaunay triangulations, hypothesis fails; three corners contain an opposite pair; vacuous | as stated | none |
| 3.1 flip raises smallest angle | six inequalities against six new angles; Layer 3 example | each new angle paired; old `arctan(1/2) ≈ 0.464`; new `0.927`, `1.107` | as stated | none |
| 3.2 angle vector increases | multiset argument with `k`, `j` | position `k+j`: `μ` against a value `> μ`, equal lengths | lex smaller | none |
| 3.3 maximisers are Delaunay | six cocircular points | 14 triangulations, all Delaunay, exactly 2 with the maximal vector | converse fails | none |
| 3.4 strict maximiser | unit square; collinear `V` | equal vectors, hypothesis fails; one triangulation, vacuous | as stated | none |
| Pencil computation | (ii), (iii) | `‖x−c_t‖²−r_t² = ‖x−m‖²−h²−2tσ`; `⟪a−x,b−x⟫ = α²+σ²−h²`; det `2hσ` | correct | none |
| C01 list-order contract | `#check` at the pin | both names are Mathlib instances in `Mathlib/Data/List/Lex.lean` | file misattributed | C01 |

- Source locators checked against the text: 0 of 15 sampled (see Not verifiable).
- Library declarations opened at the pins: 17 Mathlib names by `#check` (all resolve; `FiniteDimensional` hypotheses as the contract says) and 9 Tau Ceti names in `TauCeti/Analysis/Convex/SimplicialComplex/{Carrier,Cone,Glue}.lean` (`IsConeApex`, `cone`, `space_cone`, `vertices_cone`, `glue`, `mem_glue_faces`, `space_glue`, `vertices_glue`, `existsUnique_mem_intrinsicInterior`), statements as the README describes; `exists_subdivision` in `Subdivision.lean` gives no control of vertices, as the scope says.
- Duplication: no `Delaunay` or point-set triangulation declaration in pinned Mathlib or Tau Ceti; no roadmap on main or open states these objects.
- Cross-roadmap citations resolved: 0 suppliers; the one neighbouring roadmap named exists at its open head with §2.2 as described.
- Dependency check: `depcheck: 48 roadmaps, 176 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `Suggested.lean` elaborates with 15 `sorry` warnings and nothing else; no `set_option`, no sorry'd data. One-tactic probe (`simp`, `rfl`) closed none of the 15 theorems. Elaborated types compared with the README: definitions keep only the instances they use (`IsDelaunay` needs only the norm), no theorem lost a hypothesis.
- Downstream use: existence of a Delaunay triangulation (2.5), 4 clauses: Euclidean plane → `Module.finrank ℝ E = 2`; finite `V` → `Finset E`; triangulation → 0.1; all faces Delaunay → 0.2, 0.3. Uniqueness (2.6), 5 clauses: the same and genericity → 0.2 on four-point subsets. Angle optimality (3.4), 6 clauses: the same and angle vector → 0.6; lexicographic order → `List.Lex`. All three are stated in `Suggested.lean` and elaborate.
- Automatic checks: all passed.

Overlap check: read CombinatorialConvexPolytopes, UnimodularTriangulationsAndKnudsenMumfordWaterman, PlanarLinkagesAndPolygonSpaces; nothing shared (the second owns regular lattice triangulations of lattice polytopes on `Fin d → ℝ`, a different statement from 2.1, as the scope says).

Source independence: 0 passages compared with 0 sources; largest share Shewchuk's lecture notes, all 11 source locators of the layers and scope; its text and table of contents could not be read, so wording and arrangement were not compared. By the README's own reference list the layers do not follow its sections in order (Layer 1 draws on §2.3 and §2.7, Layer 2 on §2.1, §2.4, §2.5, §2.7, Layer 3 on §2.6).

Research link: the headline targets are the classical theorems of Delaunay (1934, empty spheres) and Lawson (1977, flips and the max–min angle property), as the README's references give them through Shewchuk (2012); the README declares no consumer. Rests on the README only.

## Not verifiable

- All locators into Shewchuk, *Lecture Notes on Delaunay Mesh Generation* (§2.1 Definition 26; §§2.2–2.7 Definitions 27–30, Lemmas 1, 4, 8, Theorems 2, 3, 5, 7, 9, 10, Corollaries 6, 11; §4.3 Theorem 23, Corollary 26), covering the fifteen sampled targets: the sources service found no legal copy (it could not confirm the cited address as the author's own page).
- Lawson (1977) and Delaunay (1934): cited through Shewchuk, not read by the roadmap or by this review.
- The prior formalizations named in the scope (file and declaration names in google-deepmind/formal-papers, facebookresearch/atlas-lean, Dufourd–Bertot): outside repositories, not opened.

## Source issues

- none

## For the human reviewers

- **Scope.** The only source read by the roadmap is one author's lecture notes (Shewchuk 2012); Lawson 1977 and Delaunay 1934 are cited second-hand. The README says no consumer of its statements is declared (`README.md`, "What the layers are for").
- **Licence.** The notes are cited at `people.eecs.berkeley.edu/~jrs/…`; the sources service could not classify that address as the author's page.
- **Not tested.** Shewchuk's notes carry every source locator; neither the text nor its table of contents could be read, so wording and arrangement were not checked against it.
- **Licence.** The README names prior Lean formalizations (formal-papers, Apache-2.0; atlas-lean) and says its statements are in their own shape; those repositories were not opened to compare.
