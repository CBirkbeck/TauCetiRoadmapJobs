# Review of SamplingFromExpandingNets (pull request #9158 at 095dbb5)
**Verdict:** accepted

**Summary.** The roadmap is accepted. The adversarial pass found no false statement, Check, example or proof route. The three headline theorems (supply, synchrony, the tile inequality) say what the collection's Lean declarations say, every sampled locator holds at its printed page or file, and every supplier section on a `*Needs:*` line exists and states what is used. There are two small corrections, both to the pull request's description: it leaves out the five HyperfiniteLengthCategories roadmaps that every section rests on, and it describes a `Suggested.lean` that states things, when the file declares nothing. There are no format notes, and nothing is left for a human to decide.

## C01 — The description says that everything the README names apart from roadmaps on main and the merge-order list is a consumer, but every section rests on five roadmaps that are in neither

A maintainer reading the description would think that once the twelve pull requests in the merge-order paragraph land, this roadmap's suppliers are all on main. They will not be. Every `*Needs:*` line from 1.1 to 4.21 (for example line 147, and the Conventions at lines 51–78) cites HyperfiniteLengthCategories and its Parts II, III, IV and VI. None of these five is on main or in an open pull request, and the merge-order paragraph does not mention them. The sentence "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite" is therefore false for them. It is also false for PressureLawsAndTaggedPacketsPartIV, SimultaneousFeasibilityOfPrices and ActivationOfProjectedProductsPartII, which the Conventions name only to tell their words apart from this roadmap's.

The text that would be right: "Every section rests on HyperfiniteLengthCategories and its Parts II, III, IV and VI, which are not yet on main or in a pull request and must land before this one. The other roadmaps the README cites are on main or in the merge order below. SamplingFromExpandingNetsPartII, ObstructionToMixingPartIII, ExtractionOfGaussianFlags with its Parts III and IV, and VerticalFluxReductionPartII are consumers. The roadmaps under 'Words with other meanings' are named only to tell those words apart."

## C02 — The description says that `Suggested.lean` states definitions and theorems and builds with `sorry` warnings, but the file declares nothing

Someone reading "the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" and "the targeted Lake build succeeds with `sorry` as the only warning" will expect formal statements. The file at this head has a module docstring and an empty namespace and nothing else. It elaborates with no output, so there is no `sorry` warning either. Its docstring explains why: none of the three headlines can be stated, because neither pinned library has internal types, length categories or flags. The same paragraph also says that no file outside the roadmap's folder changes, but the pull request changes two files of SamplingAndDiscreteFourierAnalysis, its supplier additions. A reader who trusts that count would not open the supplier's folder, whose new sections are part of the work under review. The paragraph before it declares those files, so the sentence should say that it counts changes outside both folders.

The text that would be right: "`Suggested.lean` declares nothing: the supply theorem, synchrony and the tile inequality cannot be stated at the pins, which have no internal types, length categories or flags, and its module docstring says so. It elaborates with no warning. Apart from the supplier additions to SamplingAndDiscreteFourierAnalysis, nothing outside the folder changes."

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 1.1 clocks | g = 2; res off moderate | S = q², so 1 ≺_q S fails; q ≤ N moderate gives d = res q ≥ 2ⁿ for every standard n | Checks true; fields match `Clock` in SAM/Clock.lean | none |
| 1.2(a)–(b) balanced maps, refresh | [3] → [2] onto; read/write on [3] × Bit | 1/3 against avg_j = 1/2; refresh LHS 1/3, RHS 0 (second law fails at i = 2) | Checks true; equal fibres and second law needed | none |
| 1.2(c) budgets | [N], [2^q], [2^(q²)], deck of length q over [N] | L·g³ ≤ L⁴ ≤ q; q bits; q² ≼ q fails; L⁴·q ≤ q² ≼ q⁴ | tiny, tiny, not tiny, slim | none |
| 1.3 beats, screens, readers | (−1)^a·id; X = 0; empty A; two good labels with equal coordinates | N/2 even so w(N/2) = id forces X = 0; 0 is a beat on 0; ⊤ = σ(all) = σ(none) = ⊥; identical states throughout | Checks true; matches `Beat`, `Screen`, `Reads` | none |
| 1.4 lasers | D empty, X = Z = 0, θ empty | freq = ★(0/0) = 0 ≥ p = 0; reads and loss vacuous, so h = −1 allowed; D nonempty forces h ≥ 0 | true | none |
| 1.5 solving | k = 0 with m = 0 and m ≥ 1 | dim ker run_0 = 0 ≤ res(m)·h + b·dim X + ε; m ≥ 1 gives a play, so D ≠ ∅, h ≥ 0 | true | none |
| 1.6 nets, expansion, ports | swap on Bit; identity on Bit; invariant W; [M] fixing 0 | edge D, var D/2; edge 0, var D/2; var 2w(1−w)D; var ≤ Σ₀/M² + 2D/M ≤ₐ_d edge | Checks true; matches `Expands`, `Port` in SAM/Port.lean | none |
| 1.7 sampling and synchrony properties | one context; num(i) = num(j), f_i = −f_j; phases | equality; every echo 0 so the bound fails; phase(1,0,2) = 2, (0,1,2) = 4, (1,1,2) = 6 | true; matches `Sampling`, `Synchrony` in SAM/Spec.lean | none |
| 2.8 one round of gossip | (const_0, const_1), swap; const_0, const_(1/2), const_1 at a = 1 | var D/2, gap D, var after = 0 = D/2 − D/2; D ≤ D/4 + D + D/4 but D ≤ D/2 false | true; (a)–(c) rederived from the CN inequality | none |
| 2.9 lazy walks, gossip laws | identity seeds; stroll_1; (iii), (iv) rederived | both sides f(i); seeds [1] × trails give walk length 0; Σ_(s<n) edge/2 ≤ var(Y_0) | true | none |
| 2.10 telescoping, decay | f(i) = res(min(i, M))/res M; a = 1/2 | steps 1/res M ≺_d 1 yet f(M) = 1, f(0) = 0; f(3) = 1/8 = res(a³)·f(0) | true; polynomial length needed | none |
| 2.12 marks | m = 1, U(1) = W; U ≡ ⊤ | cuts ⊤ (t ≤ 0), W (0 < t ≤ 1), ⊥ (t > 1); flag = const_1 | true | none |
| 2.13 tree games | one letter, X(i₁) ⊓ X(i₂) = ⊥; J empty | y_nil ∈ X(i₁) ⊓ X(i₂) = ⊥, (a) gives ⊥; empty join ⊥ | true | none |
| 2.14 traces, casts, runs | fixed policies; sizes at n = L | constant held flags; (Lg² + L + 3)·L ≤ 3L²g² = 3t² | true | none |
| 2.15 consensus | S_i = −d(·, Z_i); rate ρ | (a² + b²)/2 − (a − b)²/4 = ((a + b)/2)²; 1-Lipschitz; 1 − 1/(2·10⁶) = ρ | true | none |
| 3.16 tiles; headline (d) | U a point, I = Bit, swap, x(0,1) = 1 | var 3D/8, land D/4, swap D/2, turn D/2; (b) 3D/2 = 3D/2; (d) 3D/8 ≤ −597D + 1.5·10⁶D | true; move and `bound` match SAM/Zig.lean | none |
| 3.16(d) constants | route arithmetic | 12·600 + 2 = 7,202; 720,200 ≤ 10⁶; 4,800 ≤ 2·10⁶; 64 ≤ 10⁶ | true | none |
| 3.17 powering | arithmetic of (a); k = 2^25 | V₀ − 100Ē_s ≤ 48R̄ − 68Ē_s ≤ 48R̄; 33,554,432 ≥ 32,000,000 | true; matches `Wind.discount`, `block_discount` | none |
| 3.18 towers; headline (e) | windows; tickets; h₀ = 2^50, n = 3·2^50 | card W_2 = (card U)³; 25 + (s+3)·2^25 ≤ h₀/2^15 + h₀/2^23; h = 2, 3h₀ ≤ 7h₀ | true; matches `Port.supply`, `expands` | none |
| 4.19 transform of a beat | N = 6 with (−1)^a; N = 4, rotation J; a = N | Σ u(2z) = 6·id ≠ 0; three sums 0; N copies of id have kernel ⊥ | true; power of 2 needed | none |
| 4.20 short convolutions | one tap; T = N with δ = 1; lost lanes | res(T)·dim f(U) ≤ res(N)·dim f(U); encode(N) = 0 collides; 2Lg² ≤ Lg³ − nL | true | none |
| 4.21 synchrony (headline) | a = b = 0, n = 1, m = 2, z = 1; one context | (0 − 2)·2 + 1·4 + 1 = 1 = 1·(2 − 1)²; equality | true; route matches `along`, `synchrony` in SAM/Sync.lean | none |

- Source locators: OAI26TSF read at all nine locators, with printed pages taken from the running heads (pp. 294, 295 ×3, 296, 301, 338, 341, 346). OAI26lib: 30 SAM files fetched at commit 25d68c0. Every declaration on the 21 Locator lines exists, and no file contains `sorry`.
- Library declarations opened at the pin: `tendsto_pow_const_div_const_pow_of_one_lt` (Mathlib/Analysis/SpecificLimits/Normed.lean), `Fintype.equivOfCardEq` (Mathlib/Data/Fintype/EquivFin.lean), `one_add_mul_le_pow` (Mathlib/Algebra/Order/Ring/Pow.lean, hypothesis −2 ≤ a), `ZMod.dft` and `ZMod.dft_dft` (Mathlib/Analysis/Fourier/ZMod.lean). Neither pinned library has internal types, a horizon, internal permutations or length categories; Mathlib has only `Hyperreal`.
- Cross-roadmap citations: 88 `*Needs:*` items over 33 supplier sections resolved (table below). Comparisons resolved: MetricPoincareInequalities §§1.1, 1.3, 2.4–2.7, 3.8, 3.9, 4.11, 4.12 (open head); ExpanderConstructions §§2.2, 3.1, 3.2, 4.1 and ConvolutionLayersAdjointsAndSpectra §2.1 (main); SamplingAndDiscreteFourierAnalysis §§1.1–1.3, 2.1, 2.5 (this head); SamplingFromExpandingNetsPartII §4.19(b) (open head).
- Downstream consumers: the board filings of ObstructionToMixingPartIII (§§1, 3–7, 21), ExtractionOfGaussianFlags (§§1, 6) and its Parts III (§§1, 2, 6, 8, 9) and IV (§2), and VerticalFluxReductionPartII (§6) match the README's list. The "Words with other meanings" targets also resolve: PressureLawsAndTaggedPacketsPartIV §2.2, SimultaneousFeasibilityOfPrices §1.1(d), ActivationOfProjectedProductsPartII, HyperfiniteLengthCategoriesPartII §§1.2(d), 4.10(c) and HyperfiniteLengthCategoriesPartVI §4.13(e).
- Automatic checks, rerun: full gate OK, every counter 0, including the supplier-gap count gaps=0. Dependency check: `depcheck: 147 roadmaps, 756 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`, with the LogVolumesOfLabelledMatricesAndTheirModels citations read at its open head.
- Elaboration: `lake env lean` on `TauCetiRoadmap/SamplingFromExpandingNets/Suggested.lean` gives no output (no error, no warning). The file declares nothing, so there is no `#check @name` comparison and no one-tactic probe to run.
- Filed text: 21 sections compared; departures: none. The closure laws of §2(a) are cited to LogVolumesOfLabelledMatricesAndTheirModels §1.1, which states the same four laws. The §16 Check of 300 random cases became a computed tile. The README makes explicit the testability that §§9, 17(b) and 18(c)–(d) left to the standing convention.
- Fingerprints: new roadmap, so no unit changes fingerprint.

Downstream use: synchrony (4.21; Summary; consumer ObstructionToMixingPartIII), 12 clauses: scale G → HyperfiniteLengthCategoriesPartII §1.2; length category C → HyperfiniteLengthCategoriesPartIII §§3.9, 3.12; clock c → 1.1; [N] small and nonempty → HyperfiniteLengthCategoriesPartII §4.12(a) with 1.1(a); objects X, Z → HyperfiniteLengthCategoriesPartIII §3.9; small I → HyperfiniteLengthCategoriesPartII §2.7(d); beats, locking, u-stable U → 1.3(a); injective internal num → HyperfiniteLengthCategories §3.6; num(i) ≼_q 1 → HyperfiniteLengthCategoriesPartII §1.1; legal f → HyperfiniteLengthCategories §§4.9–4.11; dim U, dim f_j(U) → HyperfiniteLengthCategoriesPartIII §§3.9, 3.12; echo(a, b) and its average with ≤ₐ_d → 1.7(b), HyperfiniteLengthCategoriesPartIII §4.16, HyperfiniteLengthCategoriesPartII §§4.12(d), 1.1. In Lean: not statable at the pins; the docstring is right.

Downstream use: supply (3.18(e); Summary; consumer SamplingFromExpandingNetsPartII §4.19(b)), 7 clauses: fast clock → 1.1; Port(c, V) → 1.6(c); dim V ≼_d 1 → HyperfiniteLengthCategoriesPartIII §3.9, HyperfiniteLengthCategoriesPartII §1.1; slim A, slim vertices, tiny seeds → 1.2(c); expansion at d → 1.6(a)–(b) with HyperfiniteLengthCategoriesPartVI §3.10 and HyperfiniteLengthCategoriesPartIV §1.2; site → 3.18(e); balanced internal map → 1.2(a), LogVolumesOfLabelledMatricesAndTheirModels §1.1. In Lean: not statable at the pins.

Downstream use: the tile inequality (3.16(d); Summary; used by 3.17(b)), 7 clauses: testable nonempty U, I → HyperfiniteLengthCategories §3.8; nets p, κ → 1.6(a), HyperfiniteLengthCategoriesPartII §5.14; κ expands at ω → 1.6(b); tile, keys, move → 3.16; F legal, within [0, 1] → HyperfiniteLengthCategories §4.11, HyperfiniteLengthCategoriesPartIV §1.2; variance, edge, price → 1.6(a), 2.11(b); ≤ₐ_ω and averages → HyperfiniteLengthCategoriesPartII §§1.1, 4.12. In Lean: not statable at the pins.

Overlap check: read SamplingFromExpandingNetsPartII, GlobalAndLocalRegisters, RestrictionSpacesOfStations, MetricPoincareInequalities and RestrictionSpacesOfStationsPartIII (the closest open roadmaps; the two other lists are empty). Nothing is shared. Part II consumes this roadmap by section. MetricPoincareInequalities owns the finite-state Poincaré calculus, which is compared here and not restated. The registers and stations roadmaps build other objects, and their "clocks" are those of SimultaneousFeasibilityOfPrices. Ownership: this roadmap owns clocks, beats, rigs, menus, nets, gossip, tiles, towers and synchrony; a search of main and the open heads for gossip, expanding nets, tile moves and synchrony finds them only here, in Part II as citations, and in MetricPoincareInequalities as comparisons.

Supplier citations on the `*Needs:*` lines (every section is new):

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | HyperfiniteLengthCategories §2.5 | yes, accepted design | yes | transfer and the quotation ★ |
| 1.1 | HyperfiniteLengthCategories §3.7 | yes, accepted design | yes | ℕˢ, ℤˢ, ℝˢ by ★ |
| 1.1 | HyperfiniteLengthCategories §3.8 | yes, accepted design | yes | horizonN; testable types (b), closure (c) |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.1 | yes, accepted design | yes | ≼_g, ≺_g, ≤ₐ_g, =ₐ_g and their laws (b) |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes, accepted design | yes | scales, v(G), moderate/tiny (d), testable iff |I|ₕ ≼_H 1 (e) |
| 1.1 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted design | yes | R_G, res, val |
| 1.2 | HyperfiniteLengthCategories §2.5 | yes, accepted design | yes | transfer and the quotation ★ |
| 1.2 | HyperfiniteLengthCategories §3.6 | yes, accepted design | yes | internal maps, predicates, finiteness, |A|ₕ |
| 1.2 | HyperfiniteLengthCategories §3.8 | yes, accepted design | yes | horizonN; testable types (b), closure (c) |
| 1.2 | HyperfiniteLengthCategories §4.11 | yes, accepted design | yes | closure rules of legality |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |
| 1.2 | LogVolumesOfLabelledMatricesAndTheirModels §1.1 | yes, open head | yes | balanced maps; closure (a) |
| 1.3 | HyperfiniteLengthCategories §3.6 | yes, accepted design | yes | internal maps, predicates, finiteness, |A|ₕ |
| 1.3 | HyperfiniteLengthCategories §3.7 | yes, accepted design | yes | ℕˢ, ℤˢ, ℝˢ by ★ |
| 1.3 | HyperfiniteLengthCategories §4.9 | yes, accepted design | yes | plots and legal elements |
| 1.3 | HyperfiniteLengthCategories §4.10 | yes, accepted design | yes | legality on internal types |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted design | yes | subobjects, dim; U ≤ V, dim V ≤ dim U ⇒ U = V (c) |
| 1.3 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design | yes | maps, images, kernels, rank |
| 1.4 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted design | yes | R_G, res, val |
| 1.5 | HyperfiniteLengthCategoriesPartII §2.7 | yes, accepted design | yes | small types, testable (d) |
| 1.5 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |
| 1.5 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design | yes | maps, images, kernels, rank |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, accepted design | yes | hyperfinite products, single, eval |
| 1.5 | HyperfiniteLengthCategoriesPartIII §4.16 | yes, accepted design | yes | codiagonal, sums, joins |
| 1.6 | HyperfiniteLengthCategories §3.6 | yes, accepted design | yes | internal maps, predicates, finiteness, |A|ₕ |
| 1.6 | HyperfiniteLengthCategories §3.8 | yes, accepted design | yes | horizonN; testable types (b), closure (c) |
| 1.6 | HyperfiniteLengthCategoriesPartII §1.1 | yes, accepted design | yes | ≼_g, ≺_g, ≤ₐ_g, =ₐ_g and their laws (b) |
| 1.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |
| 1.6 | HyperfiniteLengthCategoriesPartII §5.14 | yes, accepted design | yes | internal permutations form a group (f) |
| 1.6 | HyperfiniteLengthCategoriesPartIV §1.2 | yes, accepted design | yes | flags, within [a, b], const_a (c) |
| 1.6 | HyperfiniteLengthCategoriesPartVI §3.10 | yes, accepted design | yes | d² = pair(X,X) + pair(Y,Y) − 2pair(X,Y) (b) |
| 1.7 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |
| 1.7 | HyperfiniteLengthCategoriesPartII §5.14 | yes, accepted design | yes | internal permutations form a group (f) |
| 1.7 | HyperfiniteLengthCategoriesPartIII §4.16 | yes, accepted design | yes | codiagonal, sums, joins |
| 2.8 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |
| 2.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes, accepted design | yes | internal permutations form a group (f) |
| 2.8 | HyperfiniteLengthCategoriesPartIV §1.4 | yes, accepted design | yes | span (a); +, shift, scale (d) |
| 2.8 | HyperfiniteLengthCategoriesPartIV §3.8 | yes, accepted design | yes | frames, codes; order at positive mass (c) |
| 2.8 | HyperfiniteLengthCategoriesPartIV §3.9 | yes, accepted design | yes | joint frame of two flags |
| 2.8 | HyperfiniteLengthCategoriesPartVI §4.12 | yes, accepted design | yes | frame formula for d²; d² ≤ res(b)²·dim V (d) |
| 2.8 | HyperfiniteLengthCategoriesPartVI §4.13 | yes, accepted design | yes | pseudometric (a); mid, CN inequality (b) |
| 2.9 | HyperfiniteLengthCategories §4.11 | yes, accepted design | yes | closure rules of legality |
| 2.9 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |
| 2.9 | HyperfiniteLengthCategoriesPartII §4.13 | yes, accepted design | yes | telescoping; exact ascent/descent (e) |
| 2.9 | HyperfiniteLengthCategoriesPartII §5.14 | yes, accepted design | yes | internal permutations form a group (f) |
| 2.10 | HyperfiniteLengthCategoriesPartII §1.1 | yes, accepted design | yes | ≼_g, ≺_g, ≤ₐ_g, =ₐ_g and their laws (b) |
| 2.10 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted design | yes | R_G, res, val |
| 2.10 | HyperfiniteLengthCategoriesPartII §3.8 | yes, accepted design | yes | maxima attained on testable types (e) |
| 2.10 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |
| 2.10 | HyperfiniteLengthCategoriesPartII §4.13 | yes, accepted design | yes | telescoping; exact ascent/descent (e) |
| 2.11 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design | yes | maps, images, kernels, rank |
| 2.11 | HyperfiniteLengthCategoriesPartIV §2.6 | yes, accepted design | yes | layer lifts |
| 2.11 | HyperfiniteLengthCategoriesPartIV §3.10 | yes, accepted design | yes | moments and the pairing |
| 2.11 | HyperfiniteLengthCategoriesPartIV §3.11 | yes, accepted design | yes | cone identities; feed(X, f, Y) (d) |
| 2.11 | HyperfiniteLengthCategoriesPartVI §3.10 | yes, accepted design | yes | d² = pair(X,X) + pair(Y,Y) − 2pair(X,Y) (b) |
| 2.12 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |
| 2.12 | HyperfiniteLengthCategoriesPartIV §1.2 | yes, accepted design | yes | flags, within [a, b], const_a (c) |
| 2.12 | HyperfiniteLengthCategoriesPartIV §1.4 | yes, accepted design | yes | span (a); +, shift, scale (d) |
| 2.13 | HyperfiniteLengthCategories §2.5 | yes, accepted design | yes | transfer and the quotation ★ |
| 2.13 | HyperfiniteLengthCategories §3.6 | yes, accepted design | yes | internal maps, predicates, finiteness, |A|ₕ |
| 2.13 | HyperfiniteLengthCategories §4.11 | yes, accepted design | yes | closure rules of legality |
| 2.13 | HyperfiniteLengthCategoriesPartII §1.2 | yes, accepted design | yes | scales, v(G), moderate/tiny (d), testable iff |I|ₕ ≼_H 1 (e) |
| 2.13 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |
| 2.13 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design | yes | maps, images, kernels, rank |
| 2.13 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, accepted design | yes | hyperfinite products, single, eval |
| 2.13 | HyperfiniteLengthCategoriesPartIII §4.16 | yes, accepted design | yes | codiagonal, sums, joins |
| 2.14 | HyperfiniteLengthCategoriesPartII §4.13 | yes, accepted design | yes | telescoping; exact ascent/descent (e) |
| 2.14 | HyperfiniteLengthCategoriesPartIII §3.9 | yes, accepted design | yes | subobjects, dim; U ≤ V, dim V ≤ dim U ⇒ U = V (c) |
| 2.14 | HyperfiniteLengthCategoriesPartIV §1.4 | yes, accepted design | yes | span (a); +, shift, scale (d) |
| 2.15 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |
| 2.15 | HyperfiniteLengthCategoriesPartII §4.13 | yes, accepted design | yes | telescoping; exact ascent/descent (e) |
| 3.17 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |
| 4.19 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |
| 4.19 | HyperfiniteLengthCategoriesPartII §5.14 | yes, accepted design | yes | internal permutations form a group (f) |
| 4.19 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design | yes | maps, images, kernels, rank |
| 4.19 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, accepted design | yes | hyperfinite products, single, eval |
| 4.19 | HyperfiniteLengthCategoriesPartIII §4.16 | yes, accepted design | yes | codiagonal, sums, joins |
| 4.19 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, accepted design | yes | dim Πₕ A_i = Σ dim A_i (d) |
| 4.19 | HyperfiniteLengthCategoriesPartIII §5.18 | yes, accepted design | yes | reindexing (d); 2^b copies keep the kernel (e) |
| 4.19 | HyperfiniteLengthCategoriesPartIII §5.19 | yes, accepted design | yes | peeling (b), triangular rank (c) |
| 4.20 | HyperfiniteLengthCategoriesPartII §2.6 | yes, accepted design | yes | R_G, res, val |
| 4.20 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |
| 4.20 | HyperfiniteLengthCategoriesPartIII §3.12 | yes, accepted design | yes | maps, images, kernels, rank |
| 4.20 | HyperfiniteLengthCategoriesPartIII §4.15 | yes, accepted design | yes | hyperfinite products, single, eval |
| 4.20 | HyperfiniteLengthCategoriesPartIII §4.16 | yes, accepted design | yes | codiagonal, sums, joins |
| 4.20 | HyperfiniteLengthCategoriesPartIII §4.17 | yes, accepted design | yes | dim Πₕ A_i = Σ dim A_i (d) |
| 4.20 | HyperfiniteLengthCategoriesPartIII §5.19 | yes, accepted design | yes | peeling (b), triangular rank (c) |
| 4.21 | HyperfiniteLengthCategoriesPartII §4.12 | yes, accepted design | yes | [n] small for moderate n (a); avg laws, products (d) |

Source independence: 16 passages compared with 2 sources (7 of OAI26TSF at its locators, 9 docstrings of OAI26lib), none shared beyond forced technical phrases; largest share OAI26lib, 21 of 34 locators (OAI26TSF 13); contents compared with OAI26lib's SAM files and OAI26TSF §11: independent, the layer order being the one the needs lines force.

Research link: supply, synchrony and the tile inequality are tools of the sampling theorem (OAI26TSF Theorem 11.6; OpenAI, 2026), which the collection's formal proofs of finiteness of Tate–Shafarevich groups and of the rank and zero statements for elliptic curves use; rests on the README's Summary and on OAI26TSF §11.1 and Theorem 12.9.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the tests of published mathematics, personal mathematics and importance: supply, synchrony and the tile inequality are `Port.supply`, `synchrony` and `Zig.bound` of openai/math (commit 25d68c0, no `sorry`), work built on arithmetic tensor geometry. Field: mathematics. Sources' author OpenAI; pull request author CBirkbeck: no match.

## Not verifiable

- The five HyperfiniteLengthCategories roadmaps were read in their accepted designs on the board. No pull request or copy on main exists, so the cited sections may still change before those roadmaps land.
- OAI26TSF was read at its locators and the pages around them. The proofs of Theorems 11.6 and 12.9 were not read in full; the README only compares them and never uses them.

## Source issues

- none

## For the human reviewers

- none
