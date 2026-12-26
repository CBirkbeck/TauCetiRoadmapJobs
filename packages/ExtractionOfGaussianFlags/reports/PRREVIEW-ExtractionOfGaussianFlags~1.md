# Review of ExtractionOfGaussianFlags (pull request #9330 at 3e066a8)
**Verdict:** accepted

**Summary.** Accepted: I found no false or unsupported statement. Every sampled section agrees with the declarations its locator names in the collection's Lean files, the manuscript locators are on the pages cited, and every Check I recomputed holds. There are two small corrections and one format note, none blocking: the description calls the five HyperfiniteLengthCategories suppliers, which are not yet in the repository, consumers; and the mesh statement of 3.10(d) leaves out a ≤ b. Two points are left for a human: the order of merging relative to that family, and a licence question about the two Lean definitions.

## C01 — The description calls every roadmap the README names off main a consumer, but five of them are suppliers not yet in the repository

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." HyperfiniteLengthCategories and its Parts II, III, IV and VI fit neither half of that sentence. Every section of the README rests on them: there are 382 section citations, through the *Needs:* lines and the layers' Dependencies. They come earlier in the merge order, but they are neither on main nor in an open pull request, and the merge-order paragraph lists none of them. A reader of the description would conclude that this pull request can merge once the listed pull requests have. A text that would be right: "HyperfiniteLengthCategories and its Parts II, III, IV and VI, which every section cites, are not yet in the roadmap repository and must reach it before this pull request merges. The other roadmaps named in the README that are neither on main nor listed below are consumers."

## C02 — The mesh statement of 3.10(d) leaves out the hypotheses a ≤ b and G-moderate a, b that its construction needs

The last sentence of 3.10(d) (line 351) begins "For d > 0 with 1/d G-moderate, mesh(a, b, d) = uniform(a, b, max(⌈(b − a)/d⌉, 1)) has mesh (a, b, min(b − a, d/2), d)". It places no condition on a and b, although the sentence before it describes uniform only for G-moderate a ≤ b. Take a = 1, b = 0 and d = 1. Then ⌈−1⌉ = −1, so n = 1, and the construction gives line(1, −1, 1) = {0, 1}. Its lo is 0, not a = 1, so the clause "lo s = a" of "has mesh" fails. The collection's `mesh` and `mesh_spec` (RC/Flags/Mesh.lean) take a ≤ b as an argument, and the proof route of (d) uses it in the case ⌈x⌉ ≤ 1. Repair: begin the sentence "For G-moderate a ≤ b and d > 0 with 1/d G-moderate".

## N01 — The *Needs:* lines name the HyperfiniteLengthCategories roadmaps only by a pointer to the layer's Dependencies

The section-level edges to those five roadmaps are written only in the Dependencies paragraphs. The *Needs:* lines give no section of them. Once the family is in the repository, you could list the signed sections on each *Needs:* line, as 1.2 and 2.6 already do for StandardDistributions §1.13 and StochasticOrders §4.6.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b) composite rule and its Check | X with dim X > 0, I = J = K = {1, 2}, f = [[0, id], [0, 0]], g = [[0, 0], [id, 0]] | entry(g∘f) = [[0, 0], [0, id]]; with the roles exchanged, [[id, 0], [0, 0]] = f∘g; `entry_comp` has the same index order | true | none |
| 1.1(c) residue sum over Reps(k) | I = {i₀}, k = 3; k ≡ 0; G = ⊥, k = idx | 3f(i₀) on both sides; 0 = 0; idx is not ⊥-moderate, so the hypothesis excludes it, as `sum_reps` does | true as corrected (F02) | none |
| 1.2(d) values and Checks | (σ, a) = (1, 0), (1, −1), (−2, 0) | 0.39894 and 0.70711; tail(1, −1)² = 0.317311 − 0.241971 = 0.075340; owe(−2, 0) = 0.79788 = 2/√(2π) | true; the absolute value is needed | none |
| 1.2(c) | σ = a = b; b > 0 with σ/b finite and a/b infinite | htail(b, −b) = 0.27448·b, not ≺ b; e^x ≤ 1/(1 − x), infinitesimal for −x infinite; as `htail_ui`, `rtail_ui` | true; b ≺ a is needed | none |
| 2.3(a)–(d) | identity arrow; slack equal to 1 at (⊥, P) in an object of dimension 3 | identity arrow: width bound is the equality dim w − dim u = D(w, u); non-submodular slack: 0 + 1 ≤ 0 false, a ⊔ b not tight | true; fields as in Vertical.lean | none |
| 2.4 stacks | O^pt; dim O = 1 through I | O ≅ O^pt; dim obj(s) ≤ res(\|I\|ₕ); an object of dimension 2·res(\|I\|ₕ) + 1 is no stack | true; `Stack` takes I of level 0, small at ledgerD and at G | none |
| 2.5(c) and its clock Check | K = 510000000, L = ⌊57·Qbits_K/1100000⌋ | q¹⁰·log 2 ≤ Q_K^(57/110000) < Q_K^(57/100000); q^20000 ≥ Q_K^(1140/1100)/2^20000 ≥ Q_K | true; `NoPort` has the same clauses | none |
| 2.6 σ and lane count | I = {1, 2}, v = (1, 0), w = (0, 1); \|I\|ₕ = 1 with n slots | σ = √(2 log 2) = 1.17741; σ(1, 0) = 0.83255; 4ⁿ = 2^(n·2) lanes | true; `Cert` and `Output` agree | none |
| 2.6 zero family Check | i ∈ I, v = 1_{i}, w = 0, a = 0; I empty | left side 0, right side (log 2)/2 = 0.34657; on the empty I only v = w = 0 is tested | true | none |
| 2.7(d) apart and bad | three lines of a plane | apart(ℓ₁, ℓ₂) = 0; apart(ℓ₁, ℓ₁) = 2; bad(…, ⊤) = 0; bad(…, ⊥) = 1 | true; formulas as in Bad.lean | none |
| 2.7(g)(ii) Check | weights (ε, 1), f = (1, 0), g = (res(1/ε), 0), s = 2 | ∫f = ε ≺ 1; ∫g = 1, which is not ≺ 1; the hypothesis val g ≼ 1 fails at i₀ | true; the hypothesis is needed | none |
| 2.8 headline | against `Solver` and `solver` | ∀ G H, signatures, C, E, O, P: NoPort O → Equipped O P → Output P; the README has the same quantifiers and order | same | none |
| 2.9(e) headline | against `SheetMusic` and `Reads` | receipt ≤ G, ∀ C p ∃ t reading p; 1 ≤ dim V, penalty ≤ dim V/100, C′ at receipt, dim W = 1, sel legal | same | none |
| 2.9(c) forwarding Check | x = (u, u′), two lines of a plane V; y = (ℓ, ℓ) in a plane W | diagonal terms 1/2 = 1/2; meets 0 against 1/2, so y is not forwarded from x | true | none |
| 3.10(d) meshes | (0, 1, 3/10); (0, 1/5, 3/10); a = b; (1, 0, 1) | n = 4, width 1/4 ∈ [0.15, 0.3], 5 ≤ 5.33 points; n = 1, width 0.2; {a}; a > b: lo = 0 ≠ a | true when a ≤ b | C02 |
| 3.11 grid and keys | find(0), find(1), x = 1/3, x < −limit | count/2 ↦ 0; count/2 + Q_508500000 ↦ 1; ⌊Q_508500000/3⌋·step ≤ 1/3; clamp to −limit; the top grid point is certRadius | true; constants as in Grid.lean | none |
| 3.12 queue and permitted trials | \|I\|ₕ = 2, m = {1} | queue = {1, sew(swap)}; 2 ≤ 5 ≤ 2e⁴ = 109.20; (on, 1, v, v) permitted through f = id | true; `permitted` agrees | none |
| 3.13(a) | X = c(S), Y = c(−S), a = S, X′ = shift(X, Δ) | (3S + 3Δ)² − 9S² = 18SΔ + 9Δ² ≤ 27SΔ ≤ 40SΔ; 27 at S = Δ = 1 | true; constant 40 as in `shake_tail` | none |
| 3.14(a) | constant flags in dimension 1 | portion is 1 at the tile (x, y); hear(off, c) = max(x − y + c, 0)², hear(on) = (x − y)² | true; `priceTag` agrees | none |
| 3.14(c) threshold | fine(X) ≤ dim V/100 | \|defect\|/dim V ≤ 1.01/Q_502925000, precision-tiny since 502925000 > 502900000 | true | none |
| `gaussHinge_bounds` | (1, 0); (0, −1) | 0 ≤ 0.39894 ≤ 0.70711 ≤ 1; 0 ≤ 0 ≤ 0 ≤ 1 | true | none |
| `gaussHinge_lipschitz` | (1, 0) against (0, 0) | 0.70711 ≤ 1; 0.39894 ≤ 1 | true | none |
| `gaussHinge_homogeneous` | t = 2 at (1, −1); t = −1 at (0, −1) | tail(2, −2) = 0.54896 = 2·0.27448; at t = −1: tail(0, 1) = 1 against −tail(0, −1) = 0 | true; t ≥ 0 is needed | none |
| `gaussTail_le_exp` | (1, 0); (0, −5) | 0.70711 ≤ e; 0 ≤ e^(−5) | true | none |
| `gaussHinge_zero_right` | σ = −2, 0 | 0.79788 = 2/√(2π) and tail² = 2; 0 and 0 | true | none |
| `gaussTail_neg_le` | (b, σ, a) = (1, 0, −1), (1/100, 1, 0) | 1 ≤ e; 0.70711 ≤ e^10000/100; a four-line proof from the two declarations above elaborates | true; the docstring marks it as a corollary | none |
| StandardDistributions §1.13, as used in 1.2 | Rademacher law; standard Gaussian | h₁(1, 0) = 1/2 < h₂(1, 0) = 0.70711; ‖X‖₁ = 0.79788 ≤ 1 | true | none |
| StochasticOrders §4.6 at n = 2 (Remark of 2.6) | N(0, 1) and Rademacher at t = 0 and t = 1 | 1/2 and 1/2 at t = 0; 0.07534 and 0 at t = 1 | true; one threshold does not suffice | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.2 | StandardDistributions §1.13 | yes (this branch) | yes | Gaussian paragraph: h₁ ≤ h₂ ≤ \|σ\| + \|a\|, 1-Lipschitz, h₂ ≤ e^(a + σ²) |
| 2.5 | GlobalAndLocalRegisters §4.11 | yes (#9167 head) | yes | depth completeness at D ∈ ℕˢ |
| 2.5 | SamplingFromExpandingNets §1.1 | yes (#9158 head) | yes | clock with q = 2^L and 2^(q¹⁰) ≤ horizonN |
| 2.5 | SamplingFromExpandingNets §1.6 | yes (#9158 head) | yes | Port(c, V) with 2^50 ≤ h ≤ q and 2^40·s ≤ h, as restated in 2.5(c) |
| 2.6 | StochasticOrders §4.6 | yes (this branch) | yes | Remark only, at n = 2 |
| 1.1 | HyperfiniteLengthCategories §§2.4, 2.5, 3.6, 3.7, 3.8, 4.10, 4.11 | design headings | yes for §3.6(e) (idx) | family not in the repository |
| 1.1 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 3.8, 4.10–4.12, 5.14 | design headings | yes for §§1.2 (least scale), 2.6(b), 3.8(d), 5.14(f) | as above |
| 1.1 | HyperfiniteLengthCategoriesPartIII §§1.1, 2.4, 3.9, 3.10, 3.12, 3.13, 4.15, 4.16 | design headings | yes for §4.15 (empty index), §4.16(d) | as above |
| 1.2 | HyperfiniteLengthCategories §§2.5, 3.7 | design headings | headings only | as above |
| 1.2 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 2.7 | design headings | yes for §2.6(a)–(b) | as above |
| 2.3 | HyperfiniteLengthCategories §§2.4, 3.8, 4.9 | design headings | headings only | as above |
| 2.3 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6 | design headings | headings only | as above |
| 2.3 | HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 2.7, 3.9, 3.14 | design headings | headings only | §2.7 holds the modular identity and leakage |
| 2.3 | HyperfiniteLengthCategoriesPartVI §4.14 | design heading | yes | through(a, b) = (a.hi, b.lo ⊔ a.hi); dim obj(through(a, b)) = D(b.lo, a.hi) |
| 2.4 | HyperfiniteLengthCategoriesPartII §§2.7, 4.12 | design headings | headings only | as above |
| 2.4 | HyperfiniteLengthCategoriesPartIII §§3.12–3.14, 4.15, 4.17 | design headings | yes for §4.17(c)–(d) | as above |
| 2.4 | HyperfiniteLengthCategoriesPartVI §4.14 | design heading | yes | composite sectors |
| 2.5 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.7, 5.14 | design headings | yes for §5.14(b)–(d) | horizon bound and v(QS_i) ~ Q_i |
| 2.5 | HyperfiniteLengthCategoriesPartIII §§3.9, 3.12, 3.13; §§2.22, 3.23 in a Check | design headings | headings only | as above |
| 2.6 | HyperfiniteLengthCategories §§2.4, 2.5, 3.6–3.8, 4.9 | design headings | headings only | as above |
| 2.6 | HyperfiniteLengthCategoriesPartII §§1.1, 1.2, 2.6, 4.12, 5.14 | design headings | yes for §5.14(d) | (C2)–(C4) in 2.6(d) |
| 2.6 | HyperfiniteLengthCategoriesPartIII §§2.4, 3.9 | design headings | headings only | as above |
| 2.6 | HyperfiniteLengthCategoriesPartIV §1.2 | design heading | headings only | as above |
| 2.6 | HyperfiniteLengthCategoriesPartVI §§2.5, 3.9, 3.10, 4.13; §1.2 in a Check | design headings | yes for §2.5(d), §3.9(d), §4.13(e) | tail² + tail² = d²; fine view; lanes |
| 2.7 | HyperfiniteLengthCategoriesPartII §§1.1, 3.8, 4.10–4.12, 5.14 | design headings | yes for §3.8(d) | as above |
| 2.7 | HyperfiniteLengthCategoriesPartIII §3.9 | design heading | headings only | as above |
| 2.7 | HyperfiniteLengthCategoriesPartIV §§1.2, 1.4 | design headings | headings only | as above |
| 2.7 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.12, 4.13 | design headings | yes for §4.13(e) | tapes, align, pure |
| 2.9 | HyperfiniteLengthCategories §3.8 | design heading | headings only | as above |
| 2.9 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 4.12 | design headings | yes for §2.6(a) | as above |
| 2.9 | HyperfiniteLengthCategoriesPartIII §§1.2, 2.4, 3.13, 4.15 | design headings | headings only | as above |
| 2.9 | HyperfiniteLengthCategoriesPartIV §1.2 | design heading | headings only | as above |
| 3.10 | HyperfiniteLengthCategories §§2.4, 2.5, 3.7, 3.8, 4.9, 4.12 | design headings | headings only | as above |
| 3.10 | HyperfiniteLengthCategoriesPartII §§1.2, 2.6, 2.7, 3.8, 4.12 | design headings | headings only | as above |
| 3.10 | HyperfiniteLengthCategoriesPartIII §3.9 | design heading | headings only | as above |
| 3.10 | HyperfiniteLengthCategoriesPartIV §§1.1–1.4, 2.5, 2.6 | design headings | yes for §1.1(a), §2.5(e)–(f) | grains, ceil; pulses and levelwise comparison |
| 3.11 | HyperfiniteLengthCategoriesPartII §§1.2, 2.7, 5.14 | design headings | headings only | as above |
| 3.11 | HyperfiniteLengthCategoriesPartIII §4.16 | design heading | yes for (d) | join criterion |
| 3.11 | HyperfiniteLengthCategoriesPartIV §§1.1, 1.2 | design headings | headings only | as above |
| 3.12 | HyperfiniteLengthCategories §3.8 | design heading | headings only | as above |
| 3.12 | HyperfiniteLengthCategoriesPartII §§3.8, 4.11, 4.12, 5.14 | design headings | yes for §3.8(e) | legal maxima |
| 3.12 | HyperfiniteLengthCategoriesPartIII §§3.13, 4.16, 4.17 | design headings | yes for §4.17(d) | as above |
| 3.12 | HyperfiniteLengthCategoriesPartIV §§1.2, 1.4, 2.7, 3.10 | design headings | headings only | as above |
| 3.12 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.11, 4.13 | design headings | yes for §4.11(b) | tail² and d² of products are sums |
| 3.13 | HyperfiniteLengthCategoriesPartII §5.14 | design heading | yes | (C1) |
| 3.13 | HyperfiniteLengthCategoriesPartIV §§1.2, 1.4 | design headings | headings only | as above |
| 3.13 | HyperfiniteLengthCategoriesPartVI §§1.1, 1.2, 2.5, 2.7, 3.9, 3.10 | design headings | yes for §2.7(a), §2.5(d) | shift rules |
| 3.14 | HyperfiniteLengthCategories §3.8 | design heading | headings only | as above |
| 3.14 | HyperfiniteLengthCategoriesPartII §§1.1, 2.7, 4.11, 4.12, 5.14 | design headings | headings only | as above |
| 3.14 | HyperfiniteLengthCategoriesPartIV §§1.2, 3.8, 3.9 | design headings | headings only | as above |
| 3.14 | HyperfiniteLengthCategoriesPartVI §§3.10, 4.12 | design headings | headings only | as above |

- Source locators checked against the text: OAI26lib, 35 files at commit 25d68c0. Every declaration named in the 14 Locator lines exists, and the definitions of 1.1(b)–(c), 1.2, 2.3–2.9, 3.10(d) and 3.11–3.14 were compared clause by clause. OAI26TSF: 8 locators (p. 130; Definitions 13.2, 13.3 p. 349; Theorem 13.5 p. 350; Definition 13.6 and Example 13.7 p. 351; §13.2 p. 352; Theorem 13.17 p. 383). OAI26BSD: Definition 3.63, p. 87.
- Library declarations opened at the pins. Mathlib: `integral_id_gaussianReal`, `variance_id_gaussianReal`, `gaussianReal_map_neg`, `mgf_gaussianReal` (Probability/Distributions/Gaussian/Real.lean); `Real.add_one_le_exp`; `Finite.exists_max`; `Fintype.prod_sum_type` and `Finset.prod_sigma` (whose additive forms are cited); `biproduct.matrix`, `biproduct.components`, `biproduct.matrix_components`, `biproduct.components_matrix`; `eLpNorm_add_le`; `eLpNorm_le_eLpNorm_of_exponent_le`; `hasDerivAt_integral_of_dominated_loc_of_deriv_le`. Tau Ceti: `TauCeti.Probability.integral_abs_gaussianReal` (Probability/Distributions/Gaussian/Moments.lean), `TauCeti.IsSubmodular` (Order/Lattice/Submodular.lean).
- Cross-roadmap citations resolved. SamplingFromExpandingNets §§1.1 and 1.6 at the #9158 head; GlobalAndLocalRegisters §4.11 at the #9167 head; MetricPoincareInequalities §1.1 at the #8467 head. StandardDistributions §§1.10 and 1.13, and StochasticOrders §§4.5 and 4.6, in this branch. 382 section citations of the HyperfiniteLengthCategories family: every heading exists in the accepted designs, and 20 clauses were read. ExtractionOfGaussianFlagsPartII §§2.7, 3.11 and 5.26 at the #9329 head, and Parts III, IV and VI §§2.17, 5.19, 6.20, 5.16 and 5.17 in their designs. End goals: TateShafarevichFiniteness (main), ZerosOfEllipticLFunctions (#7622 head).
- Automatic checks: every check passed at this head. My reruns: the dependency check gave "depcheck: 161 roadmaps, 850 edges, 0 problem(s)", and the section check gave "0 finding(s)", having read GlobalAndLocalRegisters and SamplingFromExpandingNets at their heads.
- Elaboration: `lake env lean` on `Suggested.lean` gives six `sorry` warnings and nothing else. In a copy of the file, `#check @` on all 8 declarations returned types equal to the statements of 1.2(d), and no binder is lost. The one-tactic probe: `simp [gaussOwe, gaussTail]` fails on `gaussHinge_bounds`, `gaussHinge_zero_right` and `gaussTail_le_exp`. `gaussTail_neg_le` has a four-line proof from `gaussHinge_homogeneous` and `gaussTail_le_exp`, and its docstring already says so.
- Filed text: 14 sections compared (board issue 42163); departures: none. The row `corrected: F02` (§1(c): the residue sum over repetitions now assumes every k(i) G-moderate) was checked against the instance k = idx at ⊥ and against `sum_reps`. The two filed additions follow their text to StandardDistributions §1.13 and StochasticOrders §4.6, the ids their layers take. The README goes beyond the filed text with 1.2(d), its six Lean statements, 2.3(d), the Checks, the third headline and the numbering table. I checked each of these above.
- Ownership against open pull requests: I searched the 539 open heads and main for the objects (ray certificate, stackable test, hinge moment, Reps(k), matrix(m), located cube, vertical arrow, positive-part moments of `gaussianReal`). Apart from ExtractionOfGaussianFlagsPartII, which cites them here, only this pull request has them. HyperfiniteLengthCategoriesPartIV §1.1 defines grains, but not their cells, picks or rounding, so 3.10 is this roadmap's own.

Overlap check: read ExtractionOfGaussianFlagsPartII, SamplingFromExpandingNets, SamplingFromExpandingNetsPartII, ObstructionToMixingPartIII and RestrictionSpacesOfStations. Shared: bands, vertical arrows, windows, stacks, recipients, equipment, Writes and Carries are owned here, and ExtractionOfGaussianFlagsPartII cites them. Clocks, nets and ports are owned by SamplingFromExpandingNets and cited here. The "bands" of ObstructionToMixingPartIII are another object with the same name. Nothing else is shared.

Downstream use: the extraction theorem 2.8 (a filed headline, and the input that VerticalFluxReduction takes), 10 clauses: scales G, H → HyperfiniteLengthCategoriesPartII §1.2; length categories with signatures → HyperfiniteLengthCategoriesPartIII §§1.2, 2.4; object O with dim O = 1 → HyperfiniteLengthCategoriesPartIII §3.9; id + id injective → HyperfiniteLengthCategoriesPartIII §3.12; clock and Port → SamplingFromExpandingNets §§1.1, 1.6(c); ledgerD and iterCap → Conventions, HyperfiniteLengthCategoriesPartII §5.14; recipient → 2.5(a); powers O^I over small types → 1.1(a), HyperfiniteLengthCategoriesPartII §2.7(d); vertical arrows and windows → 2.3(b)–(c), with depth completeness → GlobalAndLocalRegisters §4.11; Output(P) → 2.6(a)–(b), with htail → 1.2, σ → 2.6, flags' tail and d → HyperfiniteLengthCategoriesPartVI §3.10, lanes, relay and sew → HyperfiniteLengthCategoriesPartVI §4.13(e), avg → HyperfiniteLengthCategoriesPartII §4.12.
Downstream use: the stackable test 2.9(e) (a filed headline, and the hypothesis of RestrictionToSynchronizedIntervals), 7 clauses: receipt ≤ G → Conventions, HyperfiniteLengthCategoriesPartII §5.14(d); C at G → HyperfiniteLengthCategoriesPartIII §2.4; concert and book → 2.9(b), 2.6(a); template → 2.9(a), with testable N → HyperfiniteLengthCategories §3.8, legality → HyperfiniteLengthCategories §§4.9–4.11, Π and ≅ → HyperfiniteLengthCategoriesPartIII §§4.15, 3.13, residue sums → HyperfiniteLengthCategoriesPartII §4.12(b), recipient and Output → 2.5(a), 2.6(b); forwarding → 2.9(c); C′ at receipt with dim W = 1 → HyperfiniteLengthCategoriesPartIII §§2.4, 3.9; reading with legal sel → 2.9(d).
Downstream use: the Gaussian hinge moments over ℝ (1.2(d), the statable headline), 4 clauses: γ → Mathlib `ProbabilityTheory.gaussianReal` 0 1; owe and tail → `gaussOwe`, `gaussTail`; bounds, Lipschitz estimates, homogeneity and exponential bound → StandardDistributions §1.13 at p = 1, 2; values → `TauCeti.Probability.integral_abs_gaussianReal`, `integral_id_gaussianReal`, `variance_id_gaussianReal`, `gaussianReal_map_neg`. In Lean: stated, and it elaborates.

Source independence: 21 passages compared with 3 sources (the 14 sampled sections against OAI26lib's declarations and docstrings; the Comparisons of 2.3, 2.5, 2.6, 2.8 and 2.9 and the first Check of 2.3 against OAI26TSF pp. 349–352 and 383; the Comparison of 2.6 against OAI26BSD p. 87). The longest shared run is 8 words ("for each number of copies from one through", 2.3 Comparison against Theorem 13.5, OAI26TSF line 17478), inside a paraphrase. The largest share is OAI26lib, with 18 of 34 source mentions. Contents were compared with OAI26lib's folder layout and with OAI26TSF §13, and are independent: the layers draw each on several folders, and the order of 3.11–3.14 is forced by their *Needs:* lines.
Research link: 2.8 is a reformulation of OAI26TSF Theorem 13.5 (extraction of Gaussian flags, p. 350), and the README compares 2.9(e) with its Theorem 13.17 on the joint selection of interval witnesses (p. 383). OpenAI (2026) use both toward finiteness of Ш and results on elliptic curves over ℚ (OAI26TSF, OAI26BSD; unrefereed). This rests on the README and on OAI26TSF, which I read.
Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published, personal and fit tests. Both headlines are in openai/math at 25d68c0 (`Solver`/`solver`; `SheetMusic`/`sheet_music`), the hinge moments are `owe` and `tail` of RC/Leaf/Normal, and OAI26TSF builds on arithmetic tensor geometry. Field: mathematics. No cited author matches CBirkbeck.

## Not verifiable

- The HyperfiniteLengthCategories family can be checked only against its accepted designs, not against the roadmap repository. All 382 cited headings exist there; 20 clauses were read, and the other citations were checked only for their headings.
- The collection's Lean proofs were read as text and not built. "Proved in the collection's Lean development" therefore rests on the declarations being present with no `sorry` in the files I read.

## Source issues

- none

## For the human reviewers

- HyperfiniteLengthCategories and its Parts II, III, IV and VI are cited in every section and are earlier in the merge order. They are neither on main nor in an open pull request (accepted board designs only), and the merge-order paragraph lists none of them, so this pull request cannot merge before them.
- Licence: in `Suggested.lean`, the bodies of `gaussOwe` and `gaussTail` are identical to `owe` and `tail` in openai/math, lean/OAI/NumberTheory/RankCircuits/Leaf/Normal.lean (Apache-2.0). Four theorems match `owe_nonneg`/`owe_le_tail`/`tail_le`, `tail_lip`/`owe_lip`, `tail_scale`/`owe_scale` and `tail_exp` in statement and binder names, though not in their own names.
