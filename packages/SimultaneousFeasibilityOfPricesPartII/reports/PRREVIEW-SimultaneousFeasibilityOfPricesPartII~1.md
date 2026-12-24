# Review of SimultaneousFeasibilityOfPricesPartII (pull request #8496 at 2c424ca)
**Verdict:** accepted

**Summary.** Accepted. Every route I recomputed holds, and so do the Lean statements of the smoothing lemma 3.9(c): I followed the shift, step and telescope argument, and an exact computation at the boundary sizes gave no counterexample. The supplier addition ConvexAnalysisAndDuality §1.5 is correct, with its proof route and all five Checks. The fifteen sampled sections match the OpenAI library at its locators, and the manuscript locators are right. There are three small corrections and one format note, none blocking: the stated home of the stitching of tests, a missing §0.5 on the *Needs:* line of 3.9, a sentence of the description, and a missing consumer line in ConvexAnalysisAndDuality. Three facts are left for the human reviewers: ownership against two board packages, the licence of the sources, and the arrangement.

## C01 — 0.21 names SimultaneousFeasibilityOfPrices as the home of the stitching of tests, but the family's own plan puts it in ActivationOfProjectedProducts

A reader who follows the pointer looks for the stitching of tests in the wrong roadmap. When the base part is written, the pointer will also invite a third copy of the definition.

The first sentence of 0.21 (line 78) says the section "belongs in SimultaneousFeasibilityOfPrices, Layer 1". The Conventions (line 21) and Scope and ownership (line 923) list it among the base part's objects. The filings say otherwise:
- The filing of SimultaneousFeasibilityOfPrices (board issue 41540) cites stitching from ActivationOfProjectedProducts Part I §3(d) and does not plan it itself.
- The filing of ActivationOfProjectedProducts (board issue 41530) states it there, in its §3(d), for a test X and an exact test Y, with the same generators (d + e, ℓ, f).
- The open ActivationOfProjectedProductsPartV, at its head, cites it as "ActivationOfProjectedProducts §2.3(d): stitching" in its supplier contracts.

The smallest repair keeps the statement here, since neither base text exists in the repository. It changes the three pointers to say that 0.21 belongs in ActivationOfProjectedProducts, in the section ActivationOfProjectedProductsPartV cites as its §2.3.

## C02 — The *Needs:* line of 3.9 lists Mathlib only, but 3.9(a) and (b) are stated in the scale of §0.5

The scheduler reads 3.9 as free of the rest of the roadmap and can hand it out before the scale exists. An implementer of (a) and (b) then has no M or T to state them with.

The window of 3.9 (line 646) bounds #ι by M^3, increments by M^24, sizes by T^60, the ray by 2T and k by T^12 ≤ k ≤ T^30. The derivation of (a) and (b) from (c) uses `8M^24 ≤ T^3` and `4M^27·T^9 ≤ T^12`, which come from the scale (§0.5(b) and the Sizes convention). Yet the *Needs:* line (line 665) and the Layer 3 Dependencies ("3.9 uses Mathlib alone", line 703) name no section, and no transitive path from 3.9 reaches §0.5. Only the general form (c) needs Mathlib alone. The repair is to add §0.5 to the *Needs:* line of 3.9 and to its sentence in the Dependencies paragraph, saying that only (c) uses Mathlib alone.

## C03 — The description calls every roadmap the README names off main, other than the listed prerequisites, a consumer

A reader of the description takes SimultaneousFeasibilityOfPrices and the two ActivationOfProjectedProducts parts for later users of this roadmap. They are not.

The sentence is "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." In the README:
- SimultaneousFeasibilityOfPrices is the base part, whose material Layer 0 states in its place.
- ActivationOfProjectedProducts and ActivationOfProjectedProductsPartIV are named only in the Conventions and in Scope and ownership: to keep the arena's "bank" apart, and to note that environments carry a number field.
- SimultaneousFeasibilityOfPricesPartIII is named in Scope and ownership as the owner of expeditions.

Text that would be right: "Roadmaps on main are cited by name. SimultaneousFeasibilityOfPrices is the base part whose sections Layer 0 states in its place; ActivationOfProjectedProducts, ActivationOfProjectedProductsPartIV and SimultaneousFeasibilityOfPricesPartIII are named for scope only; SimultaneousFeasibilityOfPricesPartIV, SimultaneousArithmeticRealizationPartV and the three end goals are consumers. None of them is a prerequisite."

## N01 — ConvexAnalysisAndDuality gains §1.5 but no line in its Downstream consumers naming this roadmap as the user of §1.5

The added section is the only change to `TauCetiRoadmap/ConvexAnalysisAndDuality/README.md`. A one-line entry under its `## Downstream consumers` (line 1134) would tell a reader of that roadmap who uses §1.5: "SimultaneousFeasibilityOfPricesPartII uses the first statement of 1.5 for the threat of an unsolved book (its 0.17(d)(i))".

## Verified sound

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 0.1 grids, shapes (sample) | masses 1, 2; flip of two slots | vol(code (c, c′)) = 1 + 2 = 3; flip is an iso, 3 = 3; Gems/Shape.lean has `m_big : 1 < m`, vol_prod, relabel_of_iso | holds; locator matches | none |
| 0.2 tokens (sample) | fork with two depth-1 arguments; fork with no argument | 1 + max(1, 1) = 2 vs Σ-variant 3; no argument: sup ∅ + 1 = 1, vol K + vol I = 0; Token.lean depth = sup + 1 | holds | none |
| 0.4 blocks, prices (sample) | diff(x, x); rebate | 2·size slots; Bundle.lean diff on x.prod y, rebate = Σ_v wt·(cold − hot) of proj(x, 0, B) | matches | none |
| 0.5 scale (sample) | J = 10^6; J = l = 2^30; M = J = 2 | 65536·log₂10^6 ≈ 1.306·10^6 > 10^6, so M > 2^J; 1966080 ≤ 2^30; R^J = 256² = 65536 = 2^16 | holds | none |
| 0.10 tapes, DPI (sample) | f = u₁, h = id, a > 0 | condition 2 fails; generator depth ≤ 0 + (−a) < 0; DPI.lean unmix/dpi: hypotheses recall, inj, 0 ≤ a | holds; matches | none |
| 0.14 cabinets, books (sample) | depth induction; ≤ T tokens; M tickets | M·(M²)^d + 2 ≤ (M²)^(d+1); T·M^(2J) = T³; M·M⁵ = M⁶ ≤ T; Book.lean nt ≤ M², nj ≤ M | holds | none |
| 0.15 atoms (sample) | cash-only book; one joint at v | atoms = {nil}; {nil, A}; M² + M·M ≤ M³; Atom.lean atoms_card ≤ M³ | holds | none |
| 0.18 price lemmas (sample) | one slot, a = −1, 0 | −r − ε ≤ fare ≤ −r + ε; both ends 0 at a = 0; Blank.lean blank_bound needs \|s_i\| ≤ 1; tap_cool for all real a | holds | none |
| 1.1 gaps (sample) | shelf 5 → 3, two copies of k | for d < 2, t = 5 − d > 3: k not t-plenty, least gap 2 = #l; hero k: gap 0 | holds | none |
| 1.4 peeling (sample) | n = 2; hypotheses | inner term 2·cold A − cold(A·A) ≥ 0; Peel.lean: rich d, size ≤ d, d·M⁵ ≤ r ≤ H, calm price within F⁻¹ | holds | none |
| 2.6 minting (sample) | u ≥ T | (2u + 2)M ≤ uM²; uM⁷ ≤ uT; G(M + 3)π ≤ M⁴π; Mint.lean: T ≤ u, uT ≤ d, uT ≤ H, kernel print within F⁻¹ | holds | none |
| 3.9(c)(i) (sample; Lean) | \|ι\| ∈ {1, 2}, N ∈ {1, 2, 3, 4}, k ∈ {2, 3}, Z ∈ D+1…D+3, random c ∈ [0, K], wild beyond Z + 1 | max(lhs − rhs) = 0 exactly (equality only at #s ≤ 1); step bound n·2K/N needs D + n ≤ Z | holds | none |
| 3.9(c)(ii) (Lean) | same grid, ρ ∈ {(1), (2), (1,0), (1,1)} | max(lhs − rhs) from −8.50 to −1.21; k·marg(ρ) = E_β[c(noise + kρ) − c(noise)] | holds | none |
| 3.9(a), (b) from (c) | K = M²⁴, N = T⁷, Z = T⁶⁰ | D ≤ M³T⁷ + 2T³¹ ≤ T³⁴; 4M²⁴/T⁵ ≤ 2/T³; 4kM²⁴/T⁵ + 2M²⁷T⁷ ≤ k/T²; Smooth.lean Window, additive, batch | holds | C02 |
| 3.10 heated quote (sample) | sizes | T⁶⁰M⁵ ≤ T¹⁰⁰; T³⁴M⁵ ≤ T¹⁰⁰; 2T·T³⁰ ≤ T¹⁵⁰; 1/T⁴⁰⁰ ≤ k/T²; Heat.lean hot = 𝔼 pre | holds | none |
| 5.15 holdings, act (sample) | weight; its Check | L − l⁴ ≥ Ll/(l + 1) iff L ≥ l⁴(l + 1) ≤ l³²; weight(l³⁰) = L − l³² ≤ 0; Equity.lean G⁶⁰, G⁴⁴, G⁴⁰ | holds | none |
| 5.16 waypoints (sample) | allowance expansion | pot + mass·proceeds + tank(1/G⁴ − 1/(2G²)) + (u + runs)tank/G⁴⁰; 1/G⁴ + 1/G³⁰ + 1/G³ ≤ 1/(2G²) | holds | none |
| 5.17(e) inventory theorem (headline) | empty extra; Theorem.lean | convexHull ∅ = ∅, so no bank exists; the proof is of_books, seal, threat, deny, as routed | holds | none |
| 2.7(e) seals (headline) | radii | d_J = T^(5J) ≥ T³⁰⁰ (J ≥ 60); d_0 = F^(5+5J) ≤ R²⁰; R²⁰ + F⁵/4 ≤ R³⁰; T³⁰⁰ ≤ F² | holds | none |
| 5.17(d) seal against threat (headline) | final inequality | tank/G³ ≤ 3 + 2·tank/G⁶⁴ fails once tank > 6G³; tank ≥ T¹² | holds | none |
| 4.12(f) schedules (headline) | witness scale | n = 245760 ≤ 2³⁰; u = 2³⁰(2^245760 − 1) ∈ [G⁸, G⁹]; runs < 2⁴⁸ ≤ l² = 2⁶⁰ | holds | none |
| 0.21 stitching (C01) | Ω = {0, 1}, dry ports | nonconstant generator has depth d + e ≤ a + b, so ex(a + b + 1, id) is not stitched | statement holds; home pointer wrong | C01 |
| 0.17(d) threat (uses §1.5) | rounding; margin | (1/3, 2/3), T = 3 → (1, 2); (1/2, 1/2) → (2, 2) ≤ 5; T/(2M) = M^(J−1)/2 ≥ M³² | holds | none |
| ConvexAnalysisAndDuality §1.5 | the Checks; empty ι; strict segment | (3/5, 2/5) gives 1/5 at both ends, uniform 0; {(−2,1), (1,−2)} forces p = 0; a = (u + 1)/g_i < 0 lands in the closure | holds | N01 |
| 1.3(b) settling | ℕ, f(n) = −n, δ = 1 | conclusion fails for ε < 1; hypotheses force ε > D/N ≥ 1 | holds | none |
| 4.11(f) catalyst | n = 2 | c + 2a ⇒_κ c + b + a ⇒_κ c + 2b, label 2κ | holds | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.1, 0.3, 0.4, 0.7, 0.9, 0.10, 0.21 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd, "1.6 Reads, tests and recoverability" | yes | ports, reads, tests, pull-back, retiming, shift, determines, Can, ≤, T ≤ T, S ≤ S + T, lower depths |
| 0.9, 0.10, 0.21 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 80c867c, clause (o) | yes | transitivity, 0 ≤ T, sums, shifts, ex(d, f) ≤ T iff T determines f at d |
| 0.17 | ConvexAnalysisAndDuality §1.5 | yes, on this branch | yes | ι finite nonempty, s convex avoiding the open negative orthant; used with ι the trades |

- Source locators checked: the fifteen sampled sections against 51 OAI26lib files at 25d68c0 (declarations, hypotheses, constants); 13 OAI26TSF locators (Theorem 9.9 p. 238, §9.2 p. 237, §9.3 p. 242, Definitions 9.17/9.18/9.23/9.25/9.26 pp. 242/243/248/249/257, p. 241, Theorem 8.40 p. 196, Definition 8.3 p. 168, conclusion pp. 259–260); printed pages equal the page markers.
- Every other Locator line was checked by name: all declarations it names are present in the cached files.
- Library declarations opened at the pins: the 22 Mathlib names of the supplier contracts (`#check`); Tau Ceti `LowerSemicontinuous.exists_add_mul_dist_le_and_lt_add_mul_dist` (TauCeti/Topology/MetricSpace/Ekeland.lean, complete metric space) and `TauCeti.exists_forall_dual_pos_iff` (TauCeti/Geometry/Convex/Cone/Alternative.lean). TauCeti/Statistics/Decision/CompleteClass.lean has only a private separation step, so §1.5 duplicates no public declaration.
- Cross-roadmap citations resolved: the three in the table; DiscreteTimeFinance §1.4 on main. Every board package named in prose exists on the board: SimultaneousFeasibilityOfPrices, its Parts III and IV, SimultaneousArithmeticRealizationPartV, ActivationOfProjectedProducts and its Part IV.
- Automatic checks at this head: all passed. The dependency check printed `depcheck: 117 roadmaps, 526 edges, 0 problem(s)`; the section check printed `sections: 0 finding(s) against 7fa35c9a5930`.
- Elaboration: `lake env lean` on Suggested.lean gives two `sorry` warnings only (lines 83, 97). Every binder is in each signature (there is no `variable` block); the `#check @` types match README 3.9(c). One-tactic probes (`simp`, `aesop`) fail on both theorems, so neither is padding.
- Filed text: 24 parts compared (§§1–18, the scope, statuses, owned-elsewhere, notation and comparison paragraphs, the end goal, the sources); departures: none. Part I's citations are carried as Layer 0 because Part I has no text, and "Part I §16" as ConvexAnalysisAndDuality §1.5, which is where the Part I filing (board issue 41540) itself places it. §8's route is carried as corrected by the earlier red-team finding.
- Wording: shared 8-word runs between the README and OAI26TSF plus all cached OAI26lib files are only the manuscript title and formula fragments.

Downstream use: the inventory theorem 5.17(e), 9 clauses: palette P → 0.6(c); extra E → 0.7(a); wallet bank W → 0.12(e); finite set of ≤ M tickets → 0.7(h); table p on C^tok → 0.1(c), 0.7; heights h → 0.7; Blanket → 0.7(b); Cap → 0.7(f); Holds (Prices, Cut, Honest, Adds) → 0.7(c)–(e), (g), (h).
Downstream use: seals 2.7(e), 7 clauses: book B → 0.14(a); mask → 0.11(a); state, potential, forward ball → 1.2; tower, readiness → 2.5; cold atoms → 0.15(b); calm → 2.5; gap of size 0 → 1.1.
Downstream use: the smoothing lemma 3.9(c) in Lean, 6 clauses: finite type with decidable equality → Mathlib `Fintype`, `DecidableEq`; multisets, card, nsmul → Mathlib `Multiset`; increment bound → hypothesis `hc`; spins → `Fin k × (ι → Fin N)`; uniform average → Mathlib `Finset.expect`; background, marginal → `spinBackground`, `smoothedMarginal`.

Overlap check: read PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartIV, ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartXII and ArithmeticTensorProductFormulaPartVIII (the lists on main and by results are empty). One object is shared: the stitching of tests is stated here as 0.21, and ActivationOfProjectedProductsPartV cites it from the board package ActivationOfProjectedProducts, which has no text, so its owner in the repository is this roadmap (C01). For ConvexAnalysisAndDuality §1.5: its only open revisions are #5447 and #7833, which merge cleanly with this head and add no §1.5. ParetoEfficiencyAndScalarization (open) states weighted-sum scalarization, a corollary of §1.5 rather than a second copy.

Source independence: 20 passages compared with 2 sources (the Lean statements and docstrings of 15 sampled sections plus 5 Checks and routes against OAI26lib, the Comparison with the manuscript against OAI26TSF), none shared. Largest share: OAI26lib, 37 of 49 locators (36 Locator lines and the consumer pointer, against 12 OAI26TSF locators). Contents compared with OAI26lib: Layers 1–5 follow its Inv module folders, in an order the *Needs:* lines force and the filed text fixes; the manuscript's §9.3 route is different.

Research link: the inventory theorem is the closed form of Theorem 9.9 "Simultaneous feasibility" of OAI26TSF (OpenAI, 2026), the feasibility step behind its finiteness of Tate–Shafarevich groups; OAI26lib Gate/Curtain.lean and Gate/Audience.lean apply it once. This rests on the README's References and Downstream consumers and on the cached texts.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by … openai/math"): openai/math at 25d68c0 carries all four headlines (Inv/Theorem.lean `Palette.inventory`, Lock.lean `Bank.seal`, Execute/Close.lean `Seal.deny`, Route/Schedule.lean `schedule`) and the central notions, and OAI26TSF builds on arithmetic tensor geometry (§1, p. 3). Field: mathematics. No author matches CBirkbeck.

## Not verifiable

- none: every text the sample needed was in the sources cache (OAI26lib at 25d68c0, OAI26TSF).

## Source issues

- none

## For the human reviewers

- Layer 0 (19 sections) states objects planned by two board packages that have no text: SimultaneousFeasibilityOfPrices (board issue 41540) and ActivationOfProjectedProducts (board issue 41530, the stitching of 0.21). When either is written, one roadmap must cite the other.
- Licence: every source is openai/math at 25d68c0, machine-written and unrefereed (Apache-2.0 per the filed licence statement, with the copyright placeholder unfilled). `spinBackground` and `smoothedMarginal` generalise OAI26lib Quote/Smooth.lean `Window.back` and `Window.marg`, under other names and binders.
- Arrangement: Layers 1–5 follow the OAI26lib Inv module folders (Lock → Layers 1–2, Quote → 3, Route → 4, Execute → 5). The filed text (board issue 41541) fixes this sectioning, and the *Needs:* lines force the order.
