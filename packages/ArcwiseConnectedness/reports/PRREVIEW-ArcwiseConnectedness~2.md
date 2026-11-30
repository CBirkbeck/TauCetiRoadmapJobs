# Review of ArcwiseConnectedness (pull request #3331 at d5b5bc1)

**Verdict:** accepted

**Summary.** Accepted: no finding. The one blocking sentence of the previous review (order density against topological density on a one-point order) is repaired, and so are its four small corrections; every statement, route and Check was recomputed on this head and holds, and `Suggested.lean` elaborates with `sorry` as its only warning. There are no small corrections and two format notes, neither blocking. One fact is left to the human reviewers: 4.1 relies on Tau Ceti path lemmas that are later than the pinned revision.

## N01 — 1.2 still cites Hocking–Young by a whole chapter

"Hocking–Young, Chapter 2, for the arc as an ordered continuum" (1.2, line 143; References, line 589) gives a reader a chapter to search. A theorem number there would match the precision the Cantor locators now have.

## N02 — 1.1 and 2.1 carry no source locator

Both are proved in the text, so nothing is unsupported. For 2.1, Brazas p. 4 (the paragraph after Remark 2) states the existence of collapsing functions, the Cantor function as an instance, and uniqueness up to an increasing homeomorphism, which are exactly the "consequences to record" of line 217–220; citing it there would help. For 1.1 a standard reference for the completion by cuts of an order-dense subset would do the same.

## Earlier findings

- R01 (order density and `Dense` on a one-point order): repaired. Line 72 now reads "the two agree for the order topology of a nontrivial densely ordered set (Mathlib's `dense_iff_exists_between`); on a one-point order the empty set is order-dense and not dense". The Mathlib lemma has exactly `[DenselyOrdered α] [Nontrivial α]` (`Mathlib/Topology/Order/Basic.lean:489`).
- C01 (Cantor-function module at the pin): repaired. Lines 569–571: "The two `Path` modules are later than the Tau Ceti revision pinned by this repository … The Cantor-function module is at the pin"; 4.1 (line 395) says the same.
- C02 (Peano image as a non-convex example): repaired. The Check of 4.2 (line 490) now uses "the unit circle of `ℝ²`", which contains no segment.
- C03 (two names for first hitting): repaired. README line 419 and `Suggested.lean` line 179 both have `exists_first_mem_of_isClosed`.
- C04 (unused continuity): repaired. 3.1 says "If `f` permits loop deletion, continuous or not" (line 285) and the Lean statement has no continuity hypothesis; the route was rechecked without it.
- N01 (undeclared backticked names): repaired; the four names are gone and the separable forms are stated in prose (lines 156–159).
- N02 (coarse locators): partly repaired. Cantor is now cited by section and page, both verified; Hocking–Young is unchanged (N01 above).

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `surjective_factorEmbedding_subtype` | `[0,1]` with `D = ℚ∩(0,1)`; `D = {0,1}`; one-point `α`, `D = ∅` | cut `(∅, D)` ↦ `sSup ∅ = 0`; 2-chain has 2 cuts, image `{0,1}`; one cut `(∅,∅)` ↦ `⊥` | holds; density needed | none |
| 1.1 `existsUnique_orderIso_extending` | `⊥ ∈ D`; `⊥ ∉ D`; one-point `α` | `ι ⊥ = min E = ⊥_β` by density of `E`; `⊥ = sSup ∅` fixes `F ⊥`; `D, E ⊆` point | holds | none |
| 1.1 `exists_dedekindCut_orderIso` | identity on 2-chain; Mathlib search | 2 cuts each side, principal ↦ principal; Mathlib has only `principalIso`, no functoriality | holds, not in Mathlib | none |
| 1.2 `nonempty_orderIso_Icc_of_isLUB` | `[0,1]∪[2,3]`; lex square; `ℚ∩[0,1]`; `[0,1)`; one point | `(1,2)=∅`; uncountably many disjoint `((x,0),(x,1))`; no sups; no `sSup univ`; excluded by `Nontrivial` | each hypothesis needed and present | none |
| 1.2 route, `D' = D∖{⊥,⊤}` | nontrivial `α` | `⊥<⊤` gives `d∈(⊥,⊤)`; `d'∈(⊥,d)` so no least; matches `Order.iso_of_countable_dense` hypotheses | route sound | none |
| 1.2 `nonempty_orderIso_real_of_isLUB` | `ℝ`, `ℚ`; `WithBot (WithTop α)` | `(⊥, ↑x)`: `y<x`, `d∈(y,x)`; `(⊥,⊤)`: `a<b`, `d∈(a,b)`; ends ↦ `0,1` | holds | none |
| 1.2 `..._of_compactSpace` | 2-chain; lex square | 2-chain: `Iic a = Iio b` clopen, not connected; square compact connected, not separable | hypotheses needed | none |
| Conventions, order density vs `Dense` | one-point `α`, `D=∅`; nontrivial dense order | `∅` order-dense, `closure ∅ ≠ α`; nonempty open set contains some `(a,b)`, `a<b` | sentence now true | none |
| 2.1 `exists_collapsing` | `[1/3,2/3]`; middle thirds; `{[0,1]}`; `[0,½],[½,1]`; `ι` empty | `q(1/3)=q(2/3)=½`, `q 1=1`; Cantor function equal exactly on closed gaps; constant not onto; not disjoint; `id` | holds | none |
| 2.1 route steps 2–3 | class maxima `s`, minima `t`; `S=∅` | rational `m∈(s,t)` has class strictly between; `π(sSup ∅)=π 0` least | route sound | none |
| 3.1 loop deletion (T2; closed path ranges) | line with two origins; `f = 1_{{1}}` into two points | `f ε = f(1−ε)`, `f 0 ≠ f 1`; premise holds with `s'=s`, `t'=1−ε/2`, conclusion fails | both fail hypothesis, as stated | none |
| 3.1 `exists_isClosed_forall_eq_iff` | zigzag; circle `2π+θ`; `4π+θ`; `f = 1_{{1}}` | `[0,⅓]∪{1}`, `{0}∪[⅔,1]` work; one gap `L=2π/(2π+θ)>½`; `[0,a]∪[a+2L,1]` works; no `A` exists | holds without continuity; loop deletion needed | none |
| 3.1 pairwise disjoint gap closures | gaps `(s,t)`, `(t,u)` | `f s=f t=f u`, `t∈(s,u)∩A` contradicts the equivalence; gap `(0,1)` forces `f 0=f 1` | holds | none |
| 3.2 three forms | two origins; space-filling curve; `ℚ*` | folded injective path vanishes only at ends, repeats a value; arc ≠ square; `ℚ*` KC, not T2 | holds; hypothesis needed | none |
| 3.2 route | `t₀∈A`, `t` in gap `(s,u)` | one of `s,u` within `δ` of `t₀`, `f̃ t=γ s∈V`; range of `g` is `γ '' A` | route sound | none |
| 4.1 `injective_subpath` | `s=t`; `s≠t` | `subpath s s` constant; `γ ∘ convexComb s t` injective | `s≠t` needed, present | none |
| 4.1 `exists_injective_path_of_chain` | `n=0`; triangle | one path, range itself; `range γ₀ ∩ range γ₂ = {c₀} ≠ ∅` violates hypothesis | holds | none |
| 4.1 first hitting pair | `x∈K` | `t=0`, `subpath 0 0` constant; `z=x` admits no injective path | `x∉K` needed, present | none |
| 4.1 `exists_injective_path_range_eq_iff` | indiscrete `[0,1]`; any `e : A ≃ₜ I` | `id` injective path, range not `≃ₜ I`; `val ∘ e.symm` has range `A` with no separation | T2 needed for one direction only | none |
| 4.2 five statements and Checks | sine curve; Warsaw circle; unit circle; two origins | no path from `(0,0)`; no small arcwise `V` at limit segment; circle has no segment; origins joined by no arc | hold | none |

- Source locators checked against the text: 2 in Cantor1895 (§9 theorem, printed p. 504, Cantor1895 lines 1013–1022; §11 theorem, p. 511, lines 1275–1281) and 10 in Brazas, arXiv v1 (Theorems 1 and 7, Remarks 1 and 2, Proposition 2, Lemmas 3, 5, 6, Example 4, and the description of Börger's method on p. 2).
- Mathlib declarations opened at the pin: 28, among them `Order/Completion.lean` (117, 159, 172, 182, 196, 216, 253), `Order/CompleteLattice/Defs.lean:218`, `Order/CountableDenseLinearOrder.lean:246`, `Topology/Order/Basic.lean:342` and `:489`, `Topology/Order/OrderClosed.lean:747`, `Topology/Order/Compact.lean:193`, `Topology/Order/MonotoneContinuity.lean:262`, `Topology/Separation/Hausdorff.lean:685` and `:690`, `Topology/Maps/Basic.lean:358`, `Topology/Subpath.lean:43` and `:73`, `Topology/Path.lean:328`, `Topology/Connected/LocallyPathConnected.lean:86` and `:190`.
- Tau Ceti at the pin: `IsJordanCurve` (`Topology/JordanCurve/Basic.lean:107`), the two Jordan-curve theorems (`Path.lean:145`, `Subcontinuum.lean:158`) and the Cantor-function module. The seven `Path` lemmas are absent at the pin; their statements were read in a later Tau Ceti checkout (`Topology/Path/Basic.lean` lines 48, 57, 65, 84, 167; `Topology/Path/Arc.lean` lines 37, 48) and agree with 4.1.
- Cross-roadmap citations resolved: none outgoing as supplier; PoincareBendixson cites five declarations of 3.2, 4.1, 4.2, all declared here. PlanarTopology's `IsArc` (its README line 249) is not declared here.
- Dependency check: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no UPWARD or CYCLE line; no change outside the folder.
- Elaboration of `Suggested.lean`: 29 `sorry` warnings and nothing else. The 30 elaborated signatures were compared with the README; none differs. The only binder that looks dropped is `TopologicalSpace X` on the abbreviation `PermitsLoopDeletion`, whose body does not use it.
- One-tactic probe (`rfl`, `simp`, `infer_instance`, `intros; rfl`) on a copy: 0 of 29 theorems close. The automatic checks all passed on this head.
- Headline theorems (completion by cuts, Cantor's characterisations, the arc among ordered spaces, collapsing maps, a path contains an arc in its three forms, the arcwise connectedness theorems): all stated in `Suggested.lean`; none is unstatable at the pins.

Overlap check: read PeanoContinuaAndHahnMazurkiewicz, PoincareBendixson, CantorSetAndCompactMetricSpaces, PlanarTopology, UtilityRepresentationTheorems; nothing shared. PoincareBendixson consumes 3.2, 4.1, 4.2 by name; PlanarTopology keeps its arc predicate and endpoints, and 4.1 states the comparison; PeanoContinua excludes arcwise connectedness; CantorSet uses `Order.iso_of_countable_dense` only for countable spaces; UtilityRepresentationTheorems' order density is a different, non-strict notion for preorders.

Source independence: 16 passages compared with 2 sources (Brazas, Cantor1895), none shared beyond formulas and the names of notions; largest share Brazas, 10 of 15 locators; contents compared with Brazas §§1–2: independent (Layers 1, 2 and 4.1 have no counterpart there, and the order 3.1 → 3.2 → 4.2 is forced by the Needs lines). Willard, Hocking–Young, Nadler and Börger could not be read.

Research link: Layers 3 and 4.2 are the loop-cancellation proof of Brazas (arXiv 2022, Rocky Mountain J. Math. 2024) that path-connected Hausdorff and Δ-Hausdorff spaces are arcwise connected; Layer 1.2 is Cantor 1895, §§9 and 11. The README names the Poincaré–Bendixson roadmap and Tau Ceti's Jordan-curve material as consumers. Rests on the README, Brazas and Cantor1895.

## Not verifiable

- Willard, *General Topology*, Corollary 31.6 (3.2, 4.2): in-copyright textbook, no legal copy; not in the sources cache.
- Hocking–Young, *Topology*, Chapters 2 and 3 (1.2): in-copyright textbook, no legal copy.
- Börger 1993 (remark in 3.1): proceedings volume, no legal copy; its method and page range were checked only against Brazas's account and reference list.
- Nadler, *Continuum Theory*, Theorem 8.23 (References only): not read; Brazas p. 2 confirms that this theorem is Nadler's proof of the Hausdorff case.
- The title of the published version of Brazas's paper (References, line 582): only the arXiv version was read; the journal, volume and pages agree with the publisher's record of the DOI.

## Source issues

- **Error** in Brazas at Example 4, p. 6: the source says the one-point compactification of every non-locally compact Hausdorff space is weakly Hausdorff; it should assume more (for instance metrizable), since for `ℕ ∪ {p} ⊂ βℕ` a convergent sequence has non-closed image; affects nothing.
- **Gap** in Brazas at Lemma 3 (proof), p. 5: the source asserts the endpoints `c_n`, `d_n` are monotone, though the chain members chosen at each step may decrease; it should choose them increasing, or pass to monotone subsequences; affects nothing.
- **Misprint** in Brazas at reference [13], p. 7: the source dates Willard's *General Topology* 1968; it should be 1970; affects nothing.

## For the human reviewers

- 4.1 (README lines 395–405, Needs at 451) and the Tau Ceti supplier contracts (lines 561–571) rely on seven `Path` lemmas of Tau Ceti that are later than the pinned revision; the README says so, and `Suggested.lean` uses none.
- Willard, Hocking–Young, Nadler and Börger, cited for 1.2, 3.1, 3.2 and 4.2, could not be read legally; every statement they are cited for is also proved in the README or supported by Brazas or Cantor1895.
