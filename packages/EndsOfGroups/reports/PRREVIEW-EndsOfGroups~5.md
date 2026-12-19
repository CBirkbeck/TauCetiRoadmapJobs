# Review of EndsOfGroups (pull request #6803 at 83f7df7)
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons of ownership and none of mathematics: every statement, Check and proof sketch was recomputed and found correct. CoarseGeometryOfGroupsDictionary, which is on main, already owns the count of ends by infinite components and the number of ends of a finitely generated group, which §§1.1, 2.1 and 2.3 state again without naming it (R01); and the needs lines take quasi-isometries, the Cayley-graph distance and the change of generators from QuasiIsometries, an open pull request, although the same roadmap on main states them (R02). There are five small corrections and no format note. The source texts could not be read legally, so no locator was checked against its text; that and one licence question are left to the human reviewers.

## R01 (P2) — §1.1 and the first item of §2.3 state again what CoarseGeometryOfGroupsDictionary §1.5, on main, already owns, and the README never names that roadmap

Two roadmaps would each prove the same theorems, and an implementer cannot tell which statement is the one to build on. CoarseGeometryOfGroupsDictionary §1.5 ("Ends of a finitely generated group") defines `e_S(G) = ENat.card ((SimpleGraph.mulCayley S).end)` and proves, for a connected locally finite graph, that the number `n(K)` of infinite components of the complement of a finite set `K` is monotone in `K`, that `ENat.card Γ.end` is the supremum of `n(K)`, and that the supremum may be taken over any family of finite sets in which every finite set is contained in a member, such as balls; it also proves `e_S(G) = 0` iff `G` is finite. These are the first three items of §1.1 (lines 73–80) and the first item of §2.3 (line 196). Its *Scope and ownership* says so in terms: "EndsOfGroups §1.1 … and §2.1 (the number of ends of a group) are 1.5", under "Those objects are owned here". The same section leaves invariance under quasi-isometry and independence of the generating set to EndsOfGroups §§1.3 and 2.2, so the rest of this roadmap is its own. A roadmap on main is the earlier owner.

The smallest change: keep the definition of `numEnds` as a supremum (it is a variant, made for every graph and in every universe, where the Dictionary's count is for connected locally finite graphs on a vertex type in `Type`; say so in one clause), and replace the proofs asked for in the first three items of §1.1 by a citation, "by CoarseGeometryOfGroupsDictionary §1.5, …", keeping only what goes beyond it. Say in §2.1 that `Group.numEnds G` is that roadmap's `e_S(G)` for `S = Set.range P.val`, and cite §1.5 for "no ends iff finite" in §2.3. Add `CoarseGeometryOfGroupsDictionary §1.5` to the needs lines of §§1.1, 2.1 and 2.3, to the Dependencies of Layers 1 and 2, to the neighbours of the summary, to *Scope and ownership* and to the supplier contracts. In `Suggested.lean`, `numEnds_eq_card_end` and `numEnds_mulCayley_eq_zero_iff` can stay as the comparison of the definition kept here with the Dictionary's, with docstrings that name §1.5.

## R02 (P2) — The needs lines of §§1.3, 2.1–2.3, 3.1, 3.2, 4.1 and 4.2 cite QuasiIsometries §§1.4, 1.5, 3.2, 3.3 and 5.1 for objects that CoarseGeometryOfGroupsDictionary §§1.2 and 1.4, on main, state

The roadmap is scheduled behind an open pull request for inputs that main already has, and its citations point at sections whose objects another roadmap owns. On main, CoarseGeometryOfGroupsDictionary §1.2 states quasi-isometries with coarse inverses, the equivalence with quasi-isometric embeddings of dense image, and that being quasi-isometric is an equivalence relation; its §1.4 states the Cayley-graph distance (`dist_cayleySimpleGraph`, declared in its `Suggested.lean`), the bi-Lipschitz change of finite generating families, and quasi-isometry of finitely generated groups. Its *Scope and ownership* lists QuasiIsometries §§1.1–1.5, 3.1–3.3 and 5.1 as these sections, "owned here". Local finiteness of the Cayley graph of a finite set, for which §2.1 leans on QuasiIsometries §3.2, is Tau Ceti's `TauCeti.fintypeNeighborSetMulCayley` (`TauCeti/Combinatorics/SimpleGraph/Cayley/Basic.lean`). All twelve cross-roadmap needs that the section check cannot resolve on main are these citations.

The smallest change: on those needs lines, in the Dependencies paragraphs, in the conventions and in the supplier contracts, write `CoarseGeometryOfGroupsDictionary §1.2` for QuasiIsometries §§1.4 and 1.5, and `CoarseGeometryOfGroupsDictionary §1.4` for QuasiIsometries §§3.2, 3.3 and 5.1, and name the Tau Ceti instance for local finiteness. Keep `QuasiIsometries §5.2` in §2.2: quasi-isometry of a subgroup of finite index and of a quotient by a finite normal subgroup is stated only there (the Dictionary has neither), and QuasiIsometries is then the one open supplier. The Dictionary's quasi-isometries carry constants `(L, C)` with `L ≥ 1`; the graph form of the conventions, with one natural number `c`, passes to it with `L = max c 1`.

## C01 — *Scope and ownership* leaves the ends of braid groups to a roadmap that does not state them

"Left to SurfaceBundlesAndMappingClassGroupsOfSpheres. That the braid groups on at least three strands have one end" (line 334): that roadmap, on main, has no statement about ends, does not cite this roadmap, and does not write the pure braid group as a semidirect product of a free group by a pure braid group. A reader who follows the pointer finds nothing. Say instead that the statement is outside this roadmap and that no roadmap states it, with what it would need (the semidirect decomposition of the pure braid group, then §§2.2 and 3.2), or state it here.

## C02 — `metadata.toml` lacks `core = true`

The topic is `math.GR` and the roadmap builds group theory and graph theory, which are core. Without the line `core = true` after the topic, workers that choose a roadmap for themselves pass it over.

## C03 — The description does not say that a roadmap on main states part of this one

"**Related work.**" names only Mathlib's `SimpleGraph.end` and `SimpleGraph.ComponentCompl`. A reader must also know that CoarseGeometryOfGroupsDictionary §1.5, on main, states the count of ends by components and the number of ends of a group, and its §§1.2 and 1.4 the quasi-isometry inputs. After R01 and R02 the text that would be right is: "CoarseGeometryOfGroupsDictionary §§1.2, 1.4 and 1.5, on main, supply quasi-isometries, the Cayley-graph distance and the count of ends by components; QuasiIsometries §5.2 supplies finite-index subgroups and finite kernels", and the sentence under "**Depends on.**" then names QuasiIsometries §5.2 alone.

## C04 — Three declarations of `Suggested.lean` compute the value of an example

`numEnds_hasse_nat`, `numEnds_hasse_int` and `numEnds_boxProd_hasse_int` give the number of ends of the ray, the line and the grid. None closes with one tactic, but none is a headline of the summary either: the line and the grid are the Cayley graphs of `numEnds_mulCayley_int` and `numEnds_mulCayley_freeAbelian`, which are stated. If they are kept as sanity checks of the definition of `numEnds`, say so in their docstrings; otherwise §1.2 of the README already carries them.

## C05 — §1.1 cites `SimpleGraph.nonempty_ends_of_infinite` as if it applied to every vertex type

"that the right-hand side is not `0` for infinite `V` is Mathlib's `SimpleGraph.nonempty_ends_of_infinite`" (lines 78–80). At the pin that lemma, in `Mathlib/Combinatorics/SimpleGraph/Ends/Properties.lean`, is stated under `variable {V : Type}` and with `[Fact G.Preconnected]`, while `numEnds_eq_card_end` is stated for `V : Type*`. Add "for a vertex type in `Type`" to the sentence, so that an implementer does not expect the lemma to apply in every universe.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 1.1 `numEnds` (definition) | finite `V`; star on `ℕ`; two disjoint rays | finite: every count `0`; star: `K = ∅` gives `1`, `K = {o}` gives `0`, sup `1`; two rays: `K = ∅` gives `2`, never more | the three Checks hold | none |
| 1.1 monotonicity, `numEnds = ENat.card G.end` | `K ⊆ L` in a locally finite connected graph; finite `V` | `C ∖ L` infinite, covered by finitely many components, one infinite; finite `V`: `0 = 0` (no ends) | true; owned on main | R01 |
| 1.2 ray, line, grid | `K = {0,…,n}`; `[−n, n]`; square of side `2n+1`; boundary of the square, `n ≥ 1` | `1`; `2`; `1`; boundary: interior `(2n−1)²` points and one infinite exterior, so two components, one infinite | true | C04 |
| 1.2 tree of degree `≥ 3`; Check on degree `4` | ball of radius `n`; one vertex; two adjacent; two at distance `2` | at least `3·2ⁿ⁻¹` infinite components; `4`; `3 + 3 = 6`; `3 + 3 + 1 = 7` | true; degree `2` gives the line, `2` | none |
| 1.3 invariance for graphs | `c = 0`; `n ↦ 2n` on `ℤ`; `ℕ → ℤ` | `c = 0` forces one vertex each; `c = 2` works, range `1`-dense; inclusion isometric, not dense, `1 ≠ 2` ends | true; path of length `≤ 2c` from a vertex farther than `2c` from `K` avoids `K` | R02 (citations) |
| 1.3 `ℝ` and `[0, ∞)` | restriction to `ℤ`, `ℕ` | graph distances `\|m − n\|`; ends `2` and `1` | true | R02 |
| 2.1 independence of the family | `ℤ` with `(1)`, `(2, 3)`, all of `ℤ` | `2`, `2`; complete graph: `1` | true for finite families; the infinite family fails, as the Check says | R01, R02 |
| 2.2 finite index, finite kernel | `ℤ ≤ D∞` of index `2`; `F₂ × ℤ/2 → F₂` | `2 = 2`; `⊤ = ⊤` | true | none |
| 2.3 Freudenthal–Hopf | trivial group with empty family; `m = 3`; three rays glued | one vertex, `0` ends, finite; `2(m − 1) = 4 > 3`; non-group graph with `3` ends | true; each of the `m − 1` components of the complement of `gK` missing `K` lies in `C` | R01 (first item) |
| 3.1 `ℤ`, `ℤⁿ`, free groups | `n = 1, 2`; `α = ∅`; rank `1` | `ℤ`: `2`; `ℤ²`: `1`; empty `α`: one vertex, a tree, `2·0` neighbours; `F₁ = ℤ`: `2`, so `n ≥ 2` needed | true | none |
| 3.2 semidirect products | `ℤ × ℤ`; `F₂ × ℤ/2`; cosets `nG`, `gN` | `1`; `⊤` (finite factor); `nG ∩ gN` is the one point `n g` | true; both factors infinite needed | none |
| 4.1 two ends iff infinite and virtually cyclic | `ℤ²`; `D∞`; finite `G`; `ℤ × ℤ/2` | `1` end, not virtually cyclic; `2`, virtually cyclic; `0`, virtually cyclic by Mathlib's instance for finite groups; kernel `ℤ/2`, image `ℤ` | true; Mathlib's "≤ 2 ends" reads as `0` or `2` | none |
| 4.2 quasi-isometric to `ℤ` | `ℤ × ℤ/2`, `D∞` | both `2` ends, infinite cyclic subgroup of index `2`; not isomorphic (one abelian) | true | R02 (citation) |
| Scope: braid groups | `P₃ = F₂ ⋊ ℤ` | both factors infinite and finitely generated, so one end by 3.2; `B₃` by 2.2 | true; the named owner states none of it | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | QuasiIsometries §1.4 | at the head of its open pull request | yes: quasi-inverses | main's Dictionary §1.2 states it: R02 |
| 1.3 | QuasiIsometries §1.5 | same | yes: `Metric.QuasiIsometric`, coarsely dense subspaces | R02 |
| 2.1 | QuasiIsometries §3.2 | same | yes: `cayleySimpleGraph`, its distance, local finiteness | Dictionary §1.4, Tau Ceti instance: R02 |
| 2.1 | QuasiIsometries §3.3 | same | yes: change of finite generating families | Dictionary §1.4: R02 |
| 2.1 | GraphSymmetryAndCayleyGraphs §3.1 | on main | yes: `connected_mulCayley_iff` | Tau Ceti has it |
| 2.2 | QuasiIsometries §3.2 | open head | yes | R02 |
| 2.2 | QuasiIsometries §5.1 | open head | yes: `Group.QuasiIsometric`, which implies finite generation | Dictionary §1.4: R02 |
| 2.2 | QuasiIsometries §5.2 | open head | yes: finite index, finite kernel | stays |
| 2.3 | QuasiIsometries §3.2 | open head | yes | R02 |
| 2.3 | GraphSymmetryAndCayleyGraphs §3.2 | on main | yes: `mulLeftIso` | Tau Ceti has it |
| 3.1 | QuasiIsometries §3.2 | open head | yes | R02 |
| 3.2 | QuasiIsometries §3.2 | open head | yes | R02 |
| 4.1 | QuasiIsometries §3.2 | open head | yes | R02 |
| 4.1 | GraphSymmetryAndCayleyGraphs §3.2 | on main | yes | |
| 4.2 | QuasiIsometries §5.1 | open head | yes | R02 |

- Source locators checked against the text: 0 of 10 sampled targets (no cited text could be read legally).
- Library declarations opened at the pin: `SimpleGraph.mulCayley` and `mulCayley_adj'` (`Mathlib/Combinatorics/SimpleGraph/Cayley.lean`), `Group.Generators`, `Group.fg_iff_nonempty_finite_generators` (`Mathlib/GroupTheory/Generators.lean`), `Group.IsVirtuallyCyclic` and its module documentation, `SimpleGraph.end`, `ComponentCompl.supp`, `nonempty_ends_of_infinite`, `ENat.card`, `FreeGroup.norm`, `SimpleGraph.LocallyFinite`, `SimpleGraph.degree`; Tau Ceti `connected_mulCayley_iff`, `mulLeftIso`, `fintypeNeighborSetMulCayley`.
- Cross-roadmap citations resolved: 15 (table above), and the consumer claims about AsymptoticDimension §4.2, ThompsonGroupF, LamplighterGroups, RightAngledArtinGroups and QuasiIsometries §§1.4, 5.4, all as the README says.
- Dependency check: `depcheck: 51 roadmaps, 174 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: 12 UNRESOLVED lines, all citations of QuasiIsometries (README lines 139, 166, 187, 208, 236, 257, 286, 301); no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.
- Elaboration of `TauCetiRoadmap/EndsOfGroups/Suggested.lean`: 17 `sorry` warnings and nothing else; the 19 elaborated signatures compared with the README, none lost a binder. One-tactic probe (`rfl`, `infer_instance`, `simp [numEnds]`) on a copy: all 17 theorems stay open.
- Nothing outside `TauCetiRoadmap/EndsOfGroups/` changes.
- Downstream use: Freudenthal–Hopf, 4 clauses: finitely generated group → Mathlib `Group.Generators` with finite index type; Cayley graph → Mathlib `SimpleGraph.mulCayley`; number of ends → §1.1; values `{0, 1, 2, ⊤}` in `ℕ∞` → Mathlib. Stated in Lean.
- Downstream use: two ends iff infinite and virtually cyclic, 5 clauses: the three above; `Infinite G` → Mathlib; `Group.IsVirtuallyCyclic` → Mathlib. Stated in Lean.
- Downstream use: quasi-isometric to `ℤ` implies virtually `ℤ`, 3 clauses: `Group.QuasiIsometric` → QuasiIsometries §5.1 (CoarseGeometryOfGroupsDictionary §1.4 on main; in neither library, as the module docstring says); subgroup of finite index → Mathlib `Subgroup.FiniteIndex`; isomorphism with `Multiplicative ℤ` → Mathlib `MulEquiv`. Not statable at the pins.

Overlap check: read CoarseGeometryOfGroupsDictionary, AsymptoticDimension, ThompsonGroupF, QuasiIsometries, HyperbolicGroups, GrowthOfGroups, LamplighterGroups, GromovHyperbolicGroups; the count of ends by components and the number of ends of a group are shared with CoarseGeometryOfGroupsDictionary §1.5, owner CoarseGeometryOfGroupsDictionary (R01); the Cayley graph of a free group as a tree is this roadmap's (AsymptoticDimension §4.2 cites §3.1); ends of trees with their topology are GromovHyperbolicGroups §4.5 and out of scope here.

Source independence: 0 passages compared with 0 sources, because none of the five cited texts could be read; largest share clayMargalit17, 12 of 16 locators; contents compared with clayMargalit17: not compared, its table of contents was not read.

Research link: the Freudenthal–Hopf theorem (Hopf 1944, Freudenthal 1945) and the two-ended case (Scott–Wall 1979, Theorem 5.12, as the README cites it) are the base of Stallings' theorem on groups with more than one end (Stallings 1971) and of quasi-isometry classification; this rests on the README's summary and scope.

Scope: mainstream mathematics — geometric group theory. Clay–Margalit (eds.), Princeton University Press 2017; Hopf, Comment. Math. Helv. 16 (1944); Freudenthal, Comment. Math. Helv. 17 (1945); Scott–Wall, LMS Lecture Note Ser. 36, Cambridge University Press 1979. Venues from the DOI resolutions (Springer, Cambridge); the texts were not read.

## Not verifiable

- clayMargalit17, Theorems 10.2–10.6, 7.6, §§7.5, 10.2, 10.5, Exercises 3 and 14–16 (all ten sampled targets): the book is not available from a legal open place; the sources service found none.
- hopf44 and freudenthal45: their DOIs resolve to a paywalled publisher.
- scottWall79, Theorem 5.12: the publisher's page is not an open copy.
- stallings71: no locator is given and no text was sought.

Automatic checks set aside as false positives: the section check's unresolved citation of QuasiIsometries §5.2, a roadmap that an open pull request adds and that the description declares as a dependency (the other eleven unresolved citations are the subject of R02).

## Source issues

- none

## For the human reviewers

- Licence: the README's references name D. Kaysin's `lean-coarse-geometry` as formalising the number of ends, its equality with the cardinality of `SimpleGraph.end` and its quasi-isometry invariance; `Suggested.lean` was not compared with that repository.
- Not tested: clayMargalit17 carries 12 of the 16 source locators and neither its text nor its table of contents could be read, so wording and arrangement were not compared with it.
