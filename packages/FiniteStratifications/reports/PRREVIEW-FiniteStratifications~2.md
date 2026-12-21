# Review of FiniteStratifications (pull request #7637 at 9f47ead)
**Verdict:** needs changes

**Summary.** Needs changes, for one finding: the definition of a stratumwise locally trivial bundle in §2.2, read as written, excludes a connected double cover of the circle, which the cited Definition B.64 of Dorn–Douglas includes. The five findings of the previous review are all repaired at this head, and every Lean statement and every locator of the seven sampled sections was checked and holds. There are two small corrections and three format notes, none blocking, and one question on attribution for the human reviewers.

## R01 (P2) — The definition of a stratumwise locally trivial bundle in §2.2 is not the object of the cited Definition B.64: a connected double cover of the circle fails it

An implementer who formalises the second bullet of §2.2 (lines 220–224) as written gets a notion that ordinary fibre bundles with connected total space and disconnected fibre do not satisfy, although the *Needs* line points at Mathlib's `FiberBundle` and the source says every fibre bundle is an example.

The text asks for "a homeomorphism `p⁻¹(W) ≃ₜ W × F` over `W` carrying the strata of `E` to the products of `W` with the strata of `F`". Take `E = B = S¹`, each with one stratum, and `p` the connected double cover. Over a small arc `W`, `p⁻¹(W) ≅ W × F` forces `F` to be two points, and strata are connected in this roadmap, so `F` has two strata. The trace of the single stratum of `E` on `p⁻¹(W)` is all of `W × F`, which is not `W × F_c` for a stratum `F_c`. So `p` is not stratumwise locally trivial as written. The same happens whenever `W` is disconnected, since `W × F_c` is then not connected. Dorn–Douglas compare `U_x × h`, with `U_x` stratified by its connected components, with the *restricted* stratification of `p⁻¹(U_x)`, whose strata are the connected components of the traces (Terminology B.51 and Definition B.64; DD21 lines 9926–9928 and 10058–10063), and remark after B.64 that every fibre bundle is a stratified bundle (DD21 line 10064).

Smallest change: replace the last clause by "carrying the connected components of the traces `E_e ∩ p⁻¹(W)` of the strata of `E` onto the products of the connected components of `W` with the strata of `F`". The triangle Check of §2.2 is unaffected.

## C01 — The pullback bullet of §2.2 does not say which stratification the pullback carries

Line 224 says "Pullbacks along stratified maps are stratumwise locally trivial". The space `E ×_B B′` has no stratification until one is named, and Dorn–Douglas warn that a pullback of finite stratifications need not be finite (Example B.67, p. 249). Say that its strata are the connected components of the sets `E_e ×_B B′_b′` (the connected refinement of §1.2 of the map to the product poset), and that for a bundle with finitely stratified fibres there are finitely many: over a connected stratum `B′_b′` the number of fibre components met by a clopen subset is locally constant, so at most as many clopen pieces as the fibre has components.

## C02 — §§3.2–3.3 are stated for open constructible subsets only, while the cited Corollary B.81 covers every constructible subset

Dorn–Douglas's regular cell stratifications are all constructible substratifications of a regular cell complex (Definition 4.42, DD21 line 6521), and B.81 is stated for them. The wider statement costs nothing here: a stratified simplex with vertices in a union `U` of open cells takes values only in the strata of its vertices, so `Entr U` is the full simplicial subset of `Entr X` on the points of `U`, and under the frontier condition the entrance order of `U` is the restriction of that of `X`. Would you state §§3.2–3.3 for every constructible subset, or say in one clause why only the open ones are wanted? (Remark B.74, which the conical-charts bullet cites, is likewise for all constructible substratifications.)

## N01 — Treumann and Björner are in the References but cited at no claim

Dorn–Douglas prove Proposition 1.206(1) and (3) by reference to Björner §3, so the regular-cells bullet of §2.1 could carry "(proof: Björner 1984, §3)"; say what Treumann is cited for or drop the entry.

## N02 — The *Needs* lines of §§3.2 and 3.3 omit sections their routes use

§3.2's route uses "the open cone of §2.1" and §3.3's "the conical charts of §2.2", but the lines list only §3.1 and §3.2. They are reached transitively; listing §2.1 and §2.2 would match the routes.

## N03 — "the cone on a realization and the join laws" on the §2.1 *Needs* line names no declaration

The pin has `AbstractSimplicialComplex.closedStarJoinHomeomorph` (`Realization/Star/Join.lean`), `starToCone` (`Realization/Star/Cone.lean`) and `AbstractSimplicialComplex.coneContraction` (`Realization/Cone.lean`); naming the ones meant lets a reader find them.

## The previous review's findings at this head

- R01 (`isOpenMap_toLowerSet_iff` false): repaired. The statement now assumes `hP : ∀ s t, s ≤ t ↔ Relation.ReflTransGen (ClosureMeets σ) s t`; the two-point counterexample no longer satisfies the hypothesis (see the table).
- R02 (cut interval not an open constructible subset): repaired. The §2.1 Check now computes "strata `[a, p)`, `{p}` and `(p, b]`"; the §3.2 Check and the Worked examples use "the closed interval subdivided at its midpoint (three vertices, two edges)".
- R03 (§3.3 Check's justification): repaired. The Check stands in §3.1: "By the last bullet, `Entr [n] ⟶ nerve [n]` is a trivial fibration", with "This case is not one of §3.3".
- R04 (no locators): repaired. 22 claims cite Dorn–Douglas and 3 cite *Higher Algebra*; all were read at their locators.
- R05 (two absent headlines): repaired. `exists_homeomorph_classifying_of_regular` and `classifying_realizationMap` are stated, and conicality is stated as `exists_homeomorph_openStar_prod`.
- C01–C07 and N01–N03: all applied (wording of the universal property; `Q` pinned to the entrance order; the one-step statement removed; the triangle restratified; "unions of open stars"; §16.1a cited; currying by the equation `τ ∘ F = φ ∘ σ ∘ pr₂`; namespaces; "§1.2"; the cover condition on `h` written out).

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| §1.1 continuity; `continuous_toLowerSet_iff` | upper set `U`; empty fibre; cut interval | cl of fibre over `s∈U` meets fibre `t` ⇒ `s≤t` ⇒ `t∈U`: preimage closed; cut: a→p, b→p only | iff holds both ways, no surjectivity needed | none |
| §1.1 frontier; `isOpenMap_toLowerSet_iff` | `Bool` discrete, `id`, `false<true`; sin(1/x) parts | Bool: generated order is equality ≠ `≤`, `hP` fails; sin: cl A ∩ B = {0}×[−1,1] ≠ B, image of ball at (0,2) misses A | holds; ⇐ uses `≤ ⊆` generated, ⇒ uses incidence `⊆ ≤` | none |
| §1.1 sin(1/x) Check | complement `C` of `A ∪ B` | above/below regions joined through (0,±3) and x<0: connected; cl C = ℝ², so C→A, C→B, A→B, none back | order `C<A<B` | none |
| §1.1 lower set, products | chain into `t∈L`; `(s,u)→(t,v)` | intermediate indices `≤t` lie in `L`; cl(X_s×Y_u) meets X_t×Y_v ⇔ s→t and u→v (→ reflexive) | restriction and product order | none |
| `isStratification_toDual` | pin: `IsStratification σ := ∀ s, IsClosed (σ⁻¹ Iic s)` | `Iic` in `Pᵒᵈ` = `Ici` in `P`, closed; fibre = open `σ⁻¹Iic s` ∩ closed `σ⁻¹Ici s` | holds | none |
| §1.2 quotient ⇔ covers; `isQuotientMap_toLowerSet_iff` | cover `s⋖t`; `X=∅` | chain `s→u₁→…→t` has all `uᵢ∈{s,t}`: one step is `s→t`; empty: both sides true | holds (B.26) | none |
| §1.2 refinement; `exists_connectedRefinement` | `[0,1]→{g<p}`; two components of one fibre; `X=∅` | `{g}<{p₀,p₁}`; components closed in fibre: no arrow inside a fibre, so cycles collapse; `Q=Empty` works | holds; `Q : Type` suffices (finite) | none |
| §1.2 coarsenings | fibre `F` of monotone `h`; cover `q⋖q′` | `F` convex: →-connected ⇔ comparability-connected; `p≤p′` over a cover has one step crossing fibres | holds (B.27, B.55) | none |
| §2.1 `classifying`, `isQuotientMap_classifying` | `P=[1]`; cospan `a,b<p` | `[1]`: `[v₀,v₁)`, `{v₁}`; cospan: `[a,p)`,`{p}`,`(p,b]`; preimage of upper `U` is `|Δ(U)|`, closed | holds | none |
| `classifying_realizationMap` | `g:[1]→[0]`; infinite `P` | support `{0,1}↦{0}`, min 0 = g(0); positive weights: no cancellation in `mapDomain` | holds without finiteness | none |
| §2.1 conicality; `exists_homeomorph_openStar_prod` | `a<p<b` at `p`; `p` minimal | star(p) ≅ C°{b}×C°{a}: cone point ↦ p, else a; `Iic p={p}`: second factor a point, value p | holds (B.75) | none |
| §2.1 regular cells; `exists_homeomorph_classifying_of_regular` | subdivided interval; `x,y` in one cell; `σx=σy` across cells | max in `F` = min in `Fᵒᵈ` = cell; `hσ` both ways ⇒ equal closed cells ⇒ one cell: `P` ≅ cells, finite | holds; `[Finite P]` implied | none |
| §2.1 Checks: triangle, bigon | 7 faces; 2+2+1 cells | dual of nonempty subsets of 3; 2-cell < both edges < both vertices | true | none |
| §2.2 bundle definition | connected double cover of `S¹`, one stratum each | trace of stratum on `p⁻¹(W)` = `W×{0,1}`, two strata of `F`: not `W×F_c` | not the object of B.64 | R01 |
| §2.2 pullback bullet | pullback over connected stratum, fibre with `k` components | clopen count locally constant ⇒ ≤ `k` pieces; stratification unnamed | true once named | C01 |
| §2.2 mapping spaces, Checks | `C_id([1],[1])`; triangle | `(1−s)f(x)+sx<1` for `x<1`; over `(0,1]`: `(x,y)↦(x,y/x)` trivialises | hold; `Homeomorph.curry` needs `Z`, `X` locally compact | none |
| §3.1 `IsEntrancePath.le` | `σ⁻¹(Iic σy)` open at `γ(1)` | contains `γ(t)`, `t<1`: `σx ≤ σy` | holds, any poset | none |
| §3.1 lifting property | `m=0`; `m≥1`, cone from interior `c` | `(1−t)F(c)+t f(b)`: coordinates `<φ(0)` vanish, coordinate `φ(0)` positive for `t<1` | holds: trivial fibration | none |
| §3.1 exit convention | Lurie A.6.2 under `i↦n−i` | last-support with `a₀≤…≤aₙ` in `A` ↔ least-support, monotone into `Aᵒᵈ` | `Entr = (Sing^A)ᵒᵖ` over `nerve Pᵒᵈ` opposite | none |
| §3.2; `exists_isEntrancePath_iff_of_regular` | triangle, 2-cell to vertex; reverse | ⇐ straight segment in closed ball, interior stays open; ⇒ `y∈` closed cell, frontier a subcomplex (regular) | holds; `hreg` used in ⇒ only | none |
| §§3.2–3.3 for `U` | `U` open; `U` = 2-cell plus one vertex | simplex with vertices in `U` stays in strata of vertices: `Entr U` full in `Entr X` | holds for every constructible `U` | C02 |
| §3.3 statement and S² remark | HA A.6.10; `Sing S²→Δ[0]` | mapping spaces contractible or empty; `π₁=0`, `π₂=ℤ` | holds | none |
| headline: stratifications = connected quotients | circle onto `{g<p}` | `g` = circle minus point, connected; cover realised | holds (B.31) | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §2.1 | RegularCellComplexes §2.1 | yes (this pull request) | yes: `h : |Δ(P)| ≃ₜ C` carries points with support maximum `c` onto `openCell c` | none |
| §2.1 | AlgebraicTopologyPartII §16.1a | yes (main) | yes: open simplices satisfy the frontier condition, incidence the strict face order | none |
| §2.1 | GeometricTopology §11.1 | yes (main) | yes for the closed star as a join and the vertex star as a cone; the product of cones on a join is §2.1's own step | N03 |
| §3.2 | RegularCellComplexes §2.1 | yes | yes | none |

- Downstream use: §3.3 categorical equivalence, 6 clauses: finite regular complex → Mathlib `Topology.CWComplex` with injective characteristic maps; open-cell strata and `U` → §2.1; `P_U` → §1.1 lower-set bullet; `Entr U` and its map to the nerve → §3.1 (a construction with proof obligations, so no Lean carrier; the docstring says so); `Quasicategory` → Mathlib; `IsCategoricalEquivalence` → Tau Ceti.
- Downstream use: §2.1 regular-cell comparison, 4 clauses: complex → Mathlib; `classifying` → this file; homeomorphism → RegularCellComplexes §2.1; `σ ∘ e = classifying` → `exists_homeomorph_classifying_of_regular`.
- Downstream use: §1.2 stratifications as connected quotients, 3 clauses: `WithLowerSet`, `IsQuotientMap` → Mathlib; connected fibres and acyclicity → `IsFiniteConnectedStratification`; the equivalence → `isQuotientMap_toLowerSet_iff`.
- Source locators checked against the text, with printed pages read from the running heads: Dorn–Douglas Defs. B.5, B.6, B.8, B.10, B.17, B.44, B.64, B.78; Lemmas B.19, B.22, B.26, B.31, B.37, B.53, B.55, B.80; Constructions B.36, B.43, B.57; Observations B.32, B.59, B.63, B.68, B.77; Remarks B.27, B.74; Terminology B.60, B.62; Props. B.75, B.76, 1.206; Cor. B.81; Def. 4.42. *Higher Algebra* Def. A.6.2, Remark A.6.3, Thms A.6.4, A.6.10, Prop. A.6.8. All agree.
- Library declarations opened at the pins: Tau Ceti `IsStratification`, `isStratification_iff_continuous` (`Topology/Stratification/CellLike.lean`), `FiniteStratification` (`Topology/Stratification/Finite.lean`), `orderComplex`, `orderComplexMap`, `SimplicialMap.realizationMap`, `openStarRealization`, `closedStarJoinHomeomorph`, `coneContraction`, `SSet.QCat.IsCategoricalEquivalence.of_rlp_monomorphisms`; Mathlib `WithUpperSet.toDualHomeomorph`, `Topology.IsLowerSet`, `ContinuousMap.continuous_comp'`, `Homeomorph.curry`, `ContinuousEval`, `SSet.hoFunctor`, `SSet.Quasicategory`, `IsConnected.union`.
- Duplication: Tau Ceti's stratification files hold no incidence order, quotient characterisation, classifying stratification or entrance path; no roadmap on main or open states one.
- Dependency check: `depcheck: 63 roadmaps, 225 edges, 0 problem(s)`, no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 1871f3adfe78`. Citation-sign check: 0 problems. The worker's automatic checks all passed.
- Elaboration: `Suggested.lean` elaborates with 11 `sorry` warnings and nothing else. The elaborated types of all 16 declarations were compared with the README; `IsEntrancePath` drops an unused `[PartialOrder P]`, harmless. One-tactic probe (`rfl`, `simp`, `simp` with the definitions unfolded) on all 11 theorems: none closes.
- The pull request's title and description agree with the head; no change outside the two roadmap folders it names. `metadata.toml`: `topic = "math.AT"`, `core = true`, correct.

Overlap check: read RegularCellComplexes, Trusses, AlgebraicTopologyPartII, ImplicitAtlases; the regular-cell reconstruction is owned by RegularCellComplexes §2.1 and the open-simplex frontier condition by AlgebraicTopologyPartII §16.1a, both cited here; nothing else shared.

Source independence: 34 passages compared with 2 sources (Dorn–Douglas, *Higher Algebra* §A.6), none shared; largest share Dorn–Douglas, 22 of 25 locators; contents compared with Dorn–Douglas Appendix B (B.1–B.3): independent (Layer 1 takes B.53, B.55, B.62 out of B.2; §2.1 joins B.43 with B.75 of B.3; the order is forced by §2.1 → §§1.1–1.2, §2.2 → §2.1, §3.1 → §§2.1–2.2).

Research link: The layers are the stratified foundations of Dorn–Douglas, *Framed combinatorial topology* (2021, Appendix B), and of the exit-path ∞-categories of Lurie, *Higher Algebra* §A.6, which describe constructible sheaves (MacPherson; Treumann 2009, Theorem 1.2). Rests on the README's references and the texts read.

Scope: mainstream mathematics — exit paths of stratified spaces: Treumann, Compositio Math. 145(6) (2009); regular CW complexes and face posets: Björner, European J. Combin. 5(1) (1984); both venues read from Crossref. The targets as stated are in Dorn–Douglas (arXiv preprint, no journal record) and Lurie's manuscript.

## Not verifiable

- Björner 1984 (paywalled): not read; the regular-cell comparison was checked against Dorn–Douglas Proposition 1.206 and RegularCellComplexes §2.1 only.
- That the frontier of a cell of a regular CW complex is a subcomplex, used in checking `exists_isEntrancePath_iff_of_regular`: taken from RegularCellComplexes §1.1, not from a source read here.

## Source issues

- **Misprint** in DD21 at the proof of Lemma B.26, p. 240: the source says the second direction assumes the preimage of p′ meets the closure of the preimage of p′; it should be the closure of the preimage of p; affects nothing.
- **Misprint** in DD21 at Definition B.47, p. 244: the source says a coarsening is a refinement of (Y, f) by (X, f); it should be a refinement of (Y, g) by (X, f); affects nothing.
- **Misprint** in DD21 at Terminology B.62, p. 248: the source says the product characteristic function runs from X × Y to Entr(f) and then to Entr(g); it should be to the product Entr(f) × Entr(g); affects nothing.
- **Misprint** in DD21 at Definition B.64, p. 248: the source says the trivialisation is onto the preimage with the base stratification f, and calls the map F; it should be the total-space stratification g and the map p; affects nothing.
- **Error** in DD21 at Observation B.63, p. 248: the source says the entrance poset of Z × (X, f) is Entr(f) for any space Z; with the components of Z as strata it is π₀(Z) × Entr(f), so Z must be connected; affects a stated result.

## For the human reviewers

- The README's targets are, item for item, results of Dorn–Douglas Appendix B (B.26, B.31, B.37, B.43, B.53, B.55, B.57, B.63–B.68, B.75–B.81), in a dependency-forced order of its own. Whether the locators suffice as attribution of that selection is yours to judge.
