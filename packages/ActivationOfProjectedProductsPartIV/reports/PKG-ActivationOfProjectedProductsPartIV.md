# PKG-ActivationOfProjectedProductsPartIV

The package writes the accepted design (accepted at round 3, no finding) out as `packages/ActivationOfProjectedProductsPartIV/README.md`, `Suggested.lean`, `metadata.toml`, `additions.json` (`{"additions": []}`) and an updated `sources.toml`. It does not re-plan. The layers, the section ids (1.1–1.3, 2.4–2.8, 3.9–3.13, 4.14–4.18), every target, Check and worked example of the design are kept. `design/plan.json` is unchanged: its `gaps` list is empty, so the package writes no unit and no `additions/` file.

## Headline theorems

| Headline | README | Lean |
| --- | --- | --- |
| The bank inequality at one engine: for a hydro engine E over a normed field, a good configuration c with E(c, empty tape) > −∞, a good stencil J fitting a desk L, valid tests ts and held symbols with abs ≤ 1, if both quotes are real then p + credit(J) ≤ q + cap(L) | 2.7(f) | not statable at the pins. It lacks scenes, frames, cells and Λ (PressureLawsAndTaggedPackets §§1.1–1.2); configurations, tapes and engines (PressureLawsAndTaggedPacketsPartII §§1.2, 1.5); tests, quotes and pools (PressureLawsAndTaggedPacketsPartIII §§1.2–1.3); fleets with Wet, cages and hydro engines (ActivationOfProjectedProductsPartIII §§2.18, 3.15). |
| Banks from scenes: for every scene with modular prices and every number field K, some costs have a bank arena at every ring map K → ℂ_p (and 2.8(c), for the costs of every formula) | 2.8(b), (c) | not statable. Besides the above, it lacks costs over a scene, means, formulas, the engines E_r, the costs of a formula (PressureLawsAndTaggedPacketsPartII §§1.3, 1.4, 2.7, 3.10, 3.11), modular prices of a scene (PressureLawsAndTaggedPacketsPartII §1.13(e)) and arenas (PressureLawsAndTaggedPacketsPartIII §1.2). |
| The shine theorem: light with claim c gives, on every chart and at every beat b > 0, a good beacon with credit ≥ b·c | 3.13(b), (d) | not statable. It lacks activation problems and groupings (ActivationOfProjectedProductsPartII §4.14), sectors, cones, the angular measure and charts (PressureLawsAndTaggedPacketsPartIV §5.10), and Λ, momentum cells, spots, facets, prisms, light, stencils and beacons built on them. |
| The radar at the prime 2, at every prime, and its unconditional forms | 4.17, 4.17(f), 4.18 | not statable. It lacks worlds, the world rules and WAPI (PressureLawsAndTaggedPackets §§1.5, 2.1), arenas and banks, beacons, coasts, halos, cabins, Shield, Back and the toll. |
| The lexicographic separation: every compact set of lex-positive vectors of ℝⁿ has a linear form ≥ 1 on it (the deep step of the scores in the shine theorem) | 3.12(c) | **stated**, `exists_one_le_linearMap_of_isCompact_lexPos` |

The module docstring of `Suggested.lean` names each headline that is not statable, with what it lacks. The numerical facts on bins (3.11(a), (b)) are statable, but they are statements about real parameters alone and not headlines. The design's Conventions had allowed them in Lean ("at most"). Under the rule on theorems about free variables they stay README targets, and the docstring and the Conventions bullet "Formal statements" say so.

## Elaboration

`lake env lean packages/ActivationOfProjectedProductsPartIV/Suggested.lean`, run from the content checkout, gives exactly **1** warning, `declaration uses 'sorry'` (line 64), and no other message. The header is `module` plus four Mathlib imports. They come from `#min_imports`, run on a scratch copy that imported `Mathlib`: `Mathlib.Algebra.Group.End`, `Mathlib.Algebra.Module.Pi`, `Mathlib.Order.PiLex`, `Mathlib.Topology.MetricSpace.Pseudo.Defs`. The worker's `scan_lean_imports` finds all four at the pin.

**`#check` comparison.** I elaborated a scratch copy of the file with `#check @TauCetiRoadmap.ActivationOfProjectedProductsPartIV.exists_one_le_linearMap_of_isCompact_lexPos` appended. The elaborated type is `∀ (n : ℕ) {K : Set (Fin n → ℝ)}, IsCompact K → (∀ x ∈ K, toLex 0 < toLex x) → ∃ f, ∀ x ∈ K, 1 ≤ f x`, with `f : (Fin n → ℝ) →ₗ[ℝ] ℝ`. This is README 3.12(c) word for word: every n, compact K, lex-positivity, a linear form ≥ 1. The file has no `variable`, so no binder is lost, and nothing changed. `toLex 0 < toLex x` unfolds (Mathlib `Pi.Lex`, Order/PiLex.lean:50 and the instance at :90) to: some i has x_j = 0 for every j < i and x_i > 0. That is the README's "first nonzero coordinate is positive", counted from index 0, and not the colex order.

## What the README could not support

- ActivationOfProjectedProductsPartII is an accepted board package, with no content pull request and no folder on main. Its citations therefore cannot stand on *Needs:* lines in any form that the scheduling tools resolve. The design's bare form "ActivationOfProjectedProductsPartII 4.14" passed the section check, but review round 3 (C01) asked for the sign. The package drops it from the five Needs lines (3.9, 3.10, 3.11, 3.13, 4.14) and lists it signed, clause by clause, in the `### Dependencies` paragraphs of Layers 3 and 4. A Conventions bullet ("Needs lines and Dependencies") says where the lists are. The supplier contracts name the sections that use each clause. Whoever ports the roadmap, once ActivationOfProjectedProductsPartII has a content pull request, can add `ActivationOfProjectedProductsPartII §4.14` back to those five Needs lines.
- Nothing else. No headline is weakened, and no carrier is invented.

## Review notes of the accepted design (REV-DESIGN round 3)

- **C01 (APP II sign): applied differently,** as described in the previous section. Evidence on the final README:
  - `gate --sections` gives 0 findings;
  - `depgraph.supplier_edges` keeps the ActivationOfProjectedProductsPartII edge, at lines 490 and 651 (Dependencies) and 734 (contracts);
  - `depgraph.sign_problems` gives `[]`.
- **C02 (4.14(b) in the consumer list): applied.** The list now matches what ActivationOfProjectedProductsPartV cites at its head: 1.1(a) (in a Check) and (d), 1.2(a), 2.8(b), 3.9 with (d) and (e), 3.10(a) and (b), 3.11, 3.13 with (b), 4.14(a), (b) and (c), 4.16 and 4.17.
- **N01 ("planned" / "is to use"): applied.** The opening sentence no longer calls the consumers planned, and the entry says "uses".

## Corrections made in the package (beyond the review notes)

- **A false consumer claim, removed.** The design said ActivationOfProjectedProductsPartV uses 4.18 "where it does without the world rules". At its head, ActivationOfProjectedProductsPartV §3.14(e) discharges WAPI through PressureLawsAndTaggedPacketsPartIII §4.9 directly and cites no 4.18 (its contract for this roadmap lists §§1.1(d), 1.2(a), 2.8(b), 3.9, 3.10, 3.11, 3.13, 4.14, 4.16, 4.17).
- **A consumer named in Scope, removed.** "the proof of the activation inequality from calls to ActivationOfProjectedProductsPartV" stood in Scope and ownership. `supplier_edges` reads a consumer named there as a supplier, and that becomes a false edge (ActivationOfProjectedProductsPartV cites this roadmap). The chain is described under Downstream consumers and in the Summary. The contract of ActivationOfProjectedProductsPartII now names its §4.15 as the end of that chain.
- **An entry naming no roadmap, removed.** The consumer entry "Roadmaps on convex geometry may cite 3.12(c) … 2.4(c)" named no roadmap and could not be checked.
- **Shorthand.** The "its §x" / "§x there" / "§x of Name" citations of suppliers (Conventions, 3.9, 3.10, 4.15(b), Scope, contracts) are now written with the supplier's full name before the section sign.
- **Words with other meanings.** Four homonyms are added:
  - the glass functions of PressureLawsAndTaggedPackets §4.1;
  - the spot costs and the tolls of inner data of PressureLawsAndTaggedPacketsPartII §3.10;
  - the tickets of PressureLawsAndTaggedPacketsPartII §3.11;
  - the two senses of "route" (a route of a lens, and a proof route).
  The sentence on voices and quotes now keeps PressureLawsAndTaggedPacketsPartIII's quotes, which this roadmap uses, apart from those of SimultaneousArithmeticRealizationPartV.
- **Costs at v.** The Conventions say that H_fin(v) is the cost C_v of PressureLawsAndTaggedPacketsPartIII §1.2, as that roadmap's Conventions define it (C_v = C_fin((p, v))).
- **3.12(c), (d) for every n ∈ ℕ** instead of n ≥ 1, matching the Lean statement. For n = 0 the set is empty, since the zero vector is not lex-positive. It is a harmless widening, and the route says so.
- **Formal statements bullet** rewritten to name the one Lean declaration.
- **Summary** trimmed by one sentence (that the beat log 2/8 admits depths only at primes p ≤ 13). The fact stays in the Check of 4.16. The Summary is now 639 words including its headings, the roadmap being about 20,000 words long.

## Notions moved down from later roadmaps

None. ActivationOfProjectedProductsPartV, the only later family member this roadmap names, appears only under Downstream consumers and in the Summary.

## Duplication sweep (by object)

Nothing is removed. Each object was checked against main, the open roadmap pull requests (`roadmaps grep`, which reads all 501 heads), the board packages of the family and the pinned libraries:

- **Lexicographic separation (3.12).** Mathlib has the order `Pi.Lex`/`toLex` (Order/PiLex.lean) and no separation theorem. Tau Ceti uses `toLex` only in unrelated files, none about separation. The regex search `lex(icographically)?[- ]positive` hits nothing relevant in any roadmap.
- **Halos and first moments (4.14).**
  - ActivationOfProjectedProductsPartV §1.16 computes the Λ-*mass* of a sector between two levels and is a consumer.
  - PressureLawsAndTaggedPackets §1.2 gives the slab moment, and PressureLawsAndTaggedPacketsPartIV §5.10(c) the polar form. Both are cited, not restated.
  - The moment of slab ∩ cone(K) and of slab ∩ halo(K, d) is stated nowhere else.
- **Glasses (1.3).** PressureLawsAndTaggedPacketsPartIII §1.3 names a subdivision of windows (V/Mesh.lean) only inside the route of the clause stable, with no statement.
- **Local worlds and evaluation algebras (2.5).** PressureLawsAndTaggedPacketsPartIII §1.3 says they are "not stated here, and ActivationOfProjectedProductsPartIV is to state the local worlds". This roadmap is their owner.
- **Products that miss a window (1.2(b)).** Only the products law of PressureLawsAndTaggedPackets §1.3 comes near; it is cited.
- **Boxes as spots (3.10(b)).** The boxes are those of ActivationOfProjectedProductsPartII (cited). The rectangles of PressureLawsAndTaggedPacketsPartIV §5.10(a) are sectors of slopes, another object.
- **Cabins and stages.** Those of PressureLawsAndTaggedPacketsPartV §§2.3, 3.7 are other objects, listed as homonyms.
- **Chunks, fleets, Wet** stay ActivationOfProjectedProductsPartIII §2.18, cited.
- **Mathlib names on the Needs lines and in the contracts** were all checked at the pin:
  - `geometric_hahn_banach_open` (Analysis/LocallyConvex/Separation.lean:95);
  - `IsOpen.add_left` (the additive form of `IsOpen.mul_left`, Topology/Algebra/Group/Pointwise.lean:98);
  - `Convex.add` (Analysis/Convex/Basic.lean:193);
  - `IsUltrametricDist` (Topology/MetricSpace/Ultra/Basic.lean:50);
  - `lebesgue_number_lemma_of_metric` (Topology/MetricSpace/Pseudo/Lemmas.lean:123);
  - `IsCompact.uniformContinuousOn_of_continuous` (Topology/UniformSpace/HeineCantor.lean:50);
  - `MeasureTheory.tendsto_integral_of_dominated_convergence` (MeasureTheory/Integral/DominatedConvergence.lean:58);
  - `Convex.addHaar_frontier` (Analysis/Convex/Measure.lean:38);
  - `Real.add_one_le_exp` (Analysis/Complex/Exponential.lean:659);
  - `IsCompact.exists_isMinOn` (Topology/Order/Compact.lean:255);
  - `isCompact_iff_ultrafilter_le_nhds` (Topology/Compactness/Compact.lean:137);
  - `PadicComplex`, `SeparationQuotient` (Topology/Defs/Filter.lean:249), `InnerProductSpace.toDual` (Analysis/InnerProductSpace/Dual.lean:136) and `EuclideanSpace` (Analysis/InnerProductSpace/PiL2.lean:113).

**Ownership against open pull requests.** Checked through `roadmaps grep --readme-only 'ActivationOfProjectedProductsPartIV'` over every open head and main:
- ActivationOfProjectedProductsPartV (29 lines), ActivationOfProjectedProductsPartIII (5) and PressureLawsAndTaggedPacketsPartIII (3) name this roadmap as the owner of banks, beacons, the radar and the local worlds.
- PressureLawsAndTaggedPacketsPartVIII and SimultaneousFeasibilityOfPricesPartII, III and IV name it only to tell homonyms apart.
- SimultaneousArithmeticRealizationPartII does the same.
- No open roadmap states an object that this roadmap owns.
- No `Suggested.lean` declaration carries the qualified name of a declaration of another roadmap.

## Supplier citations, read at their heads

Read with `roadmaps show` and, for ActivationOfProjectedProductsPartII, at its board package branch.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 3.9, 3.13 | ActivationOfProjectedProductsPartIII §2.18 | yes (#8480) | yes | chunks (l, m, n), slots, entries (k, j), Wet with scalar and matrix cases, payoff, fleets, payoff(R, q, h) |
| 1.2, 2.4, 2.5, 2.6 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | fences, sides, west fence, cages, ignite, spawn_s, emit_e (= kept chord), flash, hydro (blank, earn), (a) cages on windows; rows R(S, L) in its Conventions |
| 2.8 | ActivationOfProjectedProductsPartIII §3.16 | yes | yes | (a) E_r of fin(v) is a hydro engine, for every field K and v : K → ℂ_p |
| 1.1, 1.2, 1.3, 2.5, 3.9, 3.10, 3.11 | PressureLawsAndTaggedPackets §§1.1, 1.2, 1.3 | yes (#7656) | yes | cells and cuts (c ≠ 0 if 0 ∈ U), dilates and intersections of cells; Λ(tU) = Λ(U)/t, mass/moment of slabs; signal-model laws (cut, intersection, unit, products, tandem) |
| 4.15 | PressureLawsAndTaggedPackets §§1.4, 1.5, 2.1 | yes | yes | W(A), Deep, lifted projections with ghost_j ∘ e^W = e_(p^jU) ∘ ghost_j; worlds, N_w, forward; rule (vi) and WAPI = world rules ∧ tag rule |
| 4.17 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI |
| 4.14 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ(slab) = 1/a_b − 1/b_b finite |
| 1.1, 2.4, 2.5, 4.15, 4.16 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2, 1.3, 1.5 | yes (#8410) | yes | sites, Step, Mix; configurations, holding; costs C_v, flavours fin(v); engines, tapes, used, Has, Mix_u, the convex law |
| 2.8 | PressureLawsAndTaggedPacketsPartII §§1.4, 1.13, 2.7, 2.9, 3.10, 3.11 | yes | yes | means (monotone between bounded functions); 1.13(e) modular prices of a scene; formulas; 2.9 a formula from modular prices; 3.10(a) E_r with E_r(c, ∅) the limits of the spot costs, bounded in r; 3.11(b) C_fin(v) = toll of fin(ι_v) under F's mean |
| 1.1, 2.5, 2.6, 4.15, 4.17 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 | yes (#8415) | yes | 1.1(c) compactness of realizable profiles; tests, Valid, Meets; arena clauses base, mono, model, wall, test, add_test, copy_bit as 4.15 and 4.17 use them |
| 2.5, 2.6, 2.8 | PressureLawsAndTaggedPacketsPartIII §1.3 | yes | yes | pools (I in the universe of the algebras), quotes with their API, the arena of a pool (a) |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | (b) heads, (c) Deep_k through ghost_0 of heads |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (d) WAPI holds |
| 1.3, 3.9, 3.10, 3.13, 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes (#8422) | yes | Mom, dir, slope, sectors, cones, faces (with −p_∗), interior by strict face inequalities (a), density c/abs(p)^(d+2) and polar form (c), charts (f) |
| 1.2, 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes (#8425) | yes | (b) actions over a commutative ring, the laws of signal models without norm |
| 1.3, 3.11, 4.14 | ArithmeticTensorProductFormulaPartII §1.4 | yes (#7877) | yes | (c) the image of Λ under x ↦ a·x is a·Λ; (d) Λ({abs(x) > s}) < ∞ |
| 2.8 | ArithmeticTensorProductFormulaPartX §2.5 | yes (#8408) | yes | the modular prices of a scene, recalled from PressureLawsAndTaggedPacketsPartII §1.13(e) |
| 4.18 | ArithmeticTensorProductFormulaPartX §§3.3, 4.2 | yes | yes | the star scene over nonempty I; 4.2(a′) it has modular prices |
| 3.9, 3.10, 3.11, 3.13, 4.14 (Dependencies) | ActivationOfProjectedProductsPartII §4.14 | yes (board package branch, 3da26b7) | yes | (a) problems and ranges with (p + q)_∗ = 1; (c) groupings and validity; boxes in its Conventions; (e) tangent comparison |

## Adversarial pass

The values were computed this round (Python for the decimals).

| Statement | Instances tried | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 3.12(c), every n (changed) | n = 0, 1, 2 | n = 0: `Fin 0 → ℝ` = {0}, `toLex 0 < toLex 0` false, so K = ∅ and f = 0 works vacuously; n = 1: K = [1/2, 3], f = 2x, min 1; n = 2: K = {(0, 1), (1, −5)}, f = 6x₁ + x₂, values 1 and 1 | true | n ≥ 1 widened to n ∈ ℕ (README = Lean) |
| 3.12(c), negative control | K = {(0, 1)} ∪ {(1/m, −1)} (bounded, not closed) | f(0, 1) = β ≥ 1 and f(1/m, −1) = α/m − β ≥ 1 for all m force −β ≥ 1 | no form exists: compactness needed | none (Check of 3.12 covers ℝ³) |
| 3.12(c), Lean order direction | x = (1, −5, 0), x = (0, 0, −1) in `Fin 3 → ℝ` | Lex: i = 0, x₀ = 1 > 0, so lex-positive; second: no i with x_i > 0 and earlier zeros, so not lex-positive. Colex would compare index 2 first: 0 = 0, then −5 < 0, colex-negative | `Pi.Lex` is the README's notion | none |
| 3.12(c), Lean context | `#check @…` | binders n, {K}, hK, hpos, conclusion ∃ f linear, ∀ x ∈ K, 1 ≤ f x | complete | none |
| 3.12(b)/(d) at n = 0 | ℝ⁰-valued a, b | lex-positive differences impossible, so no present non-kept triple; real scores a = b = 0 satisfy additivity and a vacuous gap | true | none |
| 3.11 via ActivationOfProjectedProductsPartII §4.14(e) | c = 1, c′ = 1.1, z = 1.02 | 2·0.02 = 0.04 < 0.1; tangent(1, 1.02) = 1.04 > tangent(1.1, 1.02) = 2.244 − 1.21 = 1.034 | true | none |
| 3.10 via the boxes of ActivationOfProjectedProductsPartII | box((1, 0), (h, 1)) | = {abs(p_∗ − 1) ≤ h/2, abs(p₁) ≤ 1/2}: full widths, as in 3.10(b) | same convention | none |
| 4.14(d) via the range of ActivationOfProjectedProductsPartII §4.14(a) | p_∗ + p′_∗ = 1.5, q = δ = 10⁻⁶, d = qδ/2 | s = 1.5 + 10⁻¹²; s(1 − q) ≈ 1.4999985 ≥ 1 + q = 1.000001; s(1 + q) ≈ 1.5000015 ≤ 2 | p′_∗ ∈ (δ, 2δ), p_∗ ∈ (1, 2) as stated | none |
| Downstream consumers (changed) | ids cited at the head of ActivationOfProjectedProductsPartV | {1.1(a), 1.1(d), 1.2(a), 2.8(b), 3.9, 3.9(d), (e), 3.10(a), (b), 3.11, 3.13, 3.13(b), 4.14(a), (b), (c), 4.16, 4.17}; 4.18 not cited (its 3.14(e) cites PressureLawsAndTaggedPacketsPartIII §4.9) | list equal | 4.18 claim removed; 4.14(b) added |
| Conventions, H_fin(v) = C_v (changed) | PressureLawsAndTaggedPacketsPartIII Conventions | "C_v(c) = C_fin((p, v))(c)" | same | sentence added |
| 1.1(d), empty fleet | Ask = ∅, credit 0 | bank inequality reads cost(c, ts + Full) ≤ cost(c, ts) + Σ_i d·mass(U(i)); add_test with slack (d, 0) needs N(f_i cut V) ≤ e^0 = 1, true for abs(f_i) ≤ 1 | consistent with the arena clauses | none |
| 3.10(a), last clause at 0 ∈ U | ι a point, K = [−1, 1], v = (−0.1, 0) | faces p₁ − p_∗, −p₁ − p_∗, −p_∗ take 0.1, 0.1, 0.1 at v: constants nonzero, 0 stays inside | admissible cuts | none |
| 3.11(a) and Check | q = h = 10⁻⁶ | n = 692800, n·h = 0.6928 ≥ 0.692731; c₀ = 1.000032 ≥ 1.000032; c_(n−1) = 1.999506 ≤ 1.999968; gap 1.000133·10⁻⁶ > 1.000052·10⁻⁶ | true | none |
| 3.11(d), the bracket argument | w = 0 against w > 0 | for w = 0, ray_i(0, χ, p) = 2c_iχ(p) has no tangent maximum, so i = k comes from (b) on first coordinates, then the Y-bracket is ≥ 0 | route correct as written | none |
| 3.13 Check, credit | one facet, q = h = 10⁻⁶ | 692800·0.999978 = 692784.8 against 0.999·693147.2 = 692454.0; ratio 1.000478 | true | none |
| 4.16(a) Check, beats | beat log 2/8 at p = 2, 13, 16, 17 | p·log 2/4 against log p: 0.346574 ≤ 0.693147; 2.252728 ≤ 2.564949; 2.772589 = 2.772589; 2.945876 > 2.833213 | primes ≤ 13 only | Summary sentence moved to this Check only |
| 4.17 Checks | X-wire toll; p = 3 constants | (log 2)²/4 = 0.120113; b = log 3/18 = 0.061034, 9b = 0.549306 ≤ 1.098612, 2b = 0.122068 | true | none |
| 4.14 Checks | d = 0.1, p_∗ = −0.05; K = [−1, 1] | dab = 6.931472·0.05 = 0.346574 < 0.693147; moment log 2/√2 = 0.490129 | true | none |
| 1.2 Checks | ℂ_2 | 1 − 9 = −8, norm 1/8; (9/4)² − (1/4)² = 5, norm 1 | true | none |
| 2.7 Check | midpoints | (6 + 2)/2 = 4; (2.375 + 1.875)/2 = 2.125 = 2 + 1/4 − 1/8 | true | none |
| 2.8(a), pool universe | PressureLawsAndTaggedPacketsPartIII §1.3 and Conventions | "I in the universe of the algebras" = the next universe | matches Universes bullet | none |
| 2.8 Check, +∞ engine | blank and earn | ∞ = ∞; ∞ + real ≤ ∞ | both laws hold, no pool | none |

## Dependency check

```
depcheck: 131 roadmaps, 631 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. The merge order places this roadmap after PressureLawsAndTaggedPacketsPartV, the last of its suppliers.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartIII (#8480 at 872a870); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6)
sections: 0 finding(s) against 8ed3c5746fdf (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Full gate.** I ran it on a scratch clone of content, with the folder committed and `--base 8ed3c57 --supplier-gaps add`. It gives every count 0 and `OK`, and the content checkout is clean afterwards. `roadmaps resolve` lists one lead, the expected ActivationOfProjectedProductsPartII §4.14 (a board package), and no Lean name found nowhere.

## Sources

`sources.toml` keeps its two keys, OAI26TSF and OAI26lib, with their certified entries. I fetched no new source. The one change: `cited_for` of OAI26lib gains `Suggested.lean`, whose docstring names AX/Prism/Height.lean for the case n = 3. `needs-references.toml` is not written: no text is missing.

The two references are one source collection (a machine-written manuscript and its formal library). New with it are:
- the objects and theorems of this roadmap: stencils, desks and the bank class, chords, glasses and lenses, stages and reaches, local worlds and dials, reels, rigs and tickets, tints, spots, facets, prisms and light, bins, beacons, halos, cabins and the radar, with 1.1–4.17 except the clauses below;
- the clauses written here: 2.5(d), 2.8(c), 3.12(c) and (d), 3.13(c) and (d), 4.16(a), 4.17(f) and 4.18.

The classical facts used inside the routes are cited to their Mathlib declarations, not to the collection: Hahn–Banach separation, Heine–Cantor, the Lebesgue number lemma, dominated convergence, compactness through ultrafilters, and null frontiers of convex sets. No locator was changed.

## Filed text

| Filed section | Here | Carried |
| --- | --- | --- |
| Statement and topic (Scope, statuses, Owned elsewhere, Notation) | Summary; Conventions; Scope and ownership; contracts | reworded, as in the design. The filed "Part II §14(d)" follows its text to ActivationOfProjectedProductsPartIII §2.18. The filed "PL §1(b)" for actions follows to PressureLawsAndTaggedPacketsPartV §2.3(b). The filed "ATPF X §5" and "§12(a)" are ArithmeticTensorProductFormulaPartX §§2.5 and 4.2. Package: the citations of Part II §14 are carried signed in the Dependencies of Layers 3 and 4, off the Needs lines (C01). |
| §1 Stencils, desks, Full and Ask, the bank class | 1.1 | reworded (unchanged by the package) |
| §2 Chords and products that miss a window | 1.2 | reworded (unchanged) |
| §3 Glass and lenses | 1.3 | reworded (unchanged) |
| §4 Stages, reaches and the midpoint step | 2.4 | reworded (unchanged) |
| §5 Dials and amplification | 2.5 | reworded, retraction as a parameter with clause (d) (unchanged) |
| §6 Reels, tunes and rigs | 2.6 | reworded (unchanged) |
| §7 Tickets and the bank inequality at one engine | 2.7 | reworded, status as filed (unchanged) |
| §8 Banks from scenes | 2.8 | reworded; pools cited from PressureLawsAndTaggedPacketsPartIII §1.3 (unchanged) |
| §9 Tints, spots, facets, prisms and light | 3.9 | reworded; Part II §14(a), (c) moved from the Needs line to the Dependencies of Layer 3 (C01) |
| §10 Momentum cells and boxes | 3.10 | reworded; Part II boxes moved to the Dependencies (C01) |
| §11 Bins and zones | 3.11 | reworded; Part II §14(e) moved to the Dependencies (C01) |
| §12 Lexicographic scores | 3.12 | same for (a), (b); (c), (d) added beside them, now for every n ∈ ℕ, (c) stated in `Suggested.lean` |
| §13 Beacons and the shine theorem | 3.13 | reworded, plus (c), (d); Part II §14 moved to the Dependencies (C01) |
| §14 Halos, first moments, coasts and the desk of a beacon | 4.14 | reworded; Part II §14 moved to the Dependencies of Layer 4 (C01) |
| §15 Reading a literal bit | 4.15 | reworded; "§1.1(c) there" now written with the supplier's name |
| §16 Cabins, shields and the radar statement | 4.16 | reworded, plus (a) (unchanged) |
| §17 The radar theorem | 4.17 | reworded, plus (f) (unchanged) |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers | reworded; consumer list per C02 and N01 |
| Known sources | References; sources.toml | reworded (unchanged) |

No filed statement is dropped, weakened or replaced. No row is `corrected:`, since no repair corrected a filed statement.

## Beyond the filed text

Since the design, the package adds:
- the Lean statement of 3.12(c);
- the widening of 3.12(c), (d) to n = 0;
- the Conventions bullet "Needs lines and Dependencies" and the clause-by-clause Dependencies sentences for ActivationOfProjectedProductsPartII;
- the sentence identifying H_fin(v) with C_v;
- four homonyms.

The design's additions (2.5(d), 2.8(c), 3.12(c), (d), 3.13(c), (d), 4.16(a), 4.17(f), 4.18, the Checks other than the filed ones of 1.1 and 3.9, the valuation witness, the Choices bullet) stand as accepted.

## Doubts about the filed text

None new. The design's two clarifications stand, and neither changes a filed statement:
- the value of a word with an unheld leaf depends on the retraction;
- the evaluation algebra is the separation quotient, not its completion.

## Untrusted text

Nothing I read asked me to run commands, change files, contact services or change how I work. I read the filed text, the design and its reviews, the supplier READMEs at their heads, the ActivationOfProjectedProductsPartII package branch and the pinned libraries.
