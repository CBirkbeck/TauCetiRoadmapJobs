<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44553#issuecomment-8025068487 -->
Red team round 1 pass b (claude) of 42ba11c

Verdict: needs_changes

**Source independence:** 21 passages compared with 3 sources (9 of OAI26TSF at the locators of 3.17, 10 docstrings and declarations of OAI26lib, 2 of Sep09), none shared beyond identifiers and formulas; largest share OAI26lib, about 170 of about 190 locators; contents compared with OAI26lib (its folders EllipticRank/Apex, Apex/Burke, Apex/Gas, Apex/Burn): independent. The 17 sections take 52 files many to one; Layer 2 covers the folder Burke and Layer 3 the folders Gas and Burn, and the order 1.1 → 1.4, 2.6 → 2.12, 3.13 → 3.16 is forced by the `*Needs:*` lines (1.4 needs 1.1–1.3; 2.7 needs 1.1 and 2.6; 2.10 needs 2.8 and 2.9; 3.13 needs 1.4; 3.14 needs 2.12 and 3.13; 3.16 needs 3.14 and 3.15).

**Research link:** 3.16 is the formal counterpart of Theorem 8.45 (products on momentum cells) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, the bound its activation inequality rests on; the formal library proves it as `hydro`. Rests on the README's Summary and 3.17, and on OAI26TSF pp. 204–215 and OAI26lib, both read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the four headlines are declarations of openai/math read in its text (`hydro`, `two`, `storm`, `eventually_loss`), which meets the tests of published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (nonarchimedean linear algebra, last-passage combinatorics, a price calculus). No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) The chunks, fleets, wet rates and payoffs that five sections and the hydro theorem are stated with are cited from ActivationOfProjectedProductsPartII §4.14(d), a section that exists nowhere

   An implementer of 2.7, 2.11(b), 2.12(d), 3.14 or 3.15 has no owner to open for the objects the statements begin with ("Let F be a fleet", "rates R with Wet(R, q)", "payoff(R, q, h)" in the earn clause that defines a hydro engine), and the order in which the roadmap is merged is computed without that supplier. ActivationOfProjectedProductsPartII is not on main, is not among the open roadmap pull requests, is not in the merge order (this roadmap stands at line 537, directly after PressureLawsAndTaggedPacketsPartIII), and on the board it is a filed text and a triage only: `packages/ActivationOfProjectedProductsPartII/` holds `filed.md`, `target.md` and reports, no `design/`, and the one design review it has received ended in "needs changes" with a finding that its own supplier has no text. So "§4.14(d)" is an id of a text that was not accepted and cannot be read; the same holds for `§4.15(c)` (Summary context, Downstream consumers, Boundaries, lines 597 and 623) and `§1.5` (Words with other meanings, line 46). The README shows that the edge is known and kept off the lines the tools read: the citation stands in a sentence after the `*Needs:*` lines of 2.7, 2.11, 2.12, 3.14 and 3.15 (lines 259, 361, 391, 490, 525), in the three Dependencies paragraphs (lines 408, 591), in `### From TauCetiRoadmap.ActivationOfProjectedProductsPartII` (line 643) and in "It cites and does not restate" (line 613), and the dependency and section checks pass only because of that. The filed text (the paragraph "Owned elsewhere and not restated" of board issue 41537) asks for this citation; a filed citation that the checks cannot take is settled as a statement the supplier does not have, and the supplier here is not a roadmap on main.

   The smallest change that makes the text true costs five lines, because the Conventions already recall the whole content (line 35), and I checked that recall against §14(d) of the filed text of Part II (board issue 41536) clause by clause: chunk (l, m, n) with slots x_ij, y_ki and entries (k, j); Wet(R, q) with 0 < q ≤ 1/100, R > 0 and, for n ≥ 1, the scalar case l = m = 1, Σ_j R(x_0j) ≤ 4q·R(y_00), or the matrix case R ≡ α, R ≡ β, n ≤ q²l, l(α + β) ≤ mβ; payoff (1 − 20q)·Σ R(x_ij); fleets and Σ_k h_k·payoff_k. They agree. State these definitions in this roadmap, in a section of its own in Layer 2 with status *definitions* (the bullet "Chunks and fleets" of the Conventions, moved), with one sentence saying that they belong to the subject of the planned ActivationOfProjectedProductsPartII (the family's Part II §14(d)); put that section on the `*Needs:*` lines of 2.7, 2.11, 2.12, 3.14 and 3.15 and in the Dependencies paragraphs; remove the supplier contract `### From TauCetiRoadmap.ActivationOfProjectedProductsPartII` and the bullet of "It cites and does not restate"; and name the activation inequality and the pivot of Part II as those of the planned roadmap, in the family's numbering and without a section id of a text that does not exist. Tested on the instance: 2.11(b) then reads from this roadmap alone (the scalar case gives M ≤ 4q·A(y), so (2M + 1)/(A(y) + 1) ≤ 9q ≤ 20q; the matrix case gives the storm condition at (tα, tβ, q)), and the docstring of `Suggested.lean` keeps its sentence on the hydro theorem with "fleets with the condition Wet and their payoffs" cited to this roadmap. The filed-text row for the paragraph "Owned elsewhere" then reads: the citation of Part II §14(d) is refused by the checks, the definitions are stated here as filed.

**Summary.** One finding (P1): five sections and the headline rest on chunks, fleets, Wet and payoffs "of ActivationOfProjectedProductsPartII §4.14(d)", a roadmap that has no text anywhere. Three small corrections and two format notes, none blocking. The mathematics of Layers 1 and 2, the three Lean statements, the three supplier units and every other supplier citation were recomputed or opened and hold.

Source independence: 21 passages compared with 3 sources (9 of OAI26TSF at the locators of 3.17, 10 docstrings and declarations of OAI26lib, 2 of Sep09), none shared beyond identifiers and formulas; largest share OAI26lib, about 170 of about 190 locators; contents compared with OAI26lib (its folders EllipticRank/Apex, Apex/Burke, Apex/Gas, Apex/Burn): independent. The 17 sections take 52 files many to one; Layer 2 covers the folder Burke and Layer 3 the folders Gas and Burn, and the order 1.1 → 1.4, 2.6 → 2.12, 3.13 → 3.16 is forced by the `*Needs:*` lines (1.4 needs 1.1–1.3; 2.7 needs 1.1 and 2.6; 2.10 needs 2.8 and 2.9; 3.13 needs 1.4; 3.14 needs 2.12 and 3.13; 3.16 needs 3.14 and 3.15).

Research link: 3.16 is the formal counterpart of Theorem 8.45 (products on momentum cells) of OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, the bound its activation inequality rests on; the formal library proves it as `hydro`. Rests on the README's Summary and 3.17, and on OAI26TSF pp. 204–215 and OAI26lib, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the four headlines are declarations of openai/math read in its text (`hydro`, `two`, `storm`, `eventually_loss`), which meets the tests of published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (nonarchimedean linear algebra, last-passage combinatorics, a price calculus). No cited author matches the pull request's author.

## C01 — The route of 2.8 and the supplier contract cite "clauses (ii)–(iv)" of QueueingNetworksAndReversibility §3.5, and the unit has no clauses with those labels

A reader who opens the new section to find "clause (iii)" finds a paragraph beginning "Prove `geometricExchange_involutive_map_pi`" and two bullets, *Sweeps* and *Heights*. The route of 2.8 (line 290) says "(b)–(d) are clauses (ii)–(iv) … the sweeps are the compositions of clause (iii) of that section, and the heights are those of its clause (iv)", and the contract (line 688) repeats "(clause (ii))", "(clause (iii))", "(clause (iv))"; the labels are those of the filed addition, which the unit `additions/geometric-exchanges-and-sweeps.md` dropped. Either cite the unit's own parts (its statement `geometricExchange_involutive_map_pi`, its bullet *Sweeps*, its bullet *Heights*), or label the three parts of the unit (ii), (iii), (iv) with the three-variable sentence as (i).

## C02 — Scope says that Brownian last passage values are "compared with 2.8" and the row determinant bound is "compared with 1.3", and neither section contains the comparison

The Boundaries (line 625) send a reader to 2.8 for a comparison with KPZUniversalityClassDictionary §3.2 and to 1.3 for one with SubspaceTheorem §9.2; 2.8 and 1.3 name neither roadmap (the comparison with GroebnerGeometry §1.9 does stand in 1.1). Both cited sections exist and say what the Boundaries say of them (§3.2 "Last passage values" for continuous functions; §9.2 with the row bound `v (det A) ≤ ∏_i max_j v (A i j)` for a nonarchimedean absolute value). Write "compared here" for the two, or add one sentence of comparison to 2.8 and to 1.3.

## C03 — The `*Needs:*` lines of 2.10 and 3.14 omit sections their statements use

2.10 defines win_P by the bonus of 2.6 and lists §§2.8 and 2.9 only; 3.14 defines gross as a bill of a product of taps and proves (e) by "the stock bound" and a fuel of centre taps, and lists ArithmeticTensorProductFormulaPartII §§5.1 and 5.3 only, where bills, taps and the rules of stocks and taps are its §§6.1, 6.2 and 6.3(b), (c) (read at its open head; each states what is used). Both are reached through other sections today (2.9 needs 2.6; 3.13 needs §§6.1–6.3), so no order changes; a reader who takes 3.14 alone does not see what it rests on. Add §2.6 to the line of 2.10 and ArithmeticTensorProductFormulaPartII §§6.1, 6.2 and 6.3 to the line of 3.14 (the roadmap's name before the section sign, as the other lines have it).

## N01 — PadicFunctionalAnalysis §1.5 is added by two packages; the second to merge renumbers its addition and its citations

ArithmeticTensorProductFormulaPartIII, which is earlier in the merge order, adds "1.5 Descent of max-norm distances" to the same layer; at its open head that §1.5 is the case c ≡ 1 of the second sentence of this package's unit and does not state the attainment with weights that 1.3(a) uses, so until the ids settle the citations of §1.5 on lines 137, 202, 599, 610 and 680 resolve to another statement there. The description "distances for weighted max-norms" beside each citation identifies the unit meanwhile.

## N02 — The chain in the Downstream consumers cites the later parts as "Part IV §8(b)", "Part V §9(d)"

These are ids of the family's numbering of roadmaps that are planned (line 597 says so once, "In the family's numbering of the later parts"); a reader meets eight of them in one sentence. Would read more safely as one clause "in the numbering of the filed texts of the planned Parts IV and V", which the sentence nearly has.

## Verified sound

Counts: 18 Lean declarations read (3 theorems, 15 definitions and structures), 17 sections read whole, 3 supplier units with 1 Lean unit read; 17 source locators verified in the texts (OAI26TSF: Definition 8.44, Theorem 8.45, the Wishart estimate, 8.6.2, Definitions 8.46–8.50, 8.6.3, Definitions 8.51–8.53, each on the printed page given; Sep09: Lemma 2.3 and (2.19)–(2.21), pp. 10–11) and 30 library declarations opened in OAI26lib (below); 31 Checks and 4 witnesses of the Conventions recomputed; 29 supplier citations opened (one by its heading only); 17 pinned declarations opened at the pins.

**Adversarial pass, Lean declarations.**

| Declaration | Context | Instances tried | Values on each side | Result |
| --- | --- | --- | --- | --- |
| `IsBoundedAtDepth`, `Spin`, `Spin.Leads`, `Spin.IsPivotStep`, `Spin.IsStable` | `K` a field, `v : AbsoluteValue K ℝ`; `Fintype ι`, `DecidableEq ι`, `LinearOrder O` in the structure | A = B = 1, wt(0) < wt(1); A = [[1, 1], [0, 1]], p = (0, 2 log 2) | leaders at 1: {e_1}; at 0: {x_0 = 1}. Exchange: leader at 1 is (−1, 1), depth min(0, 2 log 2) = 0; leaders at 0 have 1 ≤ max(\|x_0\|, \|x_1\|) ≤ 4e^(−t), so t ≤ 2 log 2, attained at (0, 1); q = (2 log 2, 0), det C = 0·1 − (−1)·1 = 1 | bodies are the README's definitions; q is determined by p |
| `exists_le_of_two_spins` | `IsNonarchimedean v` explicit; `o : ι` gives nonemptiness | ι = {o}; the exchange spin at p = (2 log 2, 0) and (log 2, log 2) | ι = {o}: \|B(o, o)\| ≤ 1 forces e ≥ 0 and r = p. Fixed points: q = p in both cases (t ≤ 2 log 2 at (1, 0); t ≤ log 2). Energy step: for r_k > m_k > q_k, max(m_k, m_k) = m_k < (r_k + m_k)/2, strict | true; equals README 1.3(d) and the library's `two` |
| `register`, `registerMult` | `Fintype σ`, `Fintype I` | I = {0, 1}, D = 2; I = ∅ | members (2, 0), (1, 1), (0, 2) with mult 1, 2, 1; I = ∅: D = 0, one member, mult 1 | README 1.2 |
| `eventually_exp_neg_le_registerMult` | `CharZero K`, `IsNonarchimedean v`, `0 ≤ k`, `0 < ε` explicit | k = 0; I = ∅; some M(s) < 0; 𝔽_p(T); p = 3, t = 2, m = (1, 2) | k = 0: w(n) = 1, mult ≠ 0 in characteristic 0. I = ∅: mult = 1 ≥ e^0. M(s) < 0 and I ≠ ∅: no D. 𝔽_p(T), m = (1, p − 1): mult = p = 0. 3-adic: w(3) = 3^(−1/2), −2 log w = log 3·(defect_3(1) + defect_3(2) − defect_3(3)) = log 3·(1/2 + 1 − 1/2) | true; equals README 1.5(b); the hypothesis on w is asked for x ≠ 0 only, weaker than the library's |
| `Route`, `Packs`, `bonus` | none | l = m = 1, n = 2, x = (1, 2), y = 3 and y = 1 | bonus 3 and 1 = min(Σx, y); the set of a with `Packs` is bounded by Σx = 3 and contains 0, so `sSup` is a maximum | README 2.6 |
| `Patch`, `Patch.win`, `geomRatio`, `iidMass`, `StormCondition` | `Fintype I` in `iidMass` | ρ(1), ρ(3), ρ(−1); q = 1/10, a = 10, b = 1 | 1/2, 3/4, 0; C = 11, D = 11/13, U = 120, ρ(C)ρ(b) = 11/24 = ρ(D), ρ(C)ρ(U) = 10/11 = ρ(a) | README Conventions and 2.10 |
| `storm_estimate` | `0 ≤ A i` and `StormCondition` explicit | the final arithmetic, symbolically | (1 + q)c₀ − (1 − q)d₀ ≤ c₀·2q(2 + q)/(1 + 2q) = 2qla(1 + q)(2 + q)/(1 + 2q) ≤ 8qla; nU ≤ 2qla, (C + 1)/q ≤ 2qla, (D + 1)/q ≤ 2qla; total 14qla ≤ 20qla | true; at q ≥ 1/20 the bound is ≤ 0 and trivial, as the README's Check says |

**Adversarial pass, README targets.**

| Target | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| 1.1(a)–(d) | ℤ/4, p = 1 + 2x; zero weight on {x, y}; the zero ring | p² = 1 + 4x + 4x² = 1 leads with 0; under the definition x + y leads with neither; in the zero ring 1 = 0 and every clause holds | true; (d) needs only x < y ⇒ x + z < y + z |
| 1.2(a)–(d) | I = ∅, {o}, {0, 1}; D = 2 | C(0, 0) = 1, C(0, 1) = 0; expanding twice: X_o ↦ ΣX_j − Σ_(i≠o) X_i = X_o; folding at 0: X_0^a(X_0 − X_1)^b has coefficient 1 at X_0²; expanding: (X_0 + X_1)² = 1, 2, 1 | true |
| 1.3(a)–(d) | as in the first table; ι = ∅ | reverse bound at the least index i: (ACz)_i = z_i, (ACz)_j = 0 below; \|C_ij\| ≤ e^(p_i − q_j) gives 1 = \|det C\| ≤ e^(Σp − Σq), and \|C⁻¹_ij\| ≤ e^(q_i − p_j) the converse | true |
| 1.4 | I = {o}; the spin (entry, entry, w∘expo) | row pure_o of the folding entries is all ones; column pure_o of the expanding entries is mult; I = {o}: e ≥ 0, q = p | true |
| 1.5(a) | p = 2: j = 4, 7; p = 3: j = 9; j = 2^k − 1 | 1, 3, 1/2; defect = k ≤ 2√(2(2^k − 1)) = min over ε of εj + 2/ε | true |
| 2.6(a), (b) | the scalar chunk; n = 0 | min(Σx, y); 0 | true |
| 2.7(a) | every route of the shapes (1,1,1), (2,2,1), (2,2,2), (3,2,2), (3,3,1), (2,3,2), (3,3,2), (3,3,3), (4,4,2), (3,4,3): 437 routes, determinant expanded by Leibniz | coefficient 1 at X^path and no other monomial of weight ≤ w_F(path), 0 failures; the README's route in (2,2,1): weights 11 and 101 | true |
| 2.7(b), (c) | the empty route; \|path\| = #N_r + marks | ok(0, 1); levels add to s·\|path\| + e(k)·marks | true |
| 2.8(a)–(d) | a = 1; ρ = (1/2, 1/2, 1/4) and (1/2, 1/2, 1/2) at (2, 0, 1); strips (1,1), (2,2), (3,2), (2,4), 3000 random states each, both sweeps | mean 1, variance 2 = a(a + 1); masses 3/256 = 3/256 and 1/64 ≠ 1/128; both recursions of (d) hold in every case, 0 failures | true |
| 2.9 | colours produced by a rain and a drain sweep, shapes (1,1,1), (2,2,1), (2,2,2), (3,2,2), (2,3,1), 400 random each, bonus by exhaustive packing | colour axioms hold in all 2000; Σx ≤ bonus + n·max(−after(n, l), 0) in all, with equality in 164 | true |
| 2.10(a), (b) | first table | first table | true |
| 2.11(a), (b) | J = {0}, A(x) = 1, A(y) = 20 and 2; J = ∅; the scalar case of Wet | 105/121 ≥ 6/7; 3/8 ≥ 0; 0 ≤ c; (2M + 1)/(A(y) + 1) ≤ 8q + q | true |
| 2.12(a)–(d) | one index with mass 1/2; I = ∅; I = {0, 1}, a = 1, k = 1, d = 3 | f(5)/2 on both sides; f(()) on both sides; ρ ≤ (d − j)/(#I + d − j − 1) ⇔ a(#I − 1) ≤ d − j; 1/2 ≤ 3/4 | true |
| 3.13(e), 3.14(c), (f) | the chain rotation ⇒ (a), (b), (c); signs of η; M(s) | reg(q) ≤ gbill(Σx·t(mon), q) ≤ gbill(t(mon), p) ≤ reg(p); −η gives D(s) > #I(T·R(s) + 1) ≥ #I·T·R(s) + N for #I ≥ N; M(s) > 0 follows from x < baseline(β) ≤ baseline(β + η·1_s) ≤ x + η·M(s) | consistent with 1.4, 2.12(d), 3.13 |
| 3.15(a), (b) | E = 0, D = (1, 2); the empty cell; {k₁ > 0} | Λ((1, 2)) = 1/2, both error integrals tend to 0, limit a/2; ∅ by the cuts (x, −1) and (−x, −1); Λ({‖k‖ > ε}) = √(2π)·E‖g‖/ε from the definition of Λ in the supplier; D(s) ⊆ {k₁ > ϱ} has mass ≤ 1/ϱ | true |
| 3.16 | the estimate of the route with η = 1/T | upper shift needs mass + o(1) ≤ −δ + mass + 2δ; lower shift needs mass − R ≥ δ + 1/T + o(1), given by δ < (mass − R)/3 and 1/T ≤ δ; T·payoff(R, q, h/T) = payoff(R, q, h); t_i = 2, p = 3: 2e ≥ (1/2)·log 3 = 0.549306 | consistent with 3.14(f), 3.15(b), 1.5(b) |

**Library declarations opened (OAI26lib, read as text).** Apex/Pivot.lean: Bound, Spin, Leads, Step, Stable, fixed, two; Apex/Register.lean: mult; Apex/Loss.lean: eventually_loss; Burke/Route.lean: Route, Packs, bonus, Packs.le; Burke/Storm.lean: Patch, win, gather; Burke/Sky.lean: Wet, storm; Burke/Geom.lean: ratio, geom, iid; Burke/Survey.lean: geom_le, survey; Burke/Draw.lean: dominate; Gas/Yield.lean: yield_est; Burn/Hydro.lean: Hydro; Burn/Hot.lean: hydro; RankCircuits/ScoreSector/Slice.lean: sector_le_of_hist (for any real function w, as 3.13(f) says); RankCircuits/Aero/Chipped.lean: engine, engine_empty. Each states what the section that cites it states, with the same hypotheses (`hydro` takes `CharZero L`, a nominal datum and a representative; `yield_est` takes the loss hypothesis at the price's absolute value).

**Pinned declarations.** Mathlib: `MvPolynomial.coeff_mul`, `Finsupp.weight`, `MonomialOrder.degree_mul` (with `NoZeroDivisors`, as the Comparison of 1.1 says), `Sym.card_sym_eq_choose`, `Nat.multinomial`, `Finset.sum_pow_eq_sum_piAntidiag`, `Nat.Prime.sub_one_mul_multiplicity_factorial`, `IsCompact.exists_isMinOn`, `Nat.sSup_mem`, `ProbabilityTheory.geometricMeasure` (mass (1 − p)^n·p for p ≠ 0, the point mass at 0 for p = 0), `hasSum_coe_mul_geometric_of_norm_lt_one`, `hasSum_choose_mul_geometric_of_norm_lt_one`, `one_add_mul_le_pow` (for −2 ≤ a), `MeasureTheory.tendsto_integral_of_dominated_convergence`. Tau Ceti, `TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean`: `Matrix.abv_det_le_prod_of_le` (rows), `Matrix.abv_det_le_prod_of_le'` (columns), `Matrix.abv_det_eq_one_of_mul_eq_one` (with `Nontrivial R`, which a field has). No pinned declaration states the bound with weights on rows and columns, the attainment for weighted max-norms, or the exchange of geometric variables; the three headline statements have no counterpart at the pins.

**Supplier units.** PadicFunctionalAnalysis §1.5: the elimination step recomputed (c_i\|x_i − λ(y_i − z_i)\| ≤ max(‖x‖_c, c_k\|x_k\|) = ‖x‖_c); Checks: norms 1, 2, 2 on the line over ℚ with the trivial value; 2 − √2 over ℝ. CompactOperators §1.8: each Leibniz term has norm at most ∏ a_(π i)·b_i = ∏ a_i·b_i; Check [[1, 1], [p, 2p]] has \|det\| = 1/p = the bound; σ^max(t, 0) ≤ σ^t gives the minor form; §1.1 of that roadmap asks for "the two-sided bound used in §4.4" without stating it, so the unit duplicates nothing. QueueingNetworksAndReversibility §3.5: involution and masses as in 2.8; second Check P − max(z(v_0), z(h_0)) − z(b_00) recomputed; the Lean statement needs `p l ≠ 0` because of Mathlib's value at 0; Sep09 Lemma 2.3 has ratios q/(1 − r), 1 − r and q, whose product relation is the rate condition, and its map is the exchange. The three ids are the next free ones on main (1.4, 1.7 and 3.4 are the last units of the layers); each unit has the form of the last unit of its layer.

**Supplier citations.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PadicFunctionalAnalysis Layer 1, its last section (§1.5 in the route) | the unit this package adds; main ends at §1.4 | yes: attainment on affine subspaces, any nonarchimedean valued field, positive weights | N01 |
| 1.3 | CompactOperators Layer 1, its last section (§1.8 in the route) | the unit this package adds; main ends at §1.7 | yes: ultrametric normed commutative ring with ‖1‖ = 1, which a field with an absolute value is | |
| 2.8 | QueueingNetworksAndReversibility Layer 3, its last section (§3.5 in the route) | the unit this package adds; main ends at §3.4 | yes | C01 |
| 2.12 | StochasticOrders §§2.1 and 2.3 | main | yes, for the second route of (a) | |
| 3.13 | ArithmeticTensorProductFormulaPartII §§3.2, 5.1, 5.2, 6.1, 6.2 and 6.3 | open head | yes: prices at a width (3.2(b)); flat trials and the sector price (5.1); the two rules of 5.2(d); devices, bundles (6.1); bills, ≤, ≡, stocks (6.2); the finite-sum rule of 6.3(a), the tap rules (c), the bundle rules (d) | |
| 3.13 | PressureLawsAndTaggedPacketsPartII §3.10 | open head | yes: assets over a commutative algebra, sum, coin, ledgers | |
| 3.14 | ArithmeticTensorProductFormulaPartII §§5.1 and 5.3 | open head | yes: 5.3(e) with the n-th power | C03 |
| 3.15 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | open head | yes: cells and admissible cuts; Λ as an image of Gaussian times Lebesgue, Λ({⟨x, ·⟩ > c}) = 1/c | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.5 | open head | yes for 1.1 and 1.5 (core, splits with a lower pair, tapes, used, engines, tapBill); 1.2 seen by its heading "Configurations" only | |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §§1.2 and 1.3 | open head | yes: windows in 1.2(a); the row names, an infinite set | |
| 3.15 | ArithmeticTensorProductFormulaPartII §6.1 | open head | yes: pairs, books, profiles b + ⟨y, k⟩ | |
| 3.16 | PressureLawsAndTaggedPacketsPartII §§1.5, 2.6 and 3.10 | open head | yes: representatives and modes; inner data, "the inner data of charge 1 whose absolute value is the norm of L are exactly the data fin(v)"; 3.10(a) with the board limit in its route | |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §1.3 | open head | yes | |
| 3.16 | ArithmeticTensorProductFormulaPartII §§6.1, 6.2 and 6.7 | open head | yes: masks, models, billed pairs and thermal values | |
| 2.7, 2.11, 2.12, 3.14, 3.15 (sentence after the line) | ActivationOfProjectedProductsPartII §4.14(d) | nowhere | — | R01 |

Compared only, each opened on main: GroebnerGeometry §1.9, KPZUniversalityClassDictionary §3.2, SubspaceTheorem §9.2, CompactOperators §§1.1 and 4.4. Named in the chain of the consumers and opened: PressureLawsAndTaggedPackets §2.1 (WAPI), ArithmeticTensorProductFormulaPartX §2.5.

**Headline theorems and padding.** Headlines: the hydro theorem 3.16 and the yield estimate 3.14(f) (not statable, both named in the module docstring with the carriers they lack), averaging under two spins 1.3(d), the multinomial loss 1.5(b), the storm estimate 2.10(b) (stated). No declaration of `Suggested.lean` follows by one tactic or one library lemma, restates a definition as a theorem, or mirrors a Check; the 15 definitions are those the three statements use. No `set_option`, no `lemma`, no sorry'd data, four Mathlib module imports.

**Policy.** The pull request changes the package folder only (README, `Suggested.lean`, `metadata.toml`, `additions.json`, three units, one report). No pull-request number, process word or machine path in the README, the Lean file or the units.

**Dependency check.**

```
depcheck: 110 roadmaps, 505 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Both are clean because the supplier of R01 stands on no line they read.

**Ownership against open work.** Searched by object in the roadmaps on main and the open heads listed for this pass: weighted max-norms (only the c ≡ 1 descent of ArithmeticTensorProductFormulaPartIII, N01), determinant bounds over ultrametric rings (row and column forms only), exchanges of geometric variables and last passage with geometric weights (none), leading terms for a weight (GroebnerGeometry §1.9, another convention, over a domain). No declaration of `Suggested.lean` has the fully qualified name of a declaration of another roadmap.

**Filed text, section by section.** The opening paragraphs and §§1–17 of board issue 41537 were set beside the Summary, the Conventions and sections 1.1–3.17. Statements (a)–(f) of every section are carried as filed, with (d) of §1 and the existence form of §16 added beside them; the statuses T1, T2, definitions and "proved in the collection's Lean development" are as filed; the three filed additions are written as units at the ends of their layers, the content of clauses (i)–(iv) of the third kept (C01 is about their labels); "Wet(l, m, n, a, b, q)" of §10 is reworded as the storm condition, "scene" of §13 as the gas bill and "bank" as bundle asset; citations follow the suppliers' present ids. The citation of Part II §14(d) is carried as filed, so R01 is no departure: it is a finding on the citation itself, and its repair states the filed definitions here.

Filed text: 18 sections compared; departures: none

## Not verifiable

- The routes of 3.13, 3.14 and 3.16 (status T2) beyond their statements: I opened the declarations that carry the statements (`sector_le_of_hist`, `yield_est`, `Hydro`, `hydro`, `engine`, `engine_empty`) and checked the arithmetic of the routes against 1.4, 1.5(b), 2.12(d) and 3.15(b); the intermediate library steps (Gas/Cylinder.lean, Gas/Winder.lean `splice`, Burn/Board.lean, Burn/Vent.lean, Aero/Rise.lean) were not read.
- No Lean was run in this pass: that the file elaborates is not re-established here. I compared the source of each declaration, binder by binder, with its README statement.
- PressureLawsAndTaggedPacketsPartII §1.2 was seen by its heading only.

## Source issues

- none

## For the human reviewers

- Licence: `Spin`, `Spin.Leads`, `Route`, `Packs`, `bonus`, `Patch`, `Patch.win` in `Suggested.lean` keep the names, fields and statements of openai/math, `lean/OAI/NumberTheory/EllipticRank/Apex/Pivot.lean`, `Burke/Route.lean`, `Burke/Storm.lean` (Apache-2.0; the files carry no copyright line).
- Licence: the unit for QueueingNetworksAndReversibility cites lecture notes from their author's university page (Sep09, version of 2009), not a refereed publication, for the exchange lemma it also proves.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "42ba11cbbbfb5901ac7aae5f75c9c29ff424497d", "job": "RT-ActivationOfProjectedProductsPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
