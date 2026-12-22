# Review of FiniteStratifications (pull request #7637 at accf2d5)
**Verdict:** needs changes

**Summary.** Changes are needed, for two reasons that are not errors of mathematics: the least-vertex map of §2.1, its continuity, its closure formula and its naturality are now stated on main by GeometricTopology §11.1b, which §2.1 restates without citing; and the branch commits four compiled Python cache files outside the roadmap folders. Every statement was recomputed and holds, `Suggested.lean` elaborates, and the one small correction of the previous review is repaired. There is one small correction (the References do not say which book is cited) and one question; the book version of Dorn–Douglas could not be read, so its new numbers are unverified, which the human reviewers should know.

## R01 (P2) — The stratified realization of §2.1 and its first two bullets are stated on main by GeometricTopology §11.1b, which §2.1 does not cite

Two roadmaps now own one object, so the same definition and the same three lemmas would be formalised twice, under two names. GeometricTopology §11.1b ("Order complexes of finite posets", paragraphs *Dual cells* and *Monotone maps*), on main since the merge base of this branch, defines the least vertex of a point of `|Δ P|` and the dual cell of `p` as the points with least vertex `p`, and asks to prove: the dual cells partition `|Δ P|` and the cell of `p` contains the vertex `p`; the union of the dual cells over a lower set is open and over an upper set closed; the closure of the dual cell of `p` is the full subcomplex on `Ici p`; and the realization of `orderComplexMap f` sends the least vertex of `x` to `f` of the least vertex. Here §2.1 (lines 161–170) defines `λ_P` as "the least element of its support" and asks to prove that it is continuous and surjective with fundamental poset `P`, that its fibre over `p` is that same set, and that `λ_Q ∘ |Δ(g)| = g ∘ λ_P`: the first is the lower-set statement, the second the closure formula (`closure λ_P⁻¹{s}` meets `λ_P⁻¹{t}` iff `t ∈ Ici s`), the third the monotone-map statement. `stratifiedRealization_realizationMap` in `Suggested.lean` is that last statement word for word. The *Needs* line of §2.1 cites GeometricTopology §11.1 only, and the scope paragraph claims "the stratified realization of a finite poset" whole.

The smallest change: in the first two bullets of §2.1 take from GeometricTopology §11.1b what it states (the fibre of `λ_P` over `p` is the dual cell of `p`; openness over lower sets; the closure formula; naturality), add `GeometricTopology §11.1b` to the *Needs* line of §2.1 and to `### From TauCetiRoadmap.GeometricTopology`, and keep as targets here what §11.1b does not state: that the fibres are connected, that `λ_P` is therefore a quotient map and a stratification with fundamental poset `P` (by §1.2), conicality and the regular-cell comparison. The Lean naturality statement would either go, or say in its docstring that it is GeometricTopology §11.1b in this roadmap's notation; the description's list of suppliers then names §11.1b too.

## R02 (P2) — The branch adds four compiled Python cache files under `.github/scripts/__pycache__/`

Merging this pull request would add to the repository `gen_goals.cpython-312.pyc`, `gen_umbrella.cpython-312.pyc`, `roadmap_ids.cpython-312.pyc` and `section_fingerprints.cpython-312.pyc` under `.github/scripts/__pycache__/`: build products of the repository's own scripts, outside both roadmap folders, which the description ("merging it adds both `TauCetiRoadmap/FiniteStratifications/` and `TauCetiRoadmap/RegularCellComplexes/`") does not mention. They are tracked at this head (`git ls-tree -r HEAD` lists all four; main has none) and were added by the commit that renumbered the Dorn–Douglas citations. Remove the four files from the branch (`git rm --cached` on that directory); nothing else outside the two folders is changed.

## C01 — The References do not say which book "book version" is, so the locators cannot be looked up

Every Dorn–Douglas locator of the README (25 citations, 36 numbered items) is now "by the numbering of the book version", and the References entry gives for that book neither publisher, series nor year: "C. Dorn and C. L. Douglas, *Framed combinatorial topology*, book version, cited by its chapter.section.item numbering". The only text of that title a reader can open freely is arXiv:2112.14700v1, which the entry says is numbered differently. The first author's page for the book lists a final version published in the AMS series Mathematical Surveys and Monographs; if that is the text cited, would you name the publisher, the series and the year in the entry (and in the description's sentence on the revision)?

## Questions for the author

- Is "Appendix C" the letter of the stratified-topology appendix in the published book? I could not read the book: the publisher's text is not open, and the draft files of it that a web search still lists on the first author's page no longer exist there. The search listing describes drafts in which that appendix is C and a later one in which it is B, which I could not confirm either way.

## Previous findings

- C01 of the previous review (the finiteness clause of the pullback bullet of §2.2 carried a locator that does not state it) — repaired: the finiteness now has its own route, "for a clopen subset `C` of `E_e ×_B B′_b′` the number of components of the fibre … that lie in `C` is locally constant, hence constant, on the connected stratum", and the locator (now Observation C.2.28) stands at the bundle clause alone. The route was recomputed (table below).

## Filed text

Filed text: none found.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.1 continuity (`continuous_toLowerSet_iff`) | upper set `U`; empty fibre; `P` finite | `cl σ⁻¹{s} ⊆ σ⁻¹(Ici s)` iff incidence ⊆ `≤`; finite union of closures inside `σ⁻¹U`; empty fibre: incidence false | holds without surjectivity | none |
| §1.1 frontier (`isOpenMap_toLowerSet_iff`) | `X = ∅`, `P` a point; `X` a point, `P` a 2-antichain; sine-curve Check | empty map open, condition vacuous; image `{a}` a lower set; `cl A ∩ B = {0}×[−1,1] ≠ B`, order `C < A < B`, `C` connected through `x = 0, |y| > 2` | iff holds; Check true | none |
| §1.1 lower sets and products | `L` lower, chain `s → u → t` with `t ∈ L`; product incidence | intermediate `u ≤ t` lies in `L`; `cl(X_s × Y_u) = cl X_s × cl Y_u`, steps `(s,u) → (t,u)` use `X_u ∩ cl X_u ≠ ∅` | restriction and product orders as stated | none |
| §1.1 Checks | cut interval; two half-open arcs | `cl(0,½) ∋ ½`, cospan; `cl[0,π) ∋ π`, `cl[π,2π) ∋ 0`: cycle | true | none |
| §1.2 quotient criterion (`isQuotientMap_toLowerSet_iff`, Lemma C.1.35) | cover `s ⋖ t`; `U = {t : s →* t}` | chain between a cover has one nontrivial step; `σ⁻¹U` closed, so `U ⊇ Ici s` | covers form and generated-order form agree | none |
| §1.2 connected refinement (`exists_connectedRefinement`) | two components `A, B` of one fibre; `X = ∅`; `[0,1] → {g < p}` | `cl A ∩ F = A`, so no incidence inside a fibre; `Q = ∅` works; `{g} < {p₀, p₁}` | antisymmetric, coarsest; Lean form true without surjectivity | none |
| §1.2 coarsenings | fibre of `h` with incidence graph in two pieces; cover `q ⋖ q′` | each piece closed in the union: disconnected; `p ≤ p′` across a cover gives one incident pair | both conditions necessary and sufficient | none |
| §2.1 `λ_P` (`isQuotientMap_stratifiedRealization`) | `P = [1]`; cospan; preimage of `Iic t` | strata `[0,1)`, `{1}`; `[a,p)`, `{p}`, `(p,b]`; preimage = union of open stars of `s ≤ t`; `cl` fibre `s` meets fibre `t` iff `s ≤ t`; fibre star-shaped at `p` | holds | R01 (owner) |
| §2.1 naturality (`stratifiedRealization_realizationMap`) | monotone `g`, chain `c` | support of image `g(c)`, `min g(c) = g(min c)` | holds, no finiteness | R01 (owner) |
| §2.1 conicality (`exists_homeomorph_openStar_prod`) | `p` minimal; support `c_< ∪ {p} ∪ c_>` | second factor a point, `λ = p`; `λ_P x = min(c_< ∪ {p})`, read off the `P_≤p` factor | holds | none |
| §2.1 regular cells (`exists_homeomorph_stratifiedRealization_of_regular`) | two cells with equal closed cells; `C = ∅` | equal closures force equal dimension and cell, so `P ≅ Fᵒᵈ`; `C = ∅` contradicts the surjectivity hypothesis with `P` nonempty | holds; least in `Fᵒᵈ` = greatest in `F` | none |
| §2.2 mapping spaces, Check | `C_id([1],[1])`, straight-line homotopy | at `1`: `1`; at `x < 1`: `(1−u)f(x) + ux < 1` | contractible | none |
| §2.2 pullback finiteness | `W` connected, trace `W″ × S`, `S` with `k` components; clopen `C` | `{w : (w, s_i) ∈ C}` clopen; count constant on `B′_b′`; `m` disjoint clopen pieces give `m ≤ k` | finitely many components | none |
| §2.2 infinite pullback Check | `T`, `B′ = T×0 ∪ ⋃Γ_k` | ball ∩ `T`: arcs of `Γ` and `J ∩` ball, each a component; preimage of `Γ` = `Γ×0 ⊔ ⋃Γ_k` | infinitely many components | none |
| §3.1 entrance paths (`IsEntrancePath.le`) | constant path; `γ(1) ∈ cl X_s` | `s ≤ s`; incidence `s → t` gives `s ≤ t` by continuity | holds | none |
| §3.1 lifting for `Entr [n]` | `m = 0`; radial extension `(1−r)·|φ|(c) + r·b(y)` | a point of stratum `φ(0)` exists; point of `S_i` with weight `> 0` plus point of `S_j`, `j ≥ i`, lies in `S_i` | extension stratified over `φ` | none |
| §3.1 exit convention | Lurie A.6.2 against the stratified simplex | Lurie: stratum by greatest nonzero index, `a₀ ≤ … ≤ a_n`; here by least support element | opposite simplicial sets | none |
| §3.2 (`exists_isEntrancePath_iff_of_regular`) | 2-cell to a vertex of the triangle and back; `U` constructible | segment in the closed ball stays in the open ball until its end; reverse excluded by `IsEntrancePath.le`; under the frontier condition incidence is transitive, so `P_U` full in `P_X` | holds | none |
| §3.3 remark | `Sing S²` with one stratum | homotopy category trivial; `π₂ ≠ 0` | not a categorical equivalence | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | RegularCellComplexes §2.1 | yes (this pull request, at this head) | yes: `h : |Δ(P)| ≃ₜ C` carries the points whose support has maximum `c` onto `openCell c` | none |
| §2.1 | AlgebraicTopologyPartII §16.1a | yes (main) | yes: open simplices satisfy the frontier condition, incidence the strict face order | none |
| §2.1 | GeometricTopology §11.1 | yes (main) | yes: closed stars as joins and cones | §11.1b, which states the least-vertex facts, is not cited (R01) |
| §3.2 | RegularCellComplexes §2.1 | yes | yes | none |

- Downstream use: the homotopy category of entrance paths of a finite regular CW complex is its fundamental poset (§3.2; Summary), 7 clauses: finite regular CW complex → Mathlib `Topology.CWComplex`, `Topology.RelCWComplex.Finite`, injectivity written; open-cell stratification → §2.1; constructible subset → §2.1; `Entr` → §3.1; homotopy category → Mathlib `SSet.hoFunctor`; nerve → Mathlib `CategoryTheory.nerve`; reconstruction → RegularCellComplexes §2.1. In Lean as the path statement; the simplicial form is named in the module docstring as not stated.
- Downstream use: the open-cell stratification is the stratified realization of the fundamental poset (§2.1), 4 clauses: `λ_P` → §2.1 (and GeometricTopology §11.1b, R01); regular complex → Mathlib; entrance order of cells → hypothesis `hσ`; homeomorphism → RegularCellComplexes §2.1. Stated in Lean.
- Source locators checked against the text: Lurie, Definition A.6.2, Remark A.6.3 and Theorem A.6.4 (printed p. 1428, Lur17HA lines 54746–54779), Theorem A.6.10 (p. 1435, lines 55031–55057): all agree. Dorn–Douglas was read in arXiv v1 only (DD21 lines 9525, 9669, 9716, 9770–9800, 9936, 10014, 10179–10238), where the statements cited are supported under the earlier numbers; the book's numbers were not checked (see below).
- Library declarations opened at the pin: `TauCeti.IsStratification`, `TauCeti.isStratification_iff_continuous` (`Topology/Stratification/CellLike.lean`), `TauCeti.FiniteStratification`, `TauCeti.AbstractSimplicialComplex.orderComplex`, `orderComplexMap`, `AbstractSimplicialComplex.openStarRealization`, `puncturedClosedStarHomeomorph`, `starToCone`, `PreAbstractSimplicialComplex.closedStarJoinHomeomorph`, `SSet.QCat.IsCategoricalEquivalence`; Mathlib `Topology.WithLowerSet`, `WithUpperSet.toDualHomeomorph`, `ContinuousMap.continuous_comp'`, `SSet.hoFunctor`, `SSet.Quasicategory`. No least-vertex map, dual cell or entrance path exists in the pinned Tau Ceti.
- Dependency check: `depcheck: 79 roadmaps, 288 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 75ec32675d5a`.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and nothing else. One-tactic probe on a copy (`rfl`, `simp`, `infer_instance`, `simp_all` with the three definitions and `TauCeti.isStratification_iff_continuous`): none of the 11 theorems closes. The 16 elaborated types were compared with the README; `IsEntrancePath` does not use the order on `P`, which loses nothing.
- Pull request text: the description agrees with the folder at this head except as R01 and R02 say; `metadata.toml` has `topic = "math.AT"`, `core = true`. Fingerprints: the roadmap is new to main; no unit changes.
- Filed text: none found.

Overlap check: read RegularCellComplexes, Trusses, AlgebraicTopologyPartII, ImplicitAtlases, GeometricTopology §11.1b; the least-vertex map and dual cells of an order complex are owned by GeometricTopology §11.1b on main and restated here (R01); the regular-cell reconstruction is owned by RegularCellComplexes §2.1 and the open-simplex frontier condition by AlgebraicTopologyPartII §16.1a, both cited; nothing shared with Trusses or ImplicitAtlases.

Source independence: 9 passages compared with 2 sources (Dorn–Douglas arXiv v1 at B.5, B.26, B.31, B.36–B.37, B.53, B.80–B.81; Lurie A.6.2, A.6.4, A.6.10), none shared; largest share Dorn–Douglas, 25 of 28 citations; contents compared with arXiv v1 Appendix B: independent (coarsenings stand in Layer 1, conicality before stratified maps). The book version's text and contents could not be read.

Research link: The layers are the stratified foundations of Dorn–Douglas, *Framed combinatorial topology* (Appendix B of the 2021 arXiv version), and the exit-path ∞-categories of Lurie, *Higher Algebra* §A.6, which describe constructible sheaves. Rests on the README's references and the two texts read.

Scope: mainstream mathematics — exit paths and constructible sheaves: Lurie, *Higher Algebra* §A.6 (author's manuscript, read); regular CW complexes: Björner, European J. Combin. 5 (1984), venue from Crossref in an earlier round; Dorn–Douglas: arXiv 2021 read, book in AMS Mathematical Surveys and Monographs per the author's page only.

## Not verifiable

- The numbers of the book version of Dorn–Douglas (Definitions C.1.5–C.1.19, Lemmas C.1.21, C.1.27, C.1.35, C.1.40, C.1.46, C.2.10, C.2.12, C.3.16, Constructions C.1.45, C.1.52, C.2.14, C.2.22, C.2.23, Definitions C.2.1, C.2.7, C.2.24, C.2.26, C.3.10, C.3.20, Observations C.2.16, C.2.28, C.3.5, C.3.26, C.3.31, Propositions C.3.8, C.3.25, 1.3.15, and the rest): the book is not open at the publisher, the first author's page no longer serves a copy, and arXiv has only v1. Each statement was checked in v1 under its earlier number; that the book carries it under the new number, and the remarks "there for locally finite posets" and "hom-spaces are topologized in compactly generated spaces", were not.
- Björner 1984 (not open): not read.

## Source issues

- none

## For the human reviewers

- Not tested: the source with the largest share of the locators, the book version of Dorn–Douglas, could not be read, so wording and arrangement were compared with arXiv:2112.14700v1 only, and no locator in the book's numbering was checked.
- The book's venue (AMS Mathematical Surveys and Monographs) is taken from the first author's page, not from the publisher; the README's References name no publisher (C01).
