# Review of ExtractionOfGaussianFlags (pull request #9330 at 3e066a8)
**Verdict:** accepted

**Summary.** Accepted: a second full reading of the same head found no false or unsupported statement. Every one of the 14 sections agrees, clause by clause, with the declarations its locator names in the collection's Lean files; the manuscript locators are on the printed pages cited; and the Checks and constant comparisons I recomputed hold. The head is the one the previous review read, so its two small corrections and one format note are not yet repaired and are repeated here, none blocking: the description calls the five HyperfiniteLengthCategories suppliers consumers, and the mesh sentence of 3.10(d) drops a ≤ b. Two points are left for a human: the merge order relative to that family, and a licence question on the two Lean definitions.

## C01 — The description calls every roadmap the README names off main a consumer, but five of them are suppliers that are not yet in the repository

The description still says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." HyperfiniteLengthCategories and its Parts II, III, IV and VI are neither: the README cites their sections some 200 times, every *Needs:* line except that of 2.8 names them, and they stand earlier in the merge order, yet they are neither on main nor in an open pull request (their text exists only as accepted designs on the board), and the merge-order paragraph lists none of them. A reader of the description concludes that the pull request can merge once the listed ones have.

A sentence that would be right: "HyperfiniteLengthCategories and its Parts II, III, IV and VI, which every section but 2.8 cites, are not yet in the roadmap repository and must reach it before this pull request merges; the other roadmaps the README names that are neither on main nor listed below are consumers."

## C02 — The mesh sentence of 3.10(d) leaves out the hypothesis a ≤ b (and G-moderate a, b) that its construction needs

The last sentence of 3.10(d) (line 351) reads "For d > 0 with 1/d G-moderate, mesh(a, b, d) = uniform(a, b, max(⌈(b − a)/d⌉, 1)) has mesh (a, b, min(b − a, d/2), d)", with no condition on a and b; the sentence before it gives uniform only for G-moderate a ≤ b. Read without that condition it fails: for (a, b, d) = (1, 0, 1), ⌈−1⌉ = −1, n = 1, and line(1, −1, 1) = {0, 1} has lo = 0, not a = 1. The collection's `mesh` and `mesh_spec` (RC/Flags/Mesh.lean) take a ≤ b as an argument, and the route of (d) uses it where ⌈x⌉ ≤ 1 gives b − a ≤ d as a width. Begin the sentence "For G-moderate a ≤ b and d > 0 with 1/d G-moderate".

## N01 — The *Needs:* lines give the HyperfiniteLengthCategories roadmaps by name only and point to the layer's Dependencies for the sections

The section-level edges to those five roadmaps are written, signed, only in the three Dependencies paragraphs. Once the family has text in the repository, the signed sections can stand on each *Needs:* line, as StandardDistributions §1.13 and StochasticOrders §4.6 already do in 1.2 and 2.6.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) composite rule, entry order | I = J = K = {1, 2}; m(1, 2) = n(2, 1) = id, other entries 0 | Σ_j n(k, j)∘m(j, i) is id only at (2, 2); roles exchanged: id only at (1, 1); `entry_comp` has the README's order | true | none |
| 1.1(c) sums over I ⊔ J and Reps(k) | I = {i₀, i₁}, k = (2, 3), f ≡ 1; k ≡ 0; k = idx at ⊥ | 5 = 2 + 3; 0 = 0; idx not ⊥-moderate, excluded by the hypothesis as in `sum_reps` | true | none |
| 1.1(d) isomorphisms | pt; exchange | `powUnit` by evaluation with diagonal inverse; `powSwap_eval`: ((x)_i)_j = ((x)_j)_i; `repow_eval` uses e⁻¹(j) | as in Biprod.lean | none |
| 1.2(a), (d) bounds, Lipschitz, exponential | (σ, a) = (1, −1) against (1, 0) | owe 0.08332 ≤ tail 0.27448 ≤ 2; differences 0.43263 and 0.31562 ≤ 1; 0.27448 ≤ e⁰ = 1 | true | none |
| 1.2(d) homogeneity | t = −1 at (1, −1) | tail(−1, 1) = √1.924661 = 1.38732 against −0.27448: t ≥ 0 is needed | true as stated | none |
| 1.2(d) values and scaled bound | σ = 3; (b, σ, a) = (2, 1, 1) | owe = 3/√(2π) = 1.19683, tail² = 4.5; 0.27448 ≤ 2·e^(−1/4) = 1.55760 | true | none |
| 1.2(c) | σ = a = b; b g-tiny | htail(b, −b) = 0.27448·b, not ≺ b; b tiny forces σ = 0 and rtail = max(−a, 0) = 0 | true; b ≺ a and a ≥ 0 needed | none |
| 2.3(a)–(c) against Band, Vertical, Window | identity arrow at G = H | slack additive by modularity; tight = (u, u); width bound dim w − dim u = D(w, u); bound clause val dim O D-moderate | true; fields equal | none |
| 2.3(d) | a = (⊥, U), b = (⊥, W) in a plane P of a 3-dimensional object, slack 1 at (⊥, P) | val is the inclusion of R_H, so slack(a ⊔ b) lies between two G-tiny values; without submodularity 0 + 1 ≤ 0 fails | true for every G, H | none |
| 2.4 stacks | I = pt; dim O = 1 | O^pt ≅ O; dim obj(s) ≤ res(\|I\|ₕ); `power` uses O^(I×J) then mono, epi as the route says | true | none |
| 2.5(b)–(c) and the clock Check | K = 510000000, L = ⌊57·Qbits_K/1100000⌋ | exponents 57/110000 ≤ 57/100000, so 2^(q¹⁰) ≤ horizonN; 1140/1100 = 1.036 > 1, so q^20000 ≥ Q_K | true; `NoPort`, `Equipped` equal | none |
| 2.6(a)–(b) against Cert, Output | I = {1, 2, 3}, v = (1, 1, 0), w = (0, 1, 1); F ≡ 0 at v = 1_{i} | σ = √(2 log 2) = 1.17741; (law) left 0, right (log 2)/2 = 0.34657 | true; clauses equal | none |
| 2.6(d) lanes testable | \|I\|ₕ ≤ Q_503000000^k | exponent ≤ 2·Slack_690000000·Q_503000000^k ≤ Slack_690000000² ≤ Slack_689000000; (C2), (C3) are clause (d) of the supplier | true | none |
| 2.7(a)–(f) against Located, FirstSpec, FlagTransfer, Bad | three lines of a plane | apart(ℓ₁, ℓ₂) = 0, apart(ℓ₁, ℓ₁) = 2; bad(…, ⊤) = 0, bad(…, ⊥) = 1 | true; clauses and constants equal | none |
| 2.7(g) | weights (ε, 1), f = (1, 0), g = (res(1/ε), 0), s = 2 | ∫f = ε ≺ 1, ∫g = 1; in the route c·a′ ≥ s^(m−n) for all m | true; val g ≼ 1 needed | none |
| 2.8 headline | against `Solver`, `solver` | ∀ G H, signatures, C, E, O, P: NoPort O → Equipped O P → Output P on both sides | same | none |
| 2.9(a)–(e) headline | against `Template`, `Forwards`, `Reads`, `SheetMusic`; x = (u, u′), y = (ℓ, ℓ) | receipt ≤ G; 1 ≤ dim V, penalty ≤ dim V/100, C′ at receipt, dim W = 1; meets 0 against 1/2 | same | none |
| 3.10(d) meshes | (0, 1, 1/2); (0, 1, 3/10); (1, 0, 1) | n = 2, width 1/2 ∈ [1/4, 1/2], 3 ≤ 4 points; n = 4, width 1/4; a > b: lo = 0 ≠ 1 | true when a ≤ b | C02 |
| 3.11 grid, keys | x = −1, 0, 1/3; x < −limit | (x + limit)/step = count/2 − Q_508500000; count/2; note = ⌊Q_508500000/3⌋·step ≤ 1/3; natural floor gives key 0 | true; constants as in Grid.lean | none |
| 3.12 penalty | δ = (1, −1) on two summands; (off, sew f), f ≠ id | res(price)·0 − (d₁ + d₂) ≤ Σ(res(price) − d_i); sew f ≠ 1 moves the packet 1_{i}, trial not permitted | true | none |
| 3.13(a) constant 40 | X = c(S), Y = c(−S), a = S, shifts by Δ | route gives p − q ≤ 3Δ, sum ≤ 9S; instance gives 18SΔ + 9Δ² = 27 at S = Δ = 1 ≤ 40 | true | none |
| 3.13(b)–(d) | accuracy against step·certRadius | 80·Q_508000000/Q_508500000 below every Q_503000000^(−n) by (C1); Q_502925000·(accuracy-tiny) < 1 | true | none |
| 3.14(a)–(e) | constant flags, dim 1; fine ≤ dim V/100 | portion = ([r ≤ x] − [r⁺ ≤ x])·([c ≤ y] − [c⁺ ≤ y]), 1 at (x, y); error ≤ 1.01/Q_502925000, precision-tiny | true; `read`, `sheet_music` equal | none |
| `gaussHinge_bounds`, `gaussHinge_lipschitz`, `gaussTail_le_exp` | (1, −1), (1, 0) | 0.08332 ≤ 0.27448 ≤ 2; 0.43263 ≤ 1; 0.70711 ≤ e | true | none |
| `gaussHinge_homogeneous`, `gaussHinge_zero_right`, `gaussTail_neg_le` | t = 2; σ = 3; (2, 1, 1) | tail(2, −2) = 0.54896 = 2·0.27448; 1.19683 and 4.5; 0.27448 ≤ 1.55760 | true | none |
| StandardDistributions §1.13 as used in 1.2 | X standard Gaussian, p = 2 | (E e^(2σX))^(1/2) = e^(σ²); ‖X‖₁ = 0.79788 ≤ 1; Lipschitz from subadditivity both ways | covers 1.2(a), (d) | none |
| StochasticOrders §4.6 as used in the Remark of 2.6 | n = 2, N(0, 1) against Rademacher | t = 0: 1/2 and 1/2; t = 1: 0.07534 and 0 | states what the Remark uses | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | StandardDistributions §1.13 | yes (this pull request) | yes | h₁ ≤ h₂ ≤ \|σ\| + \|a\|, 1-Lipschitz, h₂ ≤ e^(a + σ²) for the standard Gaussian |
| 2.5 | GlobalAndLocalRegisters §4.11 | yes (#9167 head) | yes | depth completeness of an object at D ∈ ℕˢ |
| 2.5 | SamplingFromExpandingNets §1.1 | yes (#9158 head) | yes | clock: q = 2^L, g infinite, 2^(L·g³) moderate, 2^(q¹⁰) ≤ horizonN |
| 2.5 | SamplingFromExpandingNets §1.6 | yes (#9158 head) | yes | Port(c, V) with 2^50 ≤ h ≤ q, 2^40·s ≤ h, expansion at res q |
| 2.6 | StochasticOrders §4.6 | yes (this pull request) | yes | Remark only, n = 2 |
| 1.1 | HyperfiniteLengthCategories (§§2.4, 2.5, 3.6–3.8, 4.10, 4.11) | board design only | §3.8(c) read: yes | the family has no text in the repository |
| 1.1 | HyperfiniteLengthCategoriesPartII (§§1.2, 2.6, 2.7, 3.8, 4.10–4.12, 5.14) | board design only | §§1.2(e), 2.6(a)–(b), 3.8(d), 4.12(a), 5.14(f) read: yes | as above |
| 1.1 | HyperfiniteLengthCategoriesPartIII (§§1.1, 2.4, 3.9, 3.10, 3.12, 3.13, 4.15, 4.16) | board design only | headings only | as above |
| 1.2 | HyperfiniteLengthCategories (§§2.5, 3.7) | board design only | headings only | as above |
| 1.2 | HyperfiniteLengthCategoriesPartII (§§1.1, 1.2, 2.6, 2.7) | board design only | §2.6(a)–(b) read: yes | val is the inclusion; res laws |
| 2.3 | HyperfiniteLengthCategories (§§2.4, 3.8, 4.9) | board design only | headings only | as above |
| 2.3 | HyperfiniteLengthCategoriesPartII (§§1.1, 1.2, 2.6) | board design only | §2.6(a) read: yes | val additive and monotone, used in (d) |
| 2.3 | HyperfiniteLengthCategoriesPartIII (§§1.2, 2.4, 2.7, 3.9, 3.14) | board design only | headings only | as above |
| 2.3 | HyperfiniteLengthCategoriesPartVI (§4.14) | board design only | read: yes | through(a, b) = (a.hi, b.lo ⊔ a.hi); dim obj(through(a, b)) = D(b.lo, a.hi) |
| 2.4 | HyperfiniteLengthCategoriesPartII (§§2.7, 4.12) | board design only | §4.12(a) read: yes | as above |
| 2.4 | HyperfiniteLengthCategoriesPartIII (§§3.12–3.14, 4.15, 4.17) | board design only | §4.17(d) read: yes | dim Π_i A_i = Σ_i dim A_i |
| 2.4 | HyperfiniteLengthCategoriesPartVI (§4.14) | board design only | read: yes | composite sectors |
| 2.5 | HyperfiniteLengthCategoriesPartII (§§1.1, 1.2, 2.7, 5.14) | board design only | §5.14(b)–(d) read: yes | horizon bound with c = 57/100000; v(QS_i) ~ Q_i |
| 2.5 | HyperfiniteLengthCategoriesPartIII (§§3.9, 3.12, 3.13; §§2.22, 3.23 in a Check) | board design only | headings only | as above |
| 2.6 | HyperfiniteLengthCategories (§§2.4, 2.5, 3.6–3.8, 4.9) | board design only | headings only | as above |
| 2.6 | HyperfiniteLengthCategoriesPartII (§§1.1, 1.2, 2.6, 4.12, 5.14) | board design only | §5.14(d) read: yes | (C2)–(C4) |
| 2.6 | HyperfiniteLengthCategoriesPartIII (§§2.4, 3.9) | board design only | headings only | as above |
| 2.6 | HyperfiniteLengthCategoriesPartIV (§1.2) | board design only | heading only | as above |
| 2.6 | HyperfiniteLengthCategoriesPartVI (§§2.5, 3.9, 3.10, 4.13; §1.2 in a Check) | board design only | §§3.9(d), 4.13(e) read: yes | fine view of weight dim V; lanes [n] → packets × bits |
| 2.7 | HyperfiniteLengthCategoriesPartII (§§1.1, 3.8, 4.10–4.12, 5.14) | board design only | §3.8(a) read: yes | ε_G positive and tiny |
| 2.7 | HyperfiniteLengthCategoriesPartIII (§3.9) | board design only | heading only | as above |
| 2.7 | HyperfiniteLengthCategoriesPartIV (§§1.2, 1.4) | board design only | headings only | as above |
| 2.7 | HyperfiniteLengthCategoriesPartVI (§§3.10, 4.12, 4.13) | board design only | §4.13(d)–(e) read: yes | excess, flatness against m, tapes, align, pure |
| 2.9 | HyperfiniteLengthCategories (§3.8) | board design only | (c) read: yes | as above |
| 2.9 | HyperfiniteLengthCategoriesPartII (§§1.2, 2.6, 4.12) | board design only | §2.6(a) read: yes | equal elements from close values, used in a Check |
| 2.9 | HyperfiniteLengthCategoriesPartIII (§§1.2, 2.4, 3.13, 4.15) | board design only | headings only | as above |
| 2.9 | HyperfiniteLengthCategoriesPartIV (§1.2) | board design only | heading only | as above |
| 3.10 | HyperfiniteLengthCategories (§§2.4, 2.5, 3.7, 3.8, 4.9, 4.12) | board design only | headings only | as above |
| 3.10 | HyperfiniteLengthCategoriesPartII (§§1.2, 2.6, 2.7, 3.8, 4.12) | board design only | §3.8(e) read: yes | legal extrema |
| 3.10 | HyperfiniteLengthCategoriesPartIII (§3.9) | board design only | heading only | as above |
| 3.10 | HyperfiniteLengthCategoriesPartIV (§§1.1–1.4, 2.5, 2.6) | board design only | §§1.1(a), 2.5(b), (e) read: yes | grains and ceil; line measure, pulses |
| 3.11 | HyperfiniteLengthCategoriesPartII (§§1.2, 2.7, 5.14) | board design only | §5.14(b)–(d) read: yes | (C1)–(C4) |
| 3.11 | HyperfiniteLengthCategoriesPartIII (§4.16) | board design only | heading only | as above |
| 3.11 | HyperfiniteLengthCategoriesPartIV (§§1.1, 1.2) | board design only | §1.1 read: yes | as above |
| 3.12 | HyperfiniteLengthCategories (§3.8) | board design only | (c) read: yes | products of testable types |
| 3.12 | HyperfiniteLengthCategoriesPartII (§§3.8, 4.11, 4.12, 5.14) | board design only | §3.8(e) read: yes | as above |
| 3.12 | HyperfiniteLengthCategoriesPartIII (§§3.13, 4.16, 4.17) | board design only | §4.17(d) read: yes | as above |
| 3.12 | HyperfiniteLengthCategoriesPartIV (§§1.2, 1.4, 2.7, 3.10) | board design only | headings only | as above |
| 3.12 | HyperfiniteLengthCategoriesPartVI (§§3.10, 4.11, 4.13) | board design only | §4.13(e) read: yes | as above |
| 3.13 | HyperfiniteLengthCategoriesPartII (§5.14) | board design only | read: yes | (C1) |
| 3.13 | HyperfiniteLengthCategoriesPartIV (§§1.2, 1.4) | board design only | headings only | as above |
| 3.13 | HyperfiniteLengthCategoriesPartVI (§§1.1, 1.2, 2.5, 2.7, 3.9, 3.10) | board design only | §3.9(d) read: yes | as above |
| 3.14 | HyperfiniteLengthCategories (§3.8) | board design only | (c) read: yes | as above |
| 3.14 | HyperfiniteLengthCategoriesPartII (§§1.1, 2.7, 4.11, 4.12, 5.14) | board design only | §5.14 read: yes | as above |
| 3.14 | HyperfiniteLengthCategoriesPartIV (§§1.2, 3.8, 3.9) | board design only | headings only | as above |
| 3.14 | HyperfiniteLengthCategoriesPartVI (§§3.10, 4.12) | board design only | headings only | as above |

- Previous review (same head): it had no finding; its C01, C02 and N01 are unrepaired, the head being unchanged, and stand above with the passages quoted.
- Source locators checked against the text: OAI26lib, all 35 files of the 14 Locator lines read at commit 25d68c0 (Vertical.lean in the manifest, 34 fetched from the same commit); every definition of 2.3–2.9 and every statement of 1.1, 1.2 and 3.10–3.14 compared with its declaration. OAI26TSF: Section 7.3 (p. 130, line 6413), Definitions 13.2, 13.3 (p. 349, lines 17394, 17413), Theorem 13.5 (p. 350, line 17455), Definition 13.6 and Example 13.7 (p. 351), Section 13.2 (p. 352), 13.2.1–13.2.9 (lines 17566–18910), Theorem 13.17 (p. 383, line 19114); printed pages read from the running heads. OAI26BSD Definition 3.63 (p. 87, line 4263).
- Library declarations opened at the pins: `TauCeti.Probability.integral_abs_gaussianReal` (TauCeti/Probability/Distributions/Gaussian/Moments.lean), `TauCeti.IsSubmodular` (TauCeti/Order/Lattice/Submodular.lean); Mathlib `ProbabilityTheory.integral_id_gaussianReal`, `variance_id_gaussianReal`, `gaussianReal_map_neg`, `mgf_gaussianReal`, `Real.add_one_le_exp`, `Fintype.sum_sum_type`, `Finset.sum_sigma`, `Finite.exists_max`, `biproduct.matrix`, `biproduct.components`, `biproduct.matrix_components`, `biproduct.components_matrix`, `MeasureTheory.eLpNorm_add_le`, `eLpNorm_le_eLpNorm_of_exponent_le`, `hasDerivAt_integral_of_dominated_loc_of_deriv_le`; the first ten elaborated with `#check`.
- Cross-roadmap citations resolved: SamplingFromExpandingNets §§1.1, 1.6 (#9158 head afc263f); GlobalAndLocalRegisters §4.11 (#9167 head); MetricPoincareInequalities §1.1(a) (#8467 head); StandardDistributions §§1.10, 1.13 and StochasticOrders §§4.1, 4.5, 4.6 in this branch; ExtractionOfGaussianFlagsPartII §§2.7(b), 3.11(b), 5.26(c) (#9329 head) and ExtractionOfGaussianFlagsPartIV §§5.19(b), 6.20 (#9337 head); Parts III and VI §§2.17, 5.16, 5.17 in their board designs. All 201 signed citations of the HyperfiniteLengthCategories family name headings that exist in the accepted designs.
- Automatic checks: all passed at this head. My reruns: "depcheck: 162 roadmaps, 866 edges, 0 problem(s)"; "sections: 0 finding(s)", GlobalAndLocalRegisters and SamplingFromExpandingNets read at their open heads; the whole gate with every count 0.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. The elaborated types of the 8 declarations equal the statements of 1.2(d); no binder is lost. One-tactic probe on a copy (`simp` with the two definitions unfolded, `rfl`, `positivity`): none of the six theorems closes.
- Filed text: 14 sections compared (board issue 42163); departures: none. The one difference of statement, the hypothesis "every k(i) G-moderate" on the residue sum over Reps(k) in 1.1(c), is the earlier `corrected: F02`, and it is the hypothesis of the collection's `sum_reps`. The two filed additions stand at StandardDistributions §1.13 and StochasticOrders §4.6, the next free ids of their layers. Beyond the filed text: 1.2(d) with its Lean statements, 2.3(d), the Checks, the order receipt < ledgerD and the numbering table; each is checked in the table above.
- Ownership: the objects (ray certificate, stackable test, hinge moment, Reps(k), located cube, stop-loss transforms of higher degree, the names `gaussOwe` and `gaussTail`) were searched in the 541 open heads and on main; only this pull request and its own later parts have them. No `Suggested.lean` on main declares one of its names.

Overlap check: read ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlagsPartIV, SamplingFromExpandingNets, SamplingFromExpandingNetsPartII and ObstructionToMixingPartIII. Bands, vertical arrows, windows, stacks, recipients, equipment, located cubes, Produces, Writes, Carries and Fields are owned here, and Parts II and IV cite them here. Clocks, nets and ports are owned by SamplingFromExpandingNets and cited here. The "stacks" of SamplingFromExpandingNetsPartII and the "bands" of ObstructionToMixingPartIII are other objects under the same word. Nothing else is shared.

Downstream use: the extraction theorem 2.8 (filed headline; the input VerticalFluxReduction takes), 10 clauses: scales G, H → HyperfiniteLengthCategoriesPartII §1.2; length categories with signatures → HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; O with dim O = 1 → HyperfiniteLengthCategoriesPartIII §3.9; id + id injective → HyperfiniteLengthCategoriesPartIII §§3.12, 3.13; clock and Port → SamplingFromExpandingNets §§1.1, 1.6(c); ledgerD, iterCap → Conventions, HyperfiniteLengthCategoriesPartII §5.14; recipient → 2.5(a); powers O^I → 1.1(a); vertical arrows, windows → 2.3(b)–(c), depth completeness → GlobalAndLocalRegisters §4.11; Output(P) → 2.6(a)–(b), with htail → 1.2, lanes, relay, sew → HyperfiniteLengthCategoriesPartVI §4.13(e), tail and d of flags → HyperfiniteLengthCategoriesPartVI §3.10.
Downstream use: the stackable test 2.9(e) (filed headline; the hypothesis of RestrictionToSynchronizedIntervals), 7 clauses: receipt ≤ G → Conventions, HyperfiniteLengthCategoriesPartII §5.14(d); C at G → HyperfiniteLengthCategoriesPartIII §2.4; concert, book → 2.9(b), 2.6(a); template → 2.9(a), with testable N → HyperfiniteLengthCategories §3.8, Π and ≅ → HyperfiniteLengthCategoriesPartIII §§4.15, 3.13, Σ → HyperfiniteLengthCategoriesPartII §4.12; forwarding → 2.9(c); C′ at receipt, dim W = 1 → HyperfiniteLengthCategoriesPartIII §§2.4, 3.9; reading with legal sel → 2.9(d).
Downstream use: the Gaussian hinge moments over ℝ (1.2(d), the statable headline), 4 clauses: γ → Mathlib `ProbabilityTheory.gaussianReal` 0 1; owe, tail → `gaussOwe`, `gaussTail`; bounds, Lipschitz, homogeneity, exponential bound → StandardDistributions §1.13 at p = 1, 2; values → `TauCeti.Probability.integral_abs_gaussianReal`, `ProbabilityTheory.integral_id_gaussianReal`, `ProbabilityTheory.variance_id_gaussianReal`, `ProbabilityTheory.gaussianReal_map_neg`. In Lean: stated; it elaborates.

Source independence: 20 passages compared with 3 sources (the 14 sections against OAI26lib's declarations and docstrings; the Comparisons of 2.3, 2.5, 2.6, 2.8 and 2.9 against OAI26TSF pp. 349–351 and 383; the Comparison of 2.6 against OAI26BSD p. 87); longest shared run 8 words ("for each number of copies from one through", OAI26TSF line 17478), inside a paraphrase; largest share OAI26lib, 18 of 34 source mentions; contents compared with OAI26lib's folders and OAI26TSF Section 13: independent, each layer drawing on several folders and the order of 3.10–3.14 forced by their *Needs:* lines.
Research link: 2.8 reformulates OAI26TSF Theorem 13.5 (extraction of Gaussian flags, p. 350), and 2.9(e) is compared with its Theorem 13.17 (p. 383); OpenAI (2026) use both toward finiteness of Ш and the results on elliptic curves over ℚ (OAI26TSF, OAI26BSD; unrefereed). Rests on the README and on OAI26TSF, which I read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests. Both headlines are in openai/math at 25d68c0 (`Solver`/`solver`; `SheetMusic`/`sheet_music`), the hinge moments are `owe` and `tail` of RC/Leaf/Normal, and OAI26TSF builds on arithmetic tensor geometry. Field: mathematics. No cited author matches CBirkbeck.

## Not verifiable

- The HyperfiniteLengthCategories family can be read only in its accepted board designs, not in the roadmap repository: every cited heading exists there and the clauses marked "read" in the table were checked; the other citations were checked for their headings only.
- The collection's Lean files were read as text and not built: "proved in the collection's Lean development" rests on each named declaration being present with a proof term and no `sorry` in the 35 files read.
- That OAI26TSF Theorem 13.17 "has no Lean statement in the collection" (2.9, Comparison) was not checked: it would need the whole library, of which only the files named in the Locator lines were read.

## Source issues

- none

## For the human reviewers

- Merge order: HyperfiniteLengthCategories and its Parts II, III, IV and VI are cited by every section but 2.8 and stand earlier in the merge order, but are neither on main nor in an open pull request (accepted board designs only); the description's merge-order paragraph lists none of them.
- Licence: in `TauCetiRoadmap/ExtractionOfGaussianFlags/Suggested.lean`, the bodies of `gaussOwe` and `gaussTail` equal `owe` and `tail` of openai/math, lean/OAI/NumberTheory/RankCircuits/Leaf/Normal.lean (Apache-2.0); four theorems match `tail_le`, `tail_lip`/`owe_lip`, `tail_scale`/`owe_scale`, `tail_exp` in statement, not in name.
