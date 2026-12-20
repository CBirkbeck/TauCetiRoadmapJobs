# Review of NonintersectingPathsAndLGV (pull request #6060 at 4610b53)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 290 changed lines since `04537b0`. Accepted: no finding. The three new sections 2.3–2.5 (the grid of right and down steps, the crossing lemma with the monotone-endpoint criterion, Stanley's determinant and the count of paths avoiding a finite set) were read against Stanley's EC1 pp. 246–248 and Krattenthaler's survey pp. 52–53 at the locators given, every statement and every Check was recomputed by exact enumeration, and the thirteen new Lean declarations elaborate and none closes in one tactic. There are two small corrections and five format notes, none blocking; two points are left for the human reviewers (the cited public formalization, and Stanley's text read from the author's copy).

## C01 — The two new theorems on vertex-disjoint families are stated on the file's own copies of carriers that the pinned Tau Ceti declares

`not_isVertexDisjoint_of_monotone` and `disjointWeight_eq_det` (`Suggested.lean`, lines 143 and 151) use the roadmap-local `IsVertexDisjoint` and `disjointWeight`. At the pin, `TauCeti/Combinatorics/NonintersectingPaths/Basic.lean` declares `TauCeti.Quiver.pathMatrix`, `TauCeti.Quiver.IsVertexDisjoint` and `TauCeti.Quiver.disjointWeight`, for any finite index type. An implementer of 2.4–2.5 will prove statements about the library's constants, so the acceptance test as written is about a second constant that has to be bridged first. I checked that the two predicates agree by `Iff.rfl`, and that the statement of `disjointWeight_eq_det` elaborates unchanged with `TauCeti.Quiver.IsVertexDisjoint` and `TauCeti.Quiver.disjointWeight` once that module is imported.

Would you state the two new theorems on `TauCeti.Quiver.IsVertexDisjoint` and `TauCeti.Quiver.disjointWeight` (one more import line), or say in 2.4 and 2.5 that the carriers are those of 1.1, which that Tau Ceti file realises?

## C02 — Untouched text: README, 1.1 and the crossing step of Layer 2 do not name the Tau Ceti declarations that realise them

Section 1.1 (README lines 82–111) defines the path matrix, vertex-disjoint families and their total weight; the pinned Tau Ceti has them as `TauCeti.Quiver.pathMatrix`, `TauCeti.Quiver.IsVertexDisjoint` and `TauCeti.Quiver.disjointWeight` (`TauCeti/Combinatorics/NonintersectingPaths/Basic.lean`), with the vanishing for repeated sources or sinks that 1.1's API lists. The crossing step that opens Layer 2 (lines 201–211) is `TauCeti.LatticePath.exists_common_vertex_of_crossing` (`TauCeti/Combinatorics/LatticePath/Crossing.lean`), which the new 2.4 and the supplier contracts name but the item itself does not. A reader of those two items cannot tell that they are in the library. For a separate pull request: add a line `*In Tau Ceti:*` with these names after each statement; the statements stay.

## N01 — 2.3 counts paths with `latticePathCount`, which the README defines in 4.1

"Number of paths" in 2.3 (README line 275) uses `latticePathCount`, defined under 4.1 (line 493) and described in the Conventions; the Lean definition now stands before the Layer 2 statements with a docstring that still begins "4.1". Would you refer in 2.3 to the Conventions for it, and let the docstring say where it is first used?

## N02 — The last Check of 2.5 reports random experiments a reader cannot rerun

"at random weights" and "1500 random sets `S`" (README lines 386–387) name no instances. The Checks of 2.3 and 2.4 specify their families (all endpoints below `5`; all weakly increasing data with `n = 2`, values at most `3`), and I reproduced those. A specified family would do here too, for example all `S` of at most three points in `[0, 3]²` with `r, s ≤ 2` (6273 instances, all agree).

## N03 — The overview speaks of paths "between two points"; 2.5 states the count from `(0, r)` to `(s, 0)`

The Summary bullet on weighted lattice paths (README lines 24–25) is true for any two points by translation, but the layer states only Stanley's corner-to-corner case. "from `(0, r)` to `(s, 0)`" would match 2.5.

## N04 — Two added lines run far past the width of the rest

`Suggested.lean` line 12 (138 characters, in the module docstring) and README line 43 (144 characters) were not rewrapped after the insertion.

## N05 — Untouched text: README, the Checks of 1.2, 3.1 and 4.1 and the attributions of 2.1 and 2.2

The earlier review's two format notes stand as they were: three Checks report random experiments without naming the instances (lines 179, 444, 539), and 2.1 and 2.2 (lines 218, 244) attribute their statements to Lindström and to Gessel–Viennot without a theorem number. For a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 2.3 `finite_path_and_card` | all `u, v` with coordinates `< 5` (625 pairs), incl. `u = v`, `v` left of or above `u` | number of paths = `latticePathCount (a − b) (c − d)` on all 625; `0 = 0` when no path; `1 = 1` at `u = v` | agrees | none |
| 2.3 `finsum_path_weight`, `intervalHsymm` | same 625 pairs, symbolic weights; `(1,2) → (3,1)`; `a = b`, `c < d` | sum of weights = `h(a − b; c, d)` on all; `x₂² + x₁x₂ + x₁²` both sides; no path and `h(0; c, d) = 0`, while `hsymm` on the empty set at degree `0` is `1` | agrees; guard `d ≤ c` needed | none |
| 2.3 `exists_equiv_latticePath` | `u = (0,0)`, `v = (2,1)` (levels `0 ≤ 1`, no path); general case by reading | no path; no lattice path from `(0,0)` to `(2,−1)` since `start ≤ finish` fails; image vertices have `y ≤ 0`, so they are reflected grid points | both sides empty together; bijection sound | none |
| 2.3 weight convention | weight by column instead of height, `(1,2) → (3,1)` | every path gets `x₁x₂`; the height convention gives three distinct monomials | convention pinned by Check | none |
| 2.4 `exists_mem_vertices_of_crossing` | all `u, v, u′, v′` in `[0,3]²` with the four inequalities, all pairs of paths (8704) | common vertex in 8704 of 8704; nil paths at `(0,0)`, `(1,1)` (ends left and below): disjoint | holds; negative control separates | none |
| 2.4 route (reflection, level overlap) | signs traced; both overlap inequalities rederived | `Q`'s image starts south-east, ends north-west of `P`'s; `u′.x − u′.y ≤ v.x − v.y`, `u.x − u.y ≤ v′.x − v′.y` | matches the hypotheses of `TauCeti.LatticePath.exists_common_vertex_of_crossing` with `p`, `q` exchanged | none |
| 2.4 `not_isVertexDisjoint_of_monotone` | all weakly increasing `α, β, γ, δ`: `n = 2`, values `≤ 3`; `n = 3`, values `≤ 2`; every `σ ≠ 1` (60000 cases); `β = (0,1)`, `γ = (1,0)`, `α = (1,2)`, `δ = (0,0)` | no vertex-disjoint family in 60000 of 60000; control: exactly one disjoint family of the transposition type | holds; monotone `γ` needed | none |
| 2.5 `disjointWeight_eq_det` | same monotone data, symbolic weights (20000 cases, ties included); `α = (2,3)`, `β = (1,1)`, `γ = (2,3)`, `δ = (0,1)`; `n = 1` | total weight = determinant on all; six families, `x₃·e₂(x₀,…,x₃)` on both sides; entry = path sum | agrees | none |
| 2.5 hypothesis needed (Stanley's illustration, `δ = (1,0)`) | identity and transposition types | identity: 3 families, `x₂x₃² + x₁x₃² + x₁x₂x₃` (EC1 p. 247 gives the same); transposition: 1 family, `x₀²x₃`; determinant = difference | Check true; hypothesis needed | none |
| 1.2 as cited by 2.5 (type convention, sign) | 3000 random endpoint quadruples, `n = 2`, on the grid | `det (h(αⱼ − βᵢ; γᵢ, δⱼ))` = identity weight − transposition weight on all | rows are sources, columns sinks, as 1.1 | none |
| 2.5 `card_path_avoiding_eq_det` | all `S ⊆ [0,3]²`, `|S| ≤ 3`, `r, s ≤ 2` (6273); 3000 random `S ⊆ [0,6]²`, `r, s ≤ 4`; `S = ∅`; `(0,r) ∈ S`; `(s,0) ∈ S`; points outside the box | count = determinant on all; `r = s = 2`, `S = {(1,1)}`: `2 = 6 − 4`; `S = ∅`, `(3,2)`: `10 = C(5,3)`; endpoint in `S`: `0 = 0`; outside points: unchanged | agrees | none |
| 2.5 route for avoiding points | permutation argument reread | `σ i = p ≠ i` makes paths `i` and `p` meet at `p`; so `σ` moves at most one index, hence `σ = 1` | sound | none |
| Conventions (reflection) | `(x, y) ↦ (x, −y)` on a right and a down step | right ↦ `(1, 0)`, down ↦ `(0, 1)`; level `x − y` ↦ `x + (−y)` | agrees with `reflect`, `level` | none |
| C01 (local carriers) | `Iff.rfl` between the two `IsVertexDisjoint`; 2.5 restated on `TauCeti.Quiver.disjointWeight` | both elaborate | library carriers usable | small correction |

- Earlier review (of the pull request that added the roadmap): its C01, on the Narayana numbers in "Not treated here" (README line 616), no longer applies, since the pinned Tau Ceti now has them (`TauCeti/Combinatorics/NoncrossingPartition/Narayana.lean`); its N01 and N02 are untouched text, kept as N05; its question on Stanley's p. 247 is answered: Theorem 2.7.1 is on p. 247 of the author's copy and treats weighted lattice paths as 1.2 says.
- Source locators checked against the text: 8. StanleyEC1: (2.35)–(2.36), p. 246 (lines 12233–12242); the remark identifying `h(m; γ, δ)`, p. 247 (line 12246); the illustration, p. 247 (lines 12249–12251); Theorem 2.7.1 with its parenthetical example, p. 247 (lines 12252–12256); Example 2.7.2, p. 248 (lines 12284–12297). KrLPE: Corollary 10.13.2, p. 52 (line 3068); rows as heights of horizontal steps, p. 52 (lines 3110–3114); Theorem 10.13.3, p. 53 (line 3168).
- Library declarations opened at the pin: 12. Tau Ceti: `TauCeti.LatticePath`, `.start`, `.finish`, `.start_le_finish` (`Combinatorics/LatticePath/Basic.lean`), `TauCeti.LatticePath.max_le_min_of_crossing`, `.exists_common_vertex_of_crossing` (`Combinatorics/LatticePath/Crossing.lean`), `TauCeti.Quiver.pathMatrix`, `.IsVertexDisjoint`, `.disjointWeight` (`Combinatorics/NonintersectingPaths/Basic.lean`). Mathlib: `MvPolynomial.hsymm`, `MvPolynomial.hsymm_zero` (`RingTheory/MvPolynomial/Symmetric/Defs.lean`), `MvPolynomial.rename`.
- Cross-roadmap citations: the changed sections cite no other roadmap on a `*Needs:*` line (2.3–2.5 need only 1.1, 1.2, 2.3, 2.4, Tau Ceti and Mathlib), so there is no citation table. The new "Downstream consumers" entry was checked against SieveMethodsAndRookTheory in this pull request, whose scope hands the right-and-down paths, the crossing lemma, Theorem 2.7.1 and Example 2.7.2 to this roadmap.
- Record at the merge base: no layer or item removed, retitled or renumbered; 2.3–2.5 are appended after 2.2 with the next free ids; `latticePathCount` is moved inside `Suggested.lean`, its statement unchanged.
- Duplication by object: neither pinned library has a quiver of right and down steps, an interval form of the complete homogeneous polynomials, Stanley's determinant or a count of paths avoiding a set; no roadmap on main or open states them (searched by theorem number, by object and by the new names).
- Overlap check: read TotalNonnegativityAndBidiagonalFactorization, SymmetricFunctions, SchurWeyl, DifferentialPosets; nothing shared (the lemma of 1.2 is owned here and cited by the first; the Jacobi–Trudi identities stay with SchurWeyl and SymmetricFunctions, and the scope section says so).
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 04537b094da9 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (13 theorems). The 24 elaborated types were compared with the README statements; none lost a binder. One-tactic probe (`rfl`, `simp`, `infer_instance`, `simp` with the definitions unfolded) on all 13 theorems: none closes. Downstream use: Stanley's determinant for monotone endpoints, 4 clauses: grid and weights → 2.3; `h(m; c, d)` → 2.3 `intervalHsymm`; only the identity type → 2.4; determinant → 1.2 with 2.3.

Source independence: 7 passages compared with 2 sources, changed passages only (the statements and routes of 2.3, 2.4 and both parts of 2.5, the Check on Stanley's illustration, two docstrings), none shared beyond formulas; largest share of the added locators StanleyEC1, 5 of 8; the arrangement was not compared, since the change adds, removes or reorders no layer.

Research link: Sections 2.3–2.5 are Theorem 2.7.1 and Example 2.7.2 of Stanley (2012), the lattice-path form of the lemma of Lindström (1973) and Gessel–Viennot (1985) that Stanley uses for the Jacobi–Trudi identity; Corollary 10.13.2 of Krattenthaler (2015) is the same case. Rests on StanleyEC1 and KrLPE as read.

Scope: mainstream mathematics — the added targets are Theorem 2.7.1, (2.36) and Example 2.7.2 of Stanley, Enumerative Combinatorics 1, 2nd ed. (Cambridge University Press, 2012, as the README gives it; read in the author's copy of 15 July 2011) and Corollary 10.13.2 of Krattenthaler's chapter (arXiv:1503.05930v3, read; CRC Handbook, 2015).

## Not verifiable

- GesselViennot1985, to which 2.5 attributes the determinant in prose: resolves only to a paywalled page; the attribution was not checked.
- That the count of paths avoiding a set is absent from the whole of the cited public formalization: only the three files the *Source* lines name were read.

Automatic checks set aside as false positives: the rule that a pull request changes nothing outside its roadmap folders named one file, the record under `goals/fingerprint-changes/` that classifies this pull request's section changes; the repository's own rules require that record in the same pull request, and its two entries for this roadmap (Layer 2 strengthened by 2.3–2.5, the remaining sections editorial) agree with the diff.

## Source issues

- **Misprint** in StanleyEC1 at Example 2.7.2, p. 248 of the author's copy: the source says the set of excluded points lies in the rectangle with sides `[0, r]` and `[0, s]` in that order; it should be `[0, s] × [0, r]`, since the paths run from `(0, r)` to `(s, 0)`; affects nothing.

## For the human reviewers

- Licence: the README's new "Provenance" section and three *Source* lines point to github.com/AxiomMath/EnumerativeCombinatorics (Apache-2.0, commit 21382f1). Its three files were read: declaration names and carriers differ from `Suggested.lean` (point sequences there, quiver paths here).
- Licence: Stanley's EC1 is read and paginated from the author's copy on his MIT page; that copy's title page names no publisher, so the edition and publisher are as the README gives them.
