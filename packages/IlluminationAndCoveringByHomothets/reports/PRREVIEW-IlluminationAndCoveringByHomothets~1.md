# Review of IlluminationAndCoveringByHomothets (pull request #3190 at f265608)

**Verdict:** accepted

**Summary.** Accepted: no statement, route or Check was found false. All eleven theorems were recomputed on degenerate instances, Levi's six-lemma route and its sector lemma were checked step by step, and every source locator stands at the stated page. There are six small corrections and no format note, none blocking. Two questions are left for the human reviewers: Layer 4 rests on an unpublished 2026 preprint, and the Lean development that accompanies that preprint was not compared with `Suggested.lean`.

## C01 — `metadata.toml` does not say that the roadmap is core

The roadmap is convex and discrete geometry (`topic = "math.MG"`), one of the core areas named under "Say whether it is core" in the repository README on main, but `TauCetiRoadmap/IlluminationAndCoveringByHomothets/metadata.toml` has the topic line only. Workers that choose a roadmap for themselves choose among the core ones, so this one would be passed over. The neighbouring `math.MG` roadmaps on main (MeanWidthAndCauchyFormulas, Isoperimetry) carry the key. Add the line `core = true` after the topic.

## C02 — The page locators are pages of the arXiv versions, and the References do not say so

Each entry of the References gives the journal first and the arXiv identifier second, while every page in the README is a page of the arXiv text: Glazyrin "p. 4" and "p. 5" (the article runs over pp. 779–793 of the journal), Bezdek and Khan "p. 1" and "p. 13" (the arXiv text has 22 pages, the published chapter 30), Martini, Richter and Spirova "p. 3". A reader holding the published version finds nothing at those pages. One sentence at the head of the References ("page numbers refer to the arXiv versions listed") is enough; the theorem, lemma and example numbers can stay.

## C03 — "Not treated" lists support and width functions, mean width and Cauchy's formulas without naming the roadmap on main that owns them

In Scope and ownership (line 654) these appear as untreated subjects with no owner. MeanWidthAndCauchyFormulas, on main, owns exactly these (its §§1.1, 1.2, 3.1 and 4.3), and its §2.1 is the criterion for the halved difference body `½(K − K)` to be a parallelepiped, the body whose gauge 4.2 uses. Naming it there, as the paragraph already does for ConvexAnalysisAndDuality and BanachSpaceTheory, lets a reader of 4.2 find the neighbouring statements. Nothing is shared: no object of this roadmap is stated there.

## C04 — The Dependencies of Layer 1 still say that 1.2 rests on Tau Ceti

Line 227 reads "1.2 rests on Mathlib and Tau Ceti", but the route of 1.2 and its `*Needs:*` line (line 183) use Mathlib only; the two Tau Ceti lemmas are used by 4.2 alone, as the supplier contracts say. The sentence would be right as "1.2 rests on Mathlib only".

## C05 — The consequence stated in 5.1 uses 2.1, which its needs do not list

After the statement, 5.1 says that `homothetyCoveringNumber L ≤ homothetyCoveringNumber K` near `K` "(`Nat.sInf_le`)" (line 571). Applying 5.1 with `m = homothetyCoveringNumber K` needs that `K` is covered by that many homothets, which is the first claim of 2.1; the `*Needs:*` line (line 594) and the Dependencies of Layer 5 name 1.2 only. Either add 2.1 (and `Nat.sInf_le`) to the needs with the words "for the consequence", or cite 2.1 in the sentence itself.

## C06 — 4.1 has a refereed statement that the README does not cite

The README gives the preprint of Aiger, Har-Peled and Žužić as the only source of 4.1, for one implication, in `ℝ³`. Glazyrin, p. 4 (arXiv version, in the paragraph on shadow boundaries before the proof of Theorem 2), states in every dimension that the shadow boundary of a body along a subspace `L` is the set of boundary points illuminated by no direction of `L`; for a line `L = ℝ ∙ w` this is the equivalence of 4.1. The author may wish to add that locator, so that both directions of 4.1 have a published statement.

## Questions for the author

- The References give Levi's title with "Parallelverschiebung"; the bibliographies of the three sources read that list the paper (Aiger–Har-Peled–Žužić, Bezdek–Khan [64], Glazyrin [20]) all print "Parallelverschiebungen". Which does the article carry? The publisher's page could not be opened without a login.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.0 definitions | `K = ∅`, `m = 0`; half-plane; parabola region; `u = 0` | `K ⊆ ∅` iff `K = ∅`; half-plane: 1 homothet; parabola: image is `y − (1−t)c₂ ≥ (x − (1−t)c₁)²/t`, misses `(x, x²)` for large x | Checks true | none |
| 1.1 criterion | `K = [0,1]`, `x = 2`, `u = −1`; interior x; `u = 0` on frontier; L-shape; `K = {0}` | x=2: illuminated, supports are `a > 0`, `f u = −a < 0`; L-shape: `f₁ ≤ 0, f₂ ≤ 0, f₁+f₂ ≥ 0` so `f = 0` | both directions hold; both Checks separate | none |
| 1.2 Boltyanski | zero space, `m = 0, 1`; segment in `ℝ²`; square; chain 2⇒1⇒3⇒2, 3⇔4 | zero space: (4) true at `m = 0`, (1) false; segment: `[0, 3/5] ∪ [2/5, 1]` covers, no illumination; identity `tz+(1−t)c = (tz+(1−t)p)+(1−t)(c−p)` | TFAE holds for `m ≥ 1`; hypotheses needed | none |
| 1.3 extreme points | zero space; empty interior; half-plane | zero space: LHS true with `U = ∅`, RHS false; empty interior: both sides false | holds with `Nontrivial E`; no interior hypothesis needed | none |
| 2.1 attained, `≥ d+1` | `d = 0`; `[a, b]`; segment in `ℝ²`; spanning `U` of card d | d=0: 1; interval: 2; segment: 2 < 3; basis case: sum of coordinate functionals is 1 on U | holds | none |
| 2.2 parallelepipeds | `ι` empty; `m = 0`; square with ratio 2/3 | empty ι: `1 ≤ m`; boxes `[1/3, 1]`, `[0, 2/3]` cover `[0,1]`; side `t < 1` holds one vertex | holds both ways | none |
| 2.3 smooth bodies | `d = 0`; `[a, b]`; square; `ℓ²` ellipsoid | 1; 2; square 4 > 3; ellipsoid: maximiser `A²y/‖Ay‖` unique, `finrank = 0`, value ≠ 1 | holds; interior hypothesis needed | none |
| 3.1 Levi | L2–L6 by hand; sector lemma for `A=(1,1,−2), B=(1,−2,1)` and `A=(1,0,−1), B=(−1,1,0)`; half-disc; hexagon | `A+B = (2,−1,−1)`; `A+2B = (−1,2,−1)`; angles: A in [150°,210°], B in [−90°,90°] of `s(f₃)`, arc contains 120° or 240°; `u₁,u₂` determinant 3 | route complete, cases (A)(B)(C) exhaustive | none |
| 4.1 directions `±w` | `w = 0`; dimension 1; segment `{0} × [−1, 1]`; unit square | w=0: both sides false on frontier; square: exactly `(0,b), (1,b)`, `0<b<1` | equivalence holds | C06 |
| 4.2 short curves | `a > b`; `lam = 0`; triangle path; square side with `lam = 1`; flat segment | a>b vacuous; path steps 1/4+1/4+1/4; `(0,1/2)+(1/16,1/16)` has sum 10/16 < 1; square needs `u₁ > 0` and `u₁ < 0` | holds; `lam < 1` and interior needed | none |
| 5.1 semicontinuity | `m = 0`; thin rectangles; constants of the route | `‖e‖ < δ + tδ < 2δ`; `s = 4δ/r ≤ (1−t)/2`, `t + s < 1`; rectangles need 4, segment 2 | holds | C05 |
| 5.2 near the cube | `d = 0, 1, 2` | d=0: point, 1 homothet; `hausdorffDist ≤ ε/2`; support at `c + y` forces `a ∥ y`; `3 < 4` at d=2 | holds | none |
| Examples of Layer 2 | octahedron, prism, square pyramid, cube with one and two corners cut | one vertex per direction: 6, 6, 5; cut cube: 7 original sign patterns absorb the 3 new vertices, 7; two cuts, 6 | values agree | none |

- Source locators checked against the text: 14, all at the stated pages (Aiger–Har-Peled–Žužić: p. 1 twice, p. 3, Proposition 2.14, Lemma 2.15(ii), Lemma 3.4, Lemma 4.1(i); Glazyrin: p. 4, p. 5, Lemma 2.1; Bezdek–Khan: p. 1, Example 4.6, Theorem 4.7; Martini–Richter–Spirova: p. 3).
- Library declarations opened at the pins: 49 (47 Mathlib, 2 Tau Ceti), every name of the `*Needs:*` lines and the contracts elaborates; `Convex.helly_theorem_compact'` in `Mathlib/Analysis/Convex/Radon.lean` asks for every subfamily of at most `finrank + 1` sets, as 4.2 supplies; `Convex.zero_mem_interior_of_symmetric` is in `TauCeti/Analysis/Convex/Topology.lean`.
- Cross-roadmap citations resolved on main: 6, none a supplier (ConvexAnalysisAndDuality 1.1, 1.2, 2.1, 3.7; BanachSpaceTheory 7.2; Isoperimetry). No `*Needs:*` line cites another roadmap, so the table `| section | cites | found | states what is used? | note |` has no row.
- Dependency check: `depcheck: 88 roadmaps, 363 edges, 0 problem(s)`; no UPWARD or CYCLE line. No change outside the roadmap folder.
- Elaboration of `TauCetiRoadmap/IlluminationAndCoveringByHomothets/Suggested.lean`: 11 `sorry` warnings and nothing else; no `set_option`, no sorry'd data; the 17 elaborated signatures agree with the README statements and none lost a binder. One-tactic probe on a scratch copy (`rfl`, `simp` with the five definitions, `infer_instance`, `trivial`): none of the 11 theorems closes. Every headline of the README is stated.
- Downstream use: Boltyanski's equivalence, 4 clauses: convex body with interior → Mathlib `ConvexBody` and the hypothesis; smaller homothets → 1.0 and `AffineMap.homothety`; translates → Mathlib pointwise actions; illumination → 1.0. Levi's theorem, 3 clauses: dimension two → `finrank`; parallelogram → Mathlib `parallelepiped`; covering number → 1.0 and 2.1.
- Filed text: none found.
- The automatic checks all passed on this head. The title and the description describe the head: a new roadmap, 11 theorems and 5 definitions, Mathlib and two Tau Ceti files as suppliers.

Overlap check: read MeanWidthAndCauchyFormulas, IntegralGeometryOfConvexBodies, BodiesOfConstantWidth (the third list is empty); nothing shared. No illumination or homothet-covering material in the pinned Mathlib or Tau Ceti, on main, or at the open heads.

Source independence: 20 passages compared with 4 sources, none shared (the routes of 1.2, 2.2, 4.1 and 4.2 read beside the proofs of Proposition 2.14 and Lemmas 2.15, 4.1 and 3.4: the same mathematics, other arguments and notation); largest share Aiger–Har-Peled–Žužić, 7 of 14 locators; contents compared with that preprint: independent (1.2 and 2.2 ↔ §2, 4.2 ↔ §3, 4.1 ↔ §4, in another order; Layers 3 and 5 and 1.1, 1.3, 2.1, 2.3 have no counterpart, nor have its §§5–6).

Research link: The Levi–Hadwiger covering conjecture and Boltyanski's illumination problem (Levi 1955, Boltyanski 1960; survey of Bezdek and Khan 2018; Glazyrin 2022). Layer 4 generalises Lemmas 3.4 and 4.1 of the Aiger–Har-Peled–Žužić 2026 preprint. Rests on the README's references and the four texts read.

Scope: mainstream mathematics — headline targets are stated in Bezdek–Khan (Springer Proc. Math. Stat. 234, 2018; arXiv journal reference) and Glazyrin (Proc. Amer. Math. Soc., DOI on arXiv), which cite Levi (Arch. Math. 1955) and Boltyanski–Martini–Soltan (Springer 1997); 4.2 rests on an arXiv preprint, with these for its notions.

## Filed text

Filed text: none found.

## Not verifiable

- Levi 1955 and Boltyanski–Martini–Soltan 1997: not read; the README cites both bibliographically, through the sources read, with no locator of its own. Their venues were taken from the bibliographies of the three sources read, not from the publisher.
- The journal data of Martini–Richter–Spirova and of Prymak: the arXiv listing of the first shows no journal reference, and the second was not opened; neither carries a target.
- The Lean development that accompanies the Aiger–Har-Peled–Žužić preprint as an ancillary file: not opened, so the description's sentence that no name or definition is taken from it was not tested.
- The section check: unavailable in this checkout, so the needs of the sections were read by hand only (no cycle; every section has its `*Needs:*` line).
- The exact enumerations quoted in the Checks of 2.2 and 3.1: recomputed by hand for the cube, octahedron, prism, pyramid and truncated cubes only; the other values agree with the theorems.

## Source issues

- none

## For the human reviewers

- **Licence.** Half of the locators (7 of 14) go to arXiv:2611.32334v2, not published, whose authors state the proof was found by an AI system; 4.2 has no other source. Its licence on arXiv was not established.
- **Licence.** The Lean development accompanying that preprint was not opened; `Suggested.lean` was not compared with it or with `facebookresearch/atlas-lean`. The description says nothing is taken from either.
