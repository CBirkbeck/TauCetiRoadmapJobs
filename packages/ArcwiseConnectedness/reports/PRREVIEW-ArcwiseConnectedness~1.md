# Review of ArcwiseConnectedness (pull request #3331 at acb02c6)

**Verdict:** needs changes

**Summary.** The mathematics holds up under the adversarial pass. The order characterisations, the collapsing maps, the loop-deletion construction and the arcwise connectedness theorems are correctly stated in both the README and `Suggested.lean`, every Check computed true, and the build is clean. One sentence of commentary blocks acceptance: the Conventions say order density and topological density agree on every densely ordered set, which is false for a one-point order. The fix is one word. There are four small corrections (a wrong remark about which Tau Ceti modules are at the pin, a Check whose example is the convex square, a name that differs between the README and the Lean file, an unused continuity hypothesis) and two format notes. One fact about citing Tau Ceti beyond the pinned revision is left to the human reviewers.

## R01 (P2) — The Conventions say order density and topological density agree on every densely ordered set, but they differ on a one-point order

A reader who relies on this sentence will believe that an order-dense set is always topologically dense. In the Conventions paragraph on order density (README lines 71–73) the text says "although the two agree for the order topology of a densely ordered set". A one-point order is densely ordered (vacuously). There the empty set is order-dense, because no pair `a < b` exists, but it is not dense, since its closure is empty.

For a nontrivial densely ordered set the two notions do agree. `Dense.exists_between` gives one direction. For the other, every nonempty open set of the order topology contains an interval `(a, b)` with `a < b`, and an order-dense set meets that interval. No stated result uses the failing direction. The smallest change is: "although the two agree for the order topology of a nontrivial densely ordered set".

## C01 — The supplier note says the Cantor-function module is not at the pinned Tau Ceti, but it is

The last bullets of "From Tau Ceti" (README lines 564–565) say "These three modules are not at the Tau Ceti revision pinned by this repository". So a reader checking the Cantor-function Check of 2.1 is told, wrongly, that it cannot be checked at the pin. At the pinned revision, `TauCeti/Analysis/SpecialFunctions/CantorFunction.lean` declares `TauCeti.cantorFunction` (line 71), `TauCeti.monotone_cantorFunction` (line 138) and `TauCeti.image_cantorFunction_cantorSet` (line 174). Only `TauCeti/Topology/Path/Basic.lean` and `TauCeti/Topology/Path/Arc.lean` are missing at the pin. On Tau Ceti's main branch they declare the seven `Path` lemmas with the statements given at the head of 4.1.

Would "The two `Path` modules are later than the Tau Ceti revision pinned by this repository …; the Cantor-function module is at the pin" do? In the same spirit, "Tau Ceti has" at the head of 4.1 (line 393) could say that these lemmas are later than the pinned revision.

## C02 — The 4.2 Check that names a set where the theorems give something new uses the Peano curve's image, which is the convex square

The Check (README lines 485–486) says the theorems give nothing new for convex sets, because segments are arcs there, and then offers "a Peano curve's image" as a case where they do. A space-filling curve onto the square has the square as its image, and the square is convex, so the example contradicts the clause before it. A non-convex path image would make the point. One option is the unit circle traversed twice by one path: there the theorem yields an arc of the circle, which no segment provides.

## C03 — The first-hitting statement has one name in the README and another in the Lean file

In 4.1 (README line 416) it is `Path.exists_first_mem_of_isClosed`, but `Suggested.lean` (line 179) declares `exists_first_mem_of_isClosed` in the roadmap's namespace, without the `Path` prefix. A reader who searches for the README's name finds nothing. Use one name in both files: drop the prefix in the README, or declare it under `Path`, which mirrors Tau Ceti's `Path.exists_last_mem_of_isClosed`.

## C04 — The maximal-loop-cancellation statement assumes a continuity that nothing uses

`exists_isClosed_forall_eq_iff` (`Suggested.lean` line 137; 3.1, under the layer's standing assumption at line 262) takes `hf : Continuous f` as well as `hld : PermitsLoopDeletion f`. The route in 3.1 never uses continuity:

- the chain step needs only that the members of the chain are closed, that `[s + η, t − η]` is compact, and loop deletion;
- Zorn's lemma and the minimality step need nothing of `f`.

The only consumer, 3.2, applies it to a path, so the hypothesis is always available there. Would dropping `hf` from this statement, or saying in 3.1 that this step needs no continuity, be preferable?

## N01 — Four backticked names of this roadmap's own are declared neither in `Suggested.lean` nor in the pinned libraries

They are `completeLinearOrderOfIsLUB` (1.1, line 100), `nonempty_homeomorph_unitInterval_of_separableSpace` and `nonempty_homeomorph_real_of_separableSpace` (1.2, lines 156–157), and `Path.isClosedEmbedding_of_isClosed_range` (3.2, line 348). Either say in prose that they are proposed names, or declare them. The two separable forms are statable at the pin.

## N02 — 1.2 cites its two sources only by a whole article and a whole chapter

Cantor's paper is cited by its full page range, 481–512 (line 586), and Hocking–Young by "Chapter 2" (line 142). A section of Cantor's paper and a theorem number in Hocking–Young would let a reader find the characterisations.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| 1.1 `surjective_factorEmbedding_subtype` | `α = [0,1]`, `D = ℚ∩(0,1)`; `D = {0,1}`; one-point `α` | empty-left cut ↦ `sSup ∅ = 0`, full-left ↦ `1`; `D={0,1}` has 2 cuts, image `{0,1} ≠ [0,1]`; one cut ↦ `⊥` | holds, density needed | none |
| 1.1 `existsUnique_orderIso_extending` | `⊥ ∈ D`; one-point `α`, nontrivial `β` | `ι ⊥ = min E`, equal to `⊥_β` by density of `E`; `|D| ≤ 1`, `E` infinite, so no `ι` | holds | none |
| 1.1 `exists_dedekindCut_orderIso` | identity on the 2-chain | both completions have 2 cuts; `principal a ↦ principal a` | holds | none |
| 1.2 `nonempty_orderIso_Icc_of_isLUB` | `[0,1]∪[2,3]`; lex square; `ℚ∩[0,1]`; `[0,1)` | `(1,2) = ∅`; uncountably many disjoint `((x,0),(x,1))`; rationals lack sups; `[0,1)` lacks `sSup univ` | each hypothesis needed | none |
| 1.2 `nonempty_orderIso_real_of_isLUB` | `ℝ`, `D = ℚ`; `WithBot (WithTop α)` route | `⊥ < ↑↑x`: pick `y < x`, then `d ∈ (y,x)`; added ends ↦ `0, 1`; `Ioo 0 1 ≃o ℝ` | holds | none |
| 1.2 `..._of_compactSpace` and separable forms | 2-chain; lex square | 2-chain compact, separable, not connected, not dense; square compact, connected, not separable | hypotheses needed, present | none (names: N01) |
| Conventions, order density vs `Dense` | one-point `α`, `D = ∅` | `∅` order-dense (no `a < b`); `closure ∅ = ∅ ≠ α` | false in this case | R01 |
| 2.1 `exists_collapsing` | `[1/3,2/3]`; closed middle thirds; `{[0,1]}`; `[0,½],[½,1]`; empty family | `q(1/3) = q(2/3) = ½`, `q 1 = 1`; Cantor function `c(1/3) = c(2/3) = ½`; a map constant on `[0,1]` is not onto; adjacent intervals force `q` constant; empty family: `id` | holds | none |
| 3.1 loop deletion (`T2`, closed ranges) | line with two origins; one-point compactification `ℚ*` | `f ε = f(1−ε) = ε`, but `f 0 = 0₁ ≠ 0₂ = f 1`; `ℚ*` is KC (`ℚ` first countable), so ranges closed | holds | none |
| 3.1 `exists_isClosed_forall_eq_iff` | zigzag `0→1→0→1`; circle, angles `2π+θ`, `4π+θ` | `[0,⅓]∪{1}` and `{0}∪[⅔,1]` both work; one gap of length `2π/(2π+θ) > ½`; `{0}∪[L,b]∪[b+L,1]` with `L = 2π/(4π+θ)` and `L < b ≤ 1−L` works | holds; `hf` unused | C04 |
| 3.2 the three forms | line with two origins; space-filling curve; `ℚ*` | the folding map composed with an injective path vanishes only at the ends, so it repeats a value; an arc has cut points, so it is not the square | holds | none |
| 4.1 `injective_subpath` | `s = t`; `s ≠ t` | `subpath s s = refl` (not injective); `convexComb s t` is injective for `s ≠ t` | `s ≠ t` needed | none |
| 4.1 `exists_injective_path_of_chain` | triangle `c0→c1→c2→c0` | `range γ0 ∩ range γ2 = {c0}` violates `hmeet`; the concatenation is a loop | hypothesis needed | none |
| 4.1 first hitting, `exists_injective_subpath_inter_eq_singleton` | `x ∈ K` | `t = 0`, so `subpath 0 0` is constant; any path from `x` to `z = x` is not injective | `x ∉ K` needed | C03 (name) |
| 4.1 `exists_injective_path_range_eq_iff` | `[0,1]` indiscrete as target | `id` is continuous and injective; its range is indiscrete, not `≃ₜ [0,1]` | `T2` needed | none |
| 4.2 Checks and local form | Warsaw circle; line with two origins; Peano image | no small `V` at a limit-segment point; origins joined by no arc; Peano image is the convex square | first two hold; third mislabelled | C02 |
| Tau Ceti supplier note (lines 564–565) | `CantorFunction` module at the pin | `cantorFunction` at line 71, `monotone_` at 138, `image_..._cantorSet` at 174; `Path/Basic`, `Path/Arc` absent at the pin, present on main | sentence wrong for one module | C01 |

- Source locators checked against the text: 10 Brazas locators (Theorems 1 and 7, Remarks 1 and 2, Proposition 2, Lemmas 3, 5 and 6, Example 4), in arXiv v1, the only version; the description of Börger's method was checked against Brazas p. 2.
- Mathlib declarations opened at the pin: 30, including `Order/Completion.lean` (52–253), `Order/CountableDenseLinearOrder.lean:246`, `Topology/Order/MonotoneContinuity.lean:262` and `:294`, `Topology/Subpath.lean` (43, 73, 134), `Topology/Connected/LocallyPathConnected.lean` (86, 190), `Topology/Separation/Hausdorff.lean` (685, 690), `Order/Zorn.lean:157`, `Topology/Compactness/Compact.lean:188`.
- Tau Ceti: 6 declarations at the pin (`IsJordanCurve`, `isJordanCurve_range_union_range_of_inter_eq_pair`, `IsJordanCurve.subsingleton_or_exists_injective_path`, the 3 Cantor-function names); 7 `Path` declarations compared on Tau Ceti's main branch, absent at the pin.
- Cross-roadmap citations resolved: PoincareBendixson cites 5 names of 3.2, 4.1 and 4.2, and all are declared here. Nothing else at the pins or on main states the roadmap's targets.
- Dependency check output: `depcheck: 42 roadmaps, 346 edges, 0 problem(s)`; no changes outside the folder.
- Elaboration of `Suggested.lean`: 29 `sorry` warnings and nothing else. The 30 elaborated signatures were compared with the README: none changed. The one binder that looks dropped, `TopologicalSpace X` on the abbreviation, is not used by its body.
- One-tactic probe (`rfl`, `simp`, `infer_instance`): 0 of 29 theorems close.

Overlap check: read PeanoContinuaAndHahnMazurkiewicz, CantorSetAndCompactMetricSpaces, PoincareBendixson, PlanarTopology, UtilityRepresentationTheorems; nothing shared. PoincareBendixson consumes 3.2, 4.1 and 4.2 by name. PlanarTopology's proposed arc predicate stays with it, and 4.1 states the comparison. PeanoContinua excludes arcwise connectedness. UtilityRepresentationTheorems' order density is Debreu's non-strict notion, used for utilities rather than order isomorphisms.

Source independence: 15 passages compared with 1 source (Brazas; the other cited texts are unreadable); none shared beyond formulas and runs of at most four words. Largest share: Brazas, 10 of 15 locators. Contents compared with Brazas §§1–2: independent. Layers 1–2 have no counterpart there, and the order 3.1 → 3.2 → 4.2 is the one the Needs lines force.

Research link: Layers 3 and 4.2 are the Zorn's-lemma construction of Brazas (Rocky Mountain J. Math. 2024), which proves that path-connected Hausdorff and Δ-Hausdorff spaces are arcwise connected; the classical theorem is in Willard 1970 and Nadler 1992 (Thm 8.23). The README names the Poincaré–Bendixson roadmap and Tau Ceti's Jordan-curve material as consumers. This rests on the README and Brazas §2.

## Not verifiable

- Willard, *General Topology*, Corollary 31.6 (3.2, 4.2): no legal copy; the sources service found only a JSTOR review.
- Hocking–Young, *Topology*, Chapters 2 and 3 (1.2): no legal copy; an in-copyright textbook.
- Cantor 1895, Math. Ann. 46 (1.2): the DOI resolves only to the publisher's paywall, and the service found no open copy.
- Börger 1993, conference proceedings (3.1 remark): no legal copy; its method was checked against Brazas's description only.
- Nadler, *Continuum Theory*, Theorem 8.23: listed in the References only, attached to no statement; not fetched.

Automatic checks set aside as false positives: the check that every backticked name presented as this roadmap's own is declared in `Suggested.lean` flagged the lemma that a connected open set in a locally path-connected space is path-connected. The README cites that lemma from Mathlib, where it exists at the pin (`Topology/Connected/LocallyPathConnected.lean`, line 190).

## Source issues

- **Error** in Brazas at Example 4, p. 6: the source says the one-point compactification of any non-locally compact Hausdorff space is weakly Hausdorff; it should be restricted to k-spaces such as its metrizable examples, since for `ℕ ∪ {p} ⊂ βℕ` a convergent sequence has non-closed image `ℕ ∪ {∞}`; affects nothing.
- **Gap** in Brazas at Lemma 3 (proof), p. 5: the source asserts the endpoints `c_n`, `d_n` are monotone, but the chain members `U_n` are chosen independently and may shrink; it should take `U_n` increasing or pass to monotone subsequences; affects nothing.
- **Misprint** in Brazas at reference [13], p. 7: the source dates Willard's *General Topology* 1968; it should be 1970 (Addison-Wesley); affects nothing.

## For the human reviewers

- 4.1 (README lines 393–401) and the Tau Ceti supplier contracts (lines 556–565) cite seven `Path` lemmas. They are on Tau Ceti's main branch but not at the pinned revision 2fd255d. The README says so, and `Suggested.lean` uses none of them.
