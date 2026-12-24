<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44553#issuecomment-8029099524 -->
Red team round 2 pass a (claude) of 373a538

Verdict: accepted

**Source independence:** 16 passages compared with 3 sources in this pass (6 docstrings of OAI26lib in Hydro.lean, Cage.lean, Shape.lean, Lead.lean and Pivot.lean against 3.15, 2.18, 1.1 and 1.3; 7 passages of OAI26TSF, Definitions 8.44, 8.48, 8.51, 8.52, 8.53, Theorem 8.45 and the Wishart estimate, against 3.17; 3 of Sep09 against 2.8 and the unit), none shared beyond identifiers and formulas; largest share OAI26lib, about 218 of about 236 locators; contents compared with OAI26lib (its files in import order): independent, since each section gathers between one and five files and the order is the one the `*Needs:*` lines force (1.4 on 1.1–1.3, 2.10 on 2.8 and 2.9, 2.11 on 2.10, 2.12 on 2.11, 3.14 on 2.12 and 3.13, 3.16 on 1.5 and 3.13–3.15); a roadmap of one development's theorem cites that development most.

**Research link:** 3.16 is the engine bound behind the activation inequality that OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, Theorem 8.45 with Sections 8.6.2–8.6.3, uses; 2.8 is the Burke property of last passage with geometric weights (Seppäläinen 2009, Lemma 2.3). Rests on the README's Summary and 3.17 and on both texts, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the four headlines are declarations of openai/math read at commit 25d68c0 (`hydro`, `two`, `eventually_loss`, `storm`); it meets the tests of published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (nonarchimedean linear algebra, combinatorics, discrete probability). No cited author matches the pull request's author. The lowest sections rest on Mathlib alone.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

Second pass. No finding (P1 or P2); three small corrections and four format notes, none blocking. Every finding and remark of the first round is repaired at this head or settled with a reason that holds, and the repairs introduced no error. The whole README (704 lines), the whole `Suggested.lean` (215 lines), the three units under `additions/` and the Lean unit were read again and recomputed.

## The first round, remark by remark

| first-round remark | state at this head | witness |
| --- | --- | --- |
| pass a F01 = pass b F01: chunks, fleets, Wet and payoffs cited from a section of ActivationOfProjectedProductsPartII that no text has | repaired | New section "### 2.18 Chunks, fleets, wet rates and payoffs" (README lines 398–417) states the definitions, with the sentence "These definitions belong to the subject of the planned ActivationOfProjectedProductsPartII, in its layer on activation problems and certificates (the family's Part II §14(d)); they are stated here because 2.7, 2.11, 2.12, 3.14, 3.15 and 3.16 are stated with them." §2.18 stands on the `*Needs:*` lines of 2.7, 2.11, 2.12, 3.14, 3.15 and 3.16 and in both Dependencies paragraphs; no citation of that roadmap with a section id of its own remains, and the contract block for it is gone. I compared 2.18 with the library's `Chunk.Wet`, `Chunk.payoff`, `Fleet.Wet` and `Fleet.payoff` (OAI26lib, AX/Shape.lean): the same four conditions, the scalar case with l = m = 1 and Σ_j R(x_ij) ≤ 4q·R(y_ki), the matrix case with n ≤ q²l and l(a + b) ≤ mb, payoff (1 − 20q)·Σ R(x_ij), and the fleet forms chunk by chunk. |
| pass a C02 = pass b C01: "clauses (ii)–(iv)" of a unit without clause labels | repaired | Route of 2.8 (line 288): "the statement on the exchange, the bullet *Sweeps* and the bullet *Heights*"; the contract (line 698) uses the same three labels, which the unit carries. |
| pass a C03 = pass b C03: `*Needs:*` of 2.10 and 3.14 | repaired | Line 334: "*Needs:* §§2.6, 2.8 and 2.9."; line 505 adds "ArithmeticTensorProductFormulaPartII §§5.1, 5.3, 6.1, 6.2 and 6.3"; both Dependencies paragraphs agree. |
| pass a C04: a normed-ring statement applied to a field with an absolute value | repaired | Route of 1.3(b) (line 138): "K with \|·\| is one through Mathlib's `WithAbs.normedField`, whose norm is \|·\| (`WithAbs.norm_eq_apply_ofAbs`), ultrametric because \|·\| is nonarchimedean." Both declarations exist at the pin (`Mathlib/Analysis/Normed/Field/WithAbs.lean`, `Mathlib/Analysis/Normed/Ring/WithAbs.lean`), the second stating `‖x‖ = v x.ofAbs`. |
| pass a C05: Seppäläinen's Lemma 2.3 cited for more than it states | repaired | Route of 2.8: "(for ratios in (0, 1), Sep09, Lemma 2.3, p. 11, …)"; the unit says "for ratios in `(0, 1)` this equality in law is …"; the docstring of `geometricExchange_involutive_map_pi` cites the lemma for three variables with ratios in (0, 1) only. The lemma (Sep09 line 555) takes 0 < r < p < 1, which gives exactly the triples of ratios (q/(1 − r), 1 − r, q) in (0, 1) with the third the product of the first two. |
| pass a N01: "the discrete output theorem" | repaired | The unit now reads "This is the output property of a geometric queue in the form of sweeps". |
| pass b C02: Scope said "compared with 2.8" and "compared with 1.3" | repaired | Boundaries (line 639) now describe KPZUniversalityClassDictionary §3.2 as a semi-discrete counterpart and the row bound as standing in the route of SubspaceTheorem §9.2; I opened both (§3.2 "Last passage values"; §9.2 has `v (det A) ≤ ∏_i max_j v (A i j)` for nonarchimedean `v`). |
| pass b N02: "Part IV §8(b)" in the chain | repaired | Line 610: "an id written Part IV §n or Part V §n is one of the family's numbering of those planned roadmaps". |
| pass a N02: two `*Needs:*` lines cite a layer and "its last section" | no edit, settled | The reason given holds: the three sections are not on main, and a `*Needs:*` line with their exact ids does not resolve against main today. The lines take the ids when the units are applied. |
| pass a C01 = pass b N01: PadicFunctionalAnalysis §1.5 has two adders | no edit, settled | Still so at this head: see N01 below. |

## C01 — The Scope paragraph pairs the two Tau Ceti determinant bounds with the cases a ≡ 1 and b ≡ 1 in the reverse order

A reader who checks the sentence against the library finds the cases the other way round. In "Already in the library" (line 634) the README lists `Matrix.abv_det_le_prod_of_le`, `Matrix.abv_det_le_prod_of_le'` and says "the first two are the cases a ≡ 1 and b ≡ 1 of CompactOperators §1.8". At the pin (`TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean`) the first is the row form, `abv (A i j) ≤ b i` giving `abv A.det ≤ ∏ i, b i`, which in the notation ‖M_ij‖ ≤ a_i·b_j of §1.8 is the case b ≡ 1; the second, with `abv (A i j) ≤ b j`, is the column form, the case a ≡ 1. The unit itself has the order right ("With `b ≡ 1`, and with `a ≡ 1`, this is the row and the column bound"). Write "the cases b ≡ 1 and a ≡ 1".

## C02 — Three roadmaps that have no text are spoken of in the present tense as owners

ActivationOfProjectedProductsPartII, PartIV and PartV exist on the board only as filed targets, with no design and no README, and are in no merge order; the README says "planned" for them in most places (Conventions, 2.18, Downstream consumers), and not in three. The Summary (line 3) says "the activation inequality that ActivationOfProjectedProductsPartII states", "ActivationOfProjectedProductsPartIV turns that bound into banks at every prime" and "ActivationOfProjectedProductsPartV carries a bank at the prime 2 to the inequality"; the first Boundary (line 637) says that banks, beacons and the radar "belong to ActivationOfProjectedProductsPartIV and ActivationOfProjectedProductsPartV"; and 3.17, difference 1 (line 582), speaks of "the inequality that defines a bank in ActivationOfProjectedProductsPartIV". A reader who looks for those texts finds none. Add "planned" (or "is to state", "is to turn") in the three places, as line 637 already does for Part II in its second half. No statement of this roadmap rests on them.

## C03 — The asset form of 3.13 speaks of L^α, and 3.13 has no L

Section 3.13 opens with "Let K be a field with a nonarchimedean absolute value" and takes assets "with values in a commutative K-algebra A", then says "For A = L^α these are the ledgers of that section" (line 439); the Conventions bullet on assets (line 40) also says K-algebra, while the supplier (PressureLawsAndTaggedPacketsPartII §3.10) and this README's own contract (line 668) say L-algebra, for the field L that carries the absolute value. The K of 3.13 and 3.14 is the L of 3.15 and 3.16, as the route of 3.16 uses it ("an asset z with values in L[X_slots]"). One clause in 3.13 would say so: "in 3.15 and 3.16 this field is L; for A = K^α these are the ledgers of that section".

## N01 — PadicFunctionalAnalysis §1.5 is added by this package and by the open pull request of ArithmeticTensorProductFormulaPartIII

That pull request adds "### 1.5 Descent of max-norm distances" to the same layer (read at its head); the second to merge renumbers its addition and its citations (here lines 137, 202, 612, 623 and 690, and `additions.json`).

## N02 — The Checks of 2.18 use later sections, and its `*Needs:*` line says "nothing beyond the libraries"

The first Check quotes 2.11(b) and the bonus of 2.6, the second 2.11(b), 2.12(d), 3.14(f) and 3.16. They cannot stand on the line (2.11 needs 2.18). A sentence under it, as 3.17 has ("… for comparison only"), would mark them as used by the Checks only.

## N03 — In the route of 3.16 the letter e names two quantities

"for every e > −(Σ_s a·mass(D(s)) + payoff(R, q, h))" (the slack of earn) and, in the next bullet but one, "gives the loss bound with e = δ" (the loss of 3.14(f)), while the Conventions reserve e for the loss. Another letter for the slack would do.

## N04 — When the unit of QueueingNetworksAndReversibility is applied, that roadmap's References has no entry for Seppäläinen's notes

The unit cites them by author, title, year, Lemma 2.3 and (2.19)–(2.21), with the pages this README gives; the entry is a line for the supplier's list of references at the port.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.3 | PadicFunctionalAnalysis Layer 1, its last section (§1.5, the unit of this package) | unit read; main ends the layer at 1.4 | yes: the weighted max-norm attains its infimum on every nonempty affine subspace, over any nonarchimedean valued field | two adders of the id (N01) |
| 1.3 | CompactOperators Layer 1, its last section (§1.8, the unit of this package) | unit read; main ends the layer at 1.7 | yes: ‖det M‖ ≤ Π a_i·b_i, applied to K through `WithAbs.normedField` | |
| 2.8 | QueueingNetworksAndReversibility Layer 3, its last section (§3.5, the unit of this package) | unit read; main ends the layer at 3.4 | yes: the exchange, the bullets *Sweeps* and *Heights* | |
| 2.12 | StochasticOrders §2.1 | main | yes: `StochasticLE` and its test by bounded monotone functions | second route of (a) only |
| 2.12 | StochasticOrders §2.3 | main | yes: products on `Fin n → ℝ` and increasing functions of independent variables | second route of (a) only |
| 3.13 | ArithmeticTensorProductFormulaPartII §3.2 | open head | yes: (b), prices at a width for a nonarchimedean absolute value | |
| 3.13 | ArithmeticTensorProductFormulaPartII §5.1 | open head | yes: histograms, scores, trials, the sector price as a supremum over flat trials | |
| 3.13 | ArithmeticTensorProductFormulaPartII §5.2 | open head | yes: (d), first rule (w′ ≤ w on the support) and second rule (a score d, T = 0 where d < 0, U = T where d = 0) | its route names the reduction to fixed histograms |
| 3.13 | ArithmeticTensorProductFormulaPartII §6.1 | open head | yes: pairs, books, profiles, devices, pure, taps, products, bundles | |
| 3.13 | ArithmeticTensorProductFormulaPartII §6.2 | open head | yes: price, readers, bills, ≤ and ≡, stocks (pure(1) ≤ D, D·D ≤ D) | |
| 3.13 | ArithmeticTensorProductFormulaPartII §6.3 | open head | yes: (a) last rule "likewise for finite sums", (c) taps, (d) bundles | |
| 3.13 | PressureLawsAndTaggedPacketsPartII §3.10 | open head | yes: assets with values in a commutative L-algebra, sum, coin, ledgers | C03 |
| 3.14 | ArithmeticTensorProductFormulaPartII §5.1 | open head | yes | |
| 3.14 | ArithmeticTensorProductFormulaPartII §5.3 | open head | yes: (e), products and P^sec(L^n, Σw, T^⊗n) = n·P^sec(L, w, T), for scores | |
| 3.14 | ArithmeticTensorProductFormulaPartII §§6.1, 6.2, 6.3 | open head | yes: taps, products, bills; (b) stock rules, (c) tap rules | added in the repair |
| 3.15 | PressureLawsAndTaggedPackets §1.1 | open head | yes: scenes, frames, M_F = ℝ ⊕ E, site_F, cells with the cut by (x, c), c ≠ 0 if 0 ∈ U | |
| 3.15 | PressureLawsAndTaggedPackets §1.2 | open head | yes: Λ as the image of Gaussian × Lebesgue under (g, r) ↦ (√(2π)/r)·g; Λ({⟨x, ·⟩ > c}) = 1/c | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §1.1 | open head | yes: sites, core(r) = (r, 0), Step | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §1.2 | open head | yes: configurations, validity | |
| 3.15 | PressureLawsAndTaggedPacketsPartII §1.5 | open head | yes: splits (a book with lo below the row), signals, tap, split, tapes, used, engines over R at v, tapBill | |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §1.2 | open head | yes: (a), a window is a cell in slab_F(b), a band having 0 < a < b | |
| 3.15 | PressureLawsAndTaggedPacketsPartIII §1.3 | open head | yes: the row names, ℕ ⊔ (ℕ ⊔ ℂ_p ⊔ sequences of splits), infinite | |
| 3.15 | ArithmeticTensorProductFormulaPartII §6.1 | open head | yes: books and their profiles | |
| 3.16 | PressureLawsAndTaggedPacketsPartII §1.5 | open head | yes | |
| 3.16 | PressureLawsAndTaggedPacketsPartII §2.6 | open head | yes: states with t and charge k/t, representatives, modes | |
| 3.16 | PressureLawsAndTaggedPacketsPartII §3.10 | open head | yes: "the inner data of charge 1 whose absolute value is the norm of L are exactly the data fin(v)"; (a) gives E_r over any set R with its value at the empty tape; its route has the ultrafilter on pairs (n, i) | |
| 3.16 | PressureLawsAndTaggedPacketsPartIII §1.3 | open head | yes | |
| 3.16 | ArithmeticTensorProductFormulaPartII §§6.1, 6.2 | open head | yes | |
| 3.16 | ArithmeticTensorProductFormulaPartII §6.7 | open head | yes: billed pairs (σ(y), b/t), thermal values | |

Cited outside the `*Needs:*` lines and opened: PressureLawsAndTaggedPackets §2.1 (WAPI is defined at the end of that section), ArithmeticTensorProductFormulaPartX §2.5 ("Scenes with modular prices", open head), GroebnerGeometry §1.9 ("Weight-initial ideals, refinement and Gröbner cones"), SubspaceTheorem §9.2, KPZUniversalityClassDictionary §3.2, the tilt lemma of ArithmeticTensorProductFormulaPartIII (its §3.9 at the open head) and the registers of PressureLawsAndTaggedPacketsPartXI (open head).

## The pass: Suggested.lean

Eighteen declarations of `Suggested.lean` and two of `additions/geometric-exchanges-and-sweeps.lean`, each read with its binders against the README and against the elaborated types.

| declaration | context | README | instances and values | result |
| --- | --- | --- | --- | --- |
| `IsBoundedAtDepth` | `{K} [Field K] {ι}`, explicit `v p t x` | 1.3 Depth | x = (0, 1), p = (0, 2 log 2): 1 ≤ exp(2 log 2 − t) iff t ≤ 2 log 2 | agrees |
| `Spin` | `v`, `ι` finite, `O` a linear order | 1.3 Spins | A = [[1, 1], [0, 1]], B = [[1, −1], [0, 1]]: AB = 1, entries of absolute value 0 or 1 | agrees; nonarchimedean is a hypothesis of the theorem |
| `Spin.Leads` | as above | 1.3 Leading | that spin, wt(0) < wt(1): leads at 1 iff x = (−1, 1); at 0 iff x_0 + x_1 = 1 | agrees |
| `Spin.IsPivotStep` | as above | 1.3 Pivot steps | p = (0, 2 log 2): C with columns (0, 1), (−1, 1), q = (2 log 2, 0) satisfies the three clauses; q′ = (2 log 2, 1) fails the third at i = 1 (the only leader has depth 0) | agrees; column i is `fun j ↦ C j i` |
| `Spin.IsStable` | as above | 1.3 Stability | u = {p}: not stable (q ≠ p); u = {p, q}: stable, q going to itself | agrees |
| `exists_le_of_two_spins` | every hypothesis in the signature; ι nonempty through `o` | 1.3(d) | ι = {o}: `hrow` gives A = (1), so B = (1), `hcol` gives e ≥ 0, r = p; the exchange spin as s with o = 0 and u = {(log 2, log 2)}: r_j = log 2 = average | true as typed; equals the README |
| `register` | `I` finite | 1.2 | I = {0, 1}, D = 2: (2, 0), (1, 1), (0, 2); I empty: D = 0 only, one member | agrees |
| `registerMult` | `σ`, `I` finite | 1.2 mult | (1, 1): 2; (1, 2): 3; I empty: 1 | agrees |
| `eventually_exp_neg_le_registerMult` | `[CharZero K]`, `hv`, `hk`, `I : Type u` under the eventuality | 1.5(b) | I empty: 1 ≥ 1; k = 0: w = 1 on nonzero integers; ℚ_3, k = 1, t = 2, m = (1, 2): w(3) = 3^(−1/2), needs 2ε ≥ 0.549306, which large t repairs | true as typed |
| `Route` | `l m n` | 2.6 | shape (2, 2, 1): nodes (0, 0), (1, 1), mark (1, 0) satisfies the four fields; nodes (0, 1), (1, 0) fail `nodes_eq`; a mark at column 1 with a node at column 0 only fails `marks_noded` | agrees |
| `Packs`, `bonus` | capacities on `Fin l × Fin n` and `Fin l × Fin m` | 2.6 | l = m = 1, x = (1, 2): y = 3 gives 3, y = 1 gives 1; the set contains 0 and is bounded by Σx | agrees |
| `Patch`, `Patch.win` | `I` any type | 2.10 | l = m = n = 1: win(z) = min(z(x), z(y)) | agrees |
| `geomRatio`, `iidMass` | `I` finite | Conventions | ρ(1) = 1/2, ρ(3) = 3/4, ρ(−1) = 0; masses 1/2, 1/4, 1/8; ρ = 0 gives the point mass at 0 by 0^0 = 1 | agrees |
| `StormCondition` | — | 2.10 | q = 1/10, a = 10, b = 1: needs l ≥ 100n and 11l ≤ m | agrees |
| `storm_estimate` | every hypothesis in the signature | 2.10(b) | q = 1/10: left side −l·n·a ≤ 0 ≤ p; q = 1/100: factor 4/5 | true as typed; equals the README |
| `geometricExchange` (unit) | `[DecidableEq ι]` | unit | (2, 0, 1) ↦ (3, 1, 0) ↦ (2, 0, 1) | agrees |
| `geometricExchange_involutive_map_pi` (unit) | `p : ι → unitInterval`, `p l ≠ 0`, i, j, k distinct | unit | Mathlib's `geometricMeasure p` has mass (1 − p)^n·p for p ≠ 0; ρ = (1/2, 1/2, 1/4): 3/256 = 3/256; ρ = (1/2, 1/2, 1/2): 1/64 ≠ 1/128; p_i = p_k = 1: states of positive mass are fixed | true as typed |

Headline theorems of the README: the hydro theorem 3.16, averaging under two spins 1.3(d), the storm estimate 2.10(b), the multinomial loss 1.5(b). Three are stated; the first and the yield estimate are named in the module docstring with the carriers they lack, and the pinned Tau Ceti has none of them (no scene, engine, tap bill or sector price). No declaration is padding: each definition is used by one of the three theorems, and none of the three follows from the library in a step (the pinned row and column bounds for determinants do not give 1.3(d)).

## The pass: README statements

| statement | instances tried | values on each side | result |
| --- | --- | --- | --- |
| 1.1(a)–(d) | ℤ/4, p = 1 + 2x; zero weight on {x, y}; the zero ring | p² = 1; under the definition x + y leads with neither variable, under the strict variant (x + y)² would lead at xy with coefficient 2; in the zero ring 1 = 0 | holds; (d) needs only x < y ⇒ x + z < y + z |
| 1.2(a)–(d) | I empty, n = 0, 1; I = {0, 1}, D = 2; I = {o} | C(0, 0) = 1, C(0, 1) = 0; C(3, 2) = 3, mult 1, 2, 1; folding coefficient 1 at X_0² in the three cases; both tilts the identity | holds |
| 1.3(a), (b) | the exchange spin from p = (0, 2 log 2), (2 log 2, 0), (log 2, log 2) | q = (2 log 2, 0) with det C = 1 and Σq = Σp; the other two go to themselves; reverse bound, both inequalities of the total, lower bound and truncation rederived | holds |
| 1.3(c), (d) | m = (r + q)/2 | f_m ≤ (f_r + f_q)/2 ≤ f_r, strict at t = m_k; energy(m) < energy(r); q_i ≤ max p from truncation at t = max p; in (d) r_o = max r and exp(−e) ≤ \|B_t(j, o)\| ≤ exp(r_j − r_o) | holds |
| 1.4 | I = {o}; the reduction to 1.3(d) | (entry_t, entry_t, w∘expo) is a spin; a leader x at m gives Σ_n x_n·t(mon(n)) = Σ_m′ (Ax)_m′·mon(m′), which leads with expo(m) | holds |
| 1.5(a), (b) | (2, 4), (2, 7), (3, 9); 𝔽_p(T); ΣM ≤ 0 | defects 1, 3, 1/2; mult = p = 0; any δ works | holds; characteristic 0 needed |
| 2.6 | l = m = 1; n = 0 | min(Σx, y); 0 | holds |
| 2.7(a)–(c) | chunk (2, 2, 1), β = 10; the empty route | det = X_(y_00)X_(x_10)X_(y_11) − X_(y_10)X_(x_10)X_(y_01), weights 11 and 101; ok(0, 1); levels s·(#N_r + marks) + e·marks = s·\|path\| + e·marks | holds |
| 2.8(a) | a = 1; a < 0 | mean 1, second central moment 2; 2(a + 1)² − (3 + 2a)a + a² − 2 = a(a + 1); point mass | holds |
| 2.8(b)–(d) | the exchange (2, 0, 1); ρ_i = 0; l = 2, m = 1 rain; l = m = 1 drain | 3/256 on both sides; with ρ_i = ρ_k = 0 the states of positive mass are fixed; L(1, 2) = P − z(v_0) − z(v_1) + min(z(v_1), z(b_10)) = min(L(0, 1), L(0, 2) + z(b_10)); drain L(1, 1) = P − max(z(v_0), z(h_0)) − z(b_00) | holds |
| 2.9 | l = m = n = 1, x = y = 1 | after(1, 1) = −1; 1 ≤ 1 + 1 | holds; a marked column at a positive level has u ≤ after(0, i + 1) = before(m, i + 1), so it carries a node |
| 2.10(a) | q = 1/10, a = 10, b = 1 | 11/24 = 11/24, 10/11 = 10/11 | holds |
| 2.10(b) | the chain; the colours | (1 + q)c₀ − (1 − q)d₀ ≤ 2qla·(1 + q)(2 + q)/(1 + 2q) ≤ 8qla; nU, (C + 1)/q, (D + 1)/q ≤ 2qla each; total 14qla; −after(n, l) = drains + exit − drops with the drain sweep started at the last top height | holds |
| 2.11(a), (b) | A(x_0) = 1, A(y) = 20 and 2; A(y) = 0; the scalar case | 105/121 ≥ 6/7; 3/8 ≥ 0; −2M² ≤ c; (2M + 1)/(A(y) + 1) ≤ 8q + q | holds |
| 2.12(a)–(d) | one index with mass 1/2; I = {0, 1}, a = 1, k = 1, d = 3; k = 0 | f(5)/2 on both sides; 1/2 ≤ 3/4; 1 ≤ 1; ρ(a) ≤ (d − j)/(#I + d − j − 1) iff a(#I − 1) ≤ d − j | holds |
| 2.18 | R = (4, 100), t = 25; R = (100, 100), t = 1; n = 0; scaling | 80 ≤ 250000/2601 ≈ 96.12; 80 > 10000/201 ≈ 49.75 and not wet; payoff 0; both cases homogeneous in R | holds; the two Checks are right |
| 3.13(a)–(f) | monomials; I = {o}; rotation stability | (a) an equality; (e) follows from (d); reg(q) ≤ gbill of the combinations at q ≤ gbill of the tilted monomials at p ≤ reg(p) by (a), (b), (c) in turn | consistent with the cited rules |
| 3.14(a)–(f) | η = 0; signs of η; a fleet with no entries | hypothesis of (c) false at η = 0; η < 0 gives D(s) > #I·z; (c) at ±η forces M(s) > 0, the loss at pure_o forces e ≥ 0, so x − e < baseline(β) ≤ gross | consistent |
| 3.15 Definition | against the library's `Hydro` (OAI26lib, AX/Burn/Hydro.lean); the constant engines | blank and earn agree clause by clause, the frame being one of S; +∞ is a hydro engine, 0 is not | the class is neither empty nor everything |
| 3.15(a), (b) | E = 0, D = (1, 2), ϱ = 1; D = ∅; a > A_n | limit a/2; the empty cell by two opposite cuts, limit 0; for a > A_n the bill at level n is infinite and the statement is about n → ∞ only | holds |
| 3.16 | p = 3, t_i = 2; the estimate | 3^(−1/2) ≈ 0.577350, 2e ≥ 0.549306; with x = fee + Σ a·mass − δ, M(s) = (mass + 2δ)T, η = 1/T, e = δ: gross ≥ fee + Σ a·mass + payoff(R, q, h) − 2δ, using T·payoff(R, q, h/T) = payoff(R, q, h) | consistent |
| unit PadicFunctionalAnalysis §1.5 | ℚ trivial, c = (1, 2); ℝ ⊇ ℚ, c = (1, √2) | norms 1, 2, 2; minimum at 2 − √2, irrational; the elimination step keeps ‖x‖_c since \|λ\|c_i\|y_i − z_i\| ≤ c_k\|x_k\| | holds |
| unit CompactOperators §1.8 | ℚ_p, [[1, 1], [p, 2p]], a = (1, 1/p); ℝ, [[1, 1], [−1, 1]] | 1/p = 1/p, also at p = 2; 2 > 1 | holds |
| unit QueueingNetworksAndReversibility §3.5 | as 2.8; ρ_i = ρ_k = 0 | as 2.8 | holds |

## Checks of the direction and of the sections

```
depcheck: 112 roadmaps, 510 edges, 0 problem(s)
```

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
sections: 0 finding(s) against 17979b3269ea (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

## Verified sound

- Declarations read: 20 (18 of `Suggested.lean`, 2 of the Lean unit). Targets read: 18 sections (1.1–1.5, 2.6–2.12, 2.18, 3.13–3.17) with their lettered clauses and the Definition of 3.15, and the three units. Checks recomputed: 33 of the README (the two new ones of 2.18 among them), the 5 witnesses of the Conventions and the 7 of the units; none false, none vacuous. Sibling citations checked: every one on a `*Needs:*` line (the table above) and 7 outside them.
- Locators verified: OAI26TSF, Definition 8.44, Theorem 8.45 and the Wishart estimate on p. 204, Section 8.6.2 on p. 207, Definition 8.48 on p. 209, Section 8.6.3 and Definitions 8.51, 8.52 on p. 213, Definition 8.53 on p. 215, each page read from its running head; Sep09, (2.19) on p. 10 and (2.20), (2.21), Lemma 2.3 on p. 11; OAI26lib, the declarations of AX/Shape.lean, AX/Burn/Hydro.lean and AX/Burn/Cage.lean named in 2.18 and 3.15, `two` of AX/Pivot.lean against 1.3(d), and the use of the hydro theorem in AX/Bank/Earn.lean and AX/Bank/FromScene.lean that the Downstream consumers name.
- Library names at the pins: the Mathlib names of the `*Needs:*` lines and contracts exist at the pin, and the 17 I opened carry the statements the README gives them (among them `Finsupp.weight`, `MvPolynomial.coeff_mul`, `Sym.card_sym_eq_choose`, `Finset.sum_pow_eq_sum_piAntidiag`, `Nat.Prime.sub_one_mul_multiplicity_factorial`, `Nat.sSup_mem`, `IsCompact.exists_isMinOn`, `one_add_mul_le_pow` with −2 ≤ a, `ProbabilityTheory.geometricMeasure` on `unitInterval`, `WithAbs.normedField`, `WithAbs.norm_eq_apply_ofAbs`), and the three Tau Ceti lemmas are in `TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean`, `Matrix.abv_det_eq_one_of_mul_eq_one` with `[Nontrivial R]` as the contract says. No pinned declaration states the weighted two-sided determinant bound, the attainment for weighted max-norms or the exchange of geometric variables.
- Ownership: no second owner on main or at the open heads for the objects of 2.18 (the definitions are in no roadmap text; the three sibling parts are filed targets only), for hydro engines, pivot steps, registers and tilts, or for the three units. `IsStable` of Mathlib's root namespace does not clash with `Spin.IsStable` in the roadmap's namespace.
- Policy: the pull request changes only the package folder; no `set_option`, no `lemma`, no sorry'd data, no pull-request number, process narrative, machine path or line-number locator in the README, the Lean file or the units; every section has a Locators line and a `*Needs:*` line; no list of another roadmap's sections after a singular opener.
- Units: each is the next free id of its layer on main (1.5, 1.8, 3.5), in the form of the layer's last unit, with a needs line and no record line or gap; `additions.json` has one record for each of the three planned statements.
- Filed text: 17 sections compared, with the scope, statuses, notation, "Why it matters" and sources paragraphs (board issue 41537); departures: none. The rows `corrected:` of the first repair (the opening paragraph "Owned elsewhere and not restated: Part II §14(d)", and the `Needs` of §§7, 11 and 15) were checked against the first-round finding they name and against the library's AX/Shape.lean: 2.18 states exactly the filed content. Statuses T1 and T2 are as filed. The filed numbering of other roadmaps follows their texts (PressureLawsAndTaggedPackets §2.1 for the filed §4, ArithmeticTensorProductFormulaPartX §2.5 for the filed §5).

Source independence: 16 passages compared with 3 sources in this pass (6 docstrings of OAI26lib in Hydro.lean, Cage.lean, Shape.lean, Lead.lean and Pivot.lean against 3.15, 2.18, 1.1 and 1.3; 7 passages of OAI26TSF, Definitions 8.44, 8.48, 8.51, 8.52, 8.53, Theorem 8.45 and the Wishart estimate, against 3.17; 3 of Sep09 against 2.8 and the unit), none shared beyond identifiers and formulas; largest share OAI26lib, about 218 of about 236 locators; contents compared with OAI26lib (its files in import order): independent, since each section gathers between one and five files and the order is the one the `*Needs:*` lines force (1.4 on 1.1–1.3, 2.10 on 2.8 and 2.9, 2.11 on 2.10, 2.12 on 2.11, 3.14 on 2.12 and 3.13, 3.16 on 1.5 and 3.13–3.15); a roadmap of one development's theorem cites that development most.

Research link: 3.16 is the engine bound behind the activation inequality that OpenAI (2026), *Finiteness of Tate–Shafarevich groups of abelian varieties over number fields*, Theorem 8.45 with Sections 8.6.2–8.6.3, uses; 2.8 is the Burke property of last passage with geometric weights (Seppäläinen 2009, Lemma 2.3). Rests on the README's Summary and 3.17 and on both texts, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): the four headlines are declarations of openai/math read at commit 25d68c0 (`hydro`, `two`, `eventually_loss`, `storm`); it meets the tests of published mathematics, personal mathematics and importance for this unrefereed source. Field: mathematics (nonarchimedean linear algebra, combinatorics, discrete probability). No cited author matches the pull request's author. The lowest sections rest on Mathlib alone.

## Not verifiable

- The routes of 3.13, 3.14 and 3.16 are outlines (status T2) whose detailed proofs are in library files; I checked the statements against the cited supplier rules and the arithmetic of the estimate of 3.16, and took the intermediate steps (the splice, the vent, the reduction to equal histograms) on the library's word, as the status says.
- The declaration names of the library files not opened in either round (Register, Twist, Valuation, some Burke and Gas files, the RankCircuits files): not checked.
- ActivationOfProjectedProductsPartII, PartIV and PartV have no text; the chain of the Downstream consumers was compared with the filed scope paragraph only.
- Nothing was built in this pass: the Lean statements were read against their elaborated types, not elaborated anew.

## Source issues

- none

## For the human reviewers

- **Licence.** `exists_le_of_two_spins`, `eventually_exp_neg_le_registerMult` and `storm_estimate` restate `two` (Pivot.lean), `eventually_loss` (Loss.lean) and `storm` (Burke/Sky.lean) of openai/math under other names; that repository is Apache-2.0 with the copyright placeholder unfilled.
- **Scope.** The Summary (README line 3) names as end goals zeros of elliptic L-functions on the central line, rank equal to order of vanishing and finiteness of Ш, each "from named inputs"; no statement of this roadmap involves them.
- **Licence.** Sep09 is a set of lecture notes on its author's page, not a refereed text; it is cited for one lemma, which the unit added to QueueingNetworksAndReversibility proves by its own route.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "373a5384c1a0e99026ab2c20fba391b064cbc454", "job": "RT-ActivationOfProjectedProductsPartIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
