# Review of ExtractionOfGaussianFlagsPartV (pull request #9510 at cc39791)
**Verdict:** needs changes

**Summary.** Changes are needed for one finding, which is about how suppliers are cited and how the project schedules work from those citations. The 180 citations of HyperfiniteLengthCategories and its Parts II, III, IV and VI on the lines of needs and in the Dependencies carry no section sign. The project's tools therefore record none of these supplier edges, although twelve of the cited ids are also ids of this roadmap's own sections. The mathematics holds up: the sampled locators agree with the collection's Lean files; the profile lemma, the division-ring rank and cost bounds and the three Gaussian estimates were re-derived or computed; and the filed text is carried without departure. There is one small correction (the description's account of prerequisites) and no format note, and one licence fact is left to the human reviewers.

## R01 (P2) — The citations of the five HyperfiniteLengthCategories roadmaps carry no section sign, so no tool records those supplier edges

Every section of 1.4 and of Layers 2 and 3 rests on HyperfiniteLengthCategories and its Parts II, III, IV and VI. Its lines of needs and the Dependencies lists cite them 180 times in the form `HyperfiniteLengthCategoriesPartII 2.6`: the roadmap's name, then a bare id. The Conventions (line 30) adopt that form on purpose. The project schedules sections from these lines, and an id without a sign of its own is dropped whenever this roadmap has a section of that number. Twelve of the cited ids are ids of this roadmap (1.1–1.4, 2.5–2.8, 3.10–3.12, 3.14). For example, the needs line of 2.5 (line 174) cites `HyperfiniteLengthCategoriesPartII 2.6; HyperfiniteLengthCategoriesPartII 2.7`, and 2.6 and 2.7 are this roadmap's next two sections.

The section check run at this head reads, beyond this roadmap's own sections, only the signed citations of four suppliers (ControlledPermutationNetworks, ContinuousRankLatticesAndFiltrationsPartIII, ExtractionOfGaussianFlagsPartIV and ExtractionOfGaussianFlags). It reads none of these five. So no section-level edge from 1.4, 2.5–2.9, 3.10–3.12, 3.14–3.21 or 3.23 to the hyperfinite framework is recorded. The five roadmaps are neither on main nor open pull requests; each exists only as a design on the board. I compared all 42 ids the README cites against those designs by hand, and each exists with the cited subject. The mathematics is therefore not in doubt; the problem is the record the project schedules from.

The smallest change is to write each citation with the roadmap's name and a sign: `HyperfiniteLengthCategoriesPartIII §§2.7, 2.8 and 3.9`, `HyperfiniteLengthCategories §2.5`. This applies on the eighteen lines of needs (lines 137, 174, 196, 216, 238, 265, 296, 319, 338, 380, 399, 420, 435, 452, 470, 489, 507 and 544) and in the Dependencies (lines 155, 282–286 and 558–571). The sentence of the Conventions that describes the bare form (line 30) would then be deleted. After that change, the section check will report these citations as unresolved until the five roadmaps are opened as pull requests. That is the true state: this roadmap cannot be checked against them before then, and the merge order already puts them first.

## C01 — The description calls every roadmap that is neither on main nor in the merge-order list a consumer, but five such roadmaps are prerequisites

The description says: "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." HyperfiniteLengthCategories and its Parts II, III, IV and VI are on neither list, yet they are on the lines of needs of 1.4 and of every section of Layers 2 and 3. Suggested text: "The README also rests on HyperfiniteLengthCategories and its Parts II, III, IV and VI, cited on the lines of needs of 1.4 and of Layers 2 and 3. They come before this roadmap in the merge order, are not yet pull requests, and must merge first."

## Verified sound

| statement | instances tried | values computed (one side / other side) | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a)–(b) additive factorisations | A = {a}, X = {1,2,3}, n = 2; fibres {1,2},{3,4} | f(δ_a)² = f(0) = 1 rules out one layer; (1 2 3) = (1 3)(1 2); (1 3)(2 4) respects, does not keep | holds; Factors, factors_keeps, factors_respects present | none |
| 1.2 Checks | m = 0; n = 3, m = 2 | hlength(0,n) = 4n; 5·3·5 = 75, 150 ≤ 4·3·3·5 = 180 | holds | none |
| 1.3 / `short_menu` (headline) | \|I\| = 0; m = 0; CNOT with s = {1}; σ a 3-cycle | L = 0, Γ = {1}, both sides x(u); without descent the left side ignores x(e(2)); σ♯x has its 1 at 2 | route re-derived; matches small_menu (Pres = DescendsTo, move σ = x∘σ⁻¹) | none |
| 1.4 scripts, echo laws | \|I\|ₕ = 0; NOT on two rows | L = 0, Γ = {1}; echo flips the bits at u₀, u₁ only | holds; Scripts, scripts present | none |
| 2.5(a)/(b) profile lemma | r = iΔ at b = 4; r ≡ 0; b = 1, 2, 3 | 4Δ ≤ 20Δ; 4Δ > 0 without the step inequality; bounds −2Δ, −2Δ, 0; columns ≤ 2b² + b − 1 < 2m | algebra of route rechecked; matches cone | none |
| 2.6 corner | dim V = 1, m = 2, X = second row | prof = 0, 0, 1; with reversed fill 1, …, 0 | holds | none |
| 2.7(b)/(d) rank (headline) | T ≡ ⊤, dim V = 2, b = 4; two axes in k², b = 4, 16 | bound −72; mean ≤ 37.49 against bound 8; deficits 2.507 and 9.301 ≈ √(m/π) | step re-derived from 2.6(c) and (a); matches Stable.rank | none |
| 2.7(c)/(d) cost (headline) | b = 1, 2, 3; general | trivial bound 2m·dim V + 2mε lies below 8b·dim V + 10mε; route gives exactly 8B·dim V + 10Mε | holds; matches Stable.cost_bound | none |
| 2.8(d) | f = id, dim 2, s = (⊥,⊥), A = U = ⊤, B = Y = ⊥ | 2 ≤ 0 + 0 + 2; 2 ≤ 0 without the last term | holds | none |
| 2.9(a)–(c) codecs | X₁ = X₀ = T; key with c sources | deal(T,T) has T's averages; count(y) + count(invert y) = 2M; damage route ≤ 4β | holds | none |
| 3.10 ensembles | dims 1 and 3, a = ⊤, ⊥ | mass 2, dim a = 1/4, against 1/2 for normalised means | holds; Lab, mass, mean present | none |
| 3.12(a) wall (headline) | two lines in a plane; ⊤ against dim a =ₐ 1 | leak(ℓ₁, ℓ₂) = 1/2, walls differ, dims equal | criterion needs wall a ≤ wall b, as wall_eq_iff does | none |
| 3.12(c) | a = ℓ₁, b = ℓ₂, x = ℓ₃ | (x ⊔ b) ⊓ a = ℓ₁ ≠ x ⊓ a = ⊥ without Ports | holds; modular lattice identities rechecked | none |
| 3.13 calibrated systems | empty system; const_c, const_−c | (0,0) a beam; res c·tr Z − res c·tr Z = 0 | holds; Opp, Splits, Bay, Cal, Beam agree | none |
| 3.14 rescoring | f = id, 2x; f = x³, r = 1 | rest = 0; b = 3, g(0) = 0, g(1/2) = 1, g(±1) = ±1, slope ≤ 6; (d+1)³ − d³ > d | holds; Gentle, rest agree | none |
| 3.15 literal bits | r = 1, x = 0; non-integer c | h₀(0) + h₁(0) = 0; step energy 1/4; flip gives 1/2 against −1/2, d2 = 1 | holds; spin_pair has the +1/4 | none |
| 3.16 Horn, waves | const_1, const_2, const_3 / const_2 | Horn holds; fails at i = 1, j = 2 | holds; Horn, Wave agree | none |
| 3.17 pullbacks | Ω = {1,2,3}, g = (1 2), h = (2 3) | pull(X, gh)(1) = X(2) = pull(pull(X,g),h)(1); other order X(3) | holds; pull_mul agrees | none |
| 3.18 cables | identity cable; ℓ₁ linked to ℓ₁ and ℓ₂ | budget 1; Horn(0, bit ℓ₁, bit ℓ₂) fails at i = 0, j = 1 | holds; Cable fields agree | none |
| 3.19 glasses | show = id | parse = equal walls; sh(X) = X | holds; Parse, Glass agree | none |
| 3.20(c) | three lines, c = ⊤, ⊥ | join ⊤, bad 0; join ℓ₂, bad 1, as ExtractionOfGaussianFlags §2.7 Checks | holds; both directions rechecked | none |
| 3.21 trays | full tray; slice | share 1; share = width | holds; Tray, share, Wide agree | none |
| 3.22 projectors | b = 4; a = b = ⊤ | B/M = 1/5, 32B/M = 32/5; Half(⊤,⊤,ε) needs ε ≥ 1; δ = (32B + 20Mε)·dim V | holds | none |
| 3.23 keyed families | s = ∅ | echo fixes every column of r | holds; Keyed, Ray.word agree | none |
| 4.24(a) `hingeSq_expansion` (headline) | 300 random (s, x, y); s = 1, x = 10, y = 0.1 | max(left − bound) = 0; left 1e−14, against 0.0100 with P(Z ≤ −10) | holds; matches taylor | none |
| 4.24(b) `hingeSq_heat` (headline) | (s,t) = (1,.5), (.6,.8), (0,1.3), (2,0); x = −1, .2, 1.5 | sides agree to 1e−7; s = 0 allowed (combo has no s > 0) | holds | none |
| 4.24(c) `hingeSq_heat_step` (headline) | 20000 random (s, t, x); x = 0 | max left/bound 0.019; remainder 0 at x = 0; c₃ = 3.19154 | holds; matches heat, taylorC | none |
| R01: needs line of 2.5 | line 174 | cites HyperfiniteLengthCategoriesPartII 2.6, 2.7; own §§2.6, 2.7 exist; no edge to that roadmap read | defect of form | sign all 180 |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ControlledPermutationNetworks §§5.1, 5.3, 5.7, 5.8 | head of the open pull request that adds it | yes (5.3, 5.7, 5.8 read) | |
| 1.2 | ControlledPermutationNetworks §§2.3, 6.1, 6.2, 7.2, 7.3 | same | yes (7.3 lengths read) | |
| 1.3 | ControlledPermutationNetworks §§1.1, 1.3, 1.4, 6.1, 7.4 | same | yes (1.3, 1.4, 7.4 read) | |
| 1.4 | HyperfiniteLengthCategories 2.5, 3.6; HyperfiniteLengthCategoriesPartII 5.14; HyperfiniteLengthCategoriesPartVI 4.13 | board design only | yes (headings; 4.13(e) read) | R01 |
| 2.5 | HyperfiniteLengthCategories 4.9–4.11; HyperfiniteLengthCategoriesPartII 2.6, 2.7, 4.12, 4.13 | board design only | yes (headings) | R01 |
| 2.6 | HyperfiniteLengthCategoriesPartIII 2.7, 2.8, 3.9, 3.12, 4.15–4.17 | board design only | yes (headings) | R01 |
| 2.7 | HyperfiniteLengthCategories 3.6, 3.8, 4.9–4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIII 2.7, 3.9, 4.17 | board design only | yes (headings) | R01 |
| 2.8 | HyperfiniteLengthCategoriesPartIII 2.8, 3.9, 3.12, 3.14; HyperfiniteLengthCategoriesPartVI 4.14 | board design only | yes (4.14(a) read) | R01 |
| 2.9 | HyperfiniteLengthCategories 3.6, 3.8, 4.9–4.11; HyperfiniteLengthCategoriesPartII 3.8, 4.12; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartVI 4.14 | board design only | yes (headings) | R01 |
| 3.10 | HyperfiniteLengthCategories 3.6, 3.8, 4.9–4.11; HyperfiniteLengthCategoriesPartII 4.12; HyperfiniteLengthCategoriesPartIV 1.2–1.4, 2.7, 3.9, 3.10; HyperfiniteLengthCategoriesPartVI 2.7, 3.10, 4.13 | board design only | yes (headings) | R01 |
| 3.11 | HyperfiniteLengthCategoriesPartII 1.1, 2.6, 4.12, 4.13; HyperfiniteLengthCategoriesPartIV 3.9–3.11; HyperfiniteLengthCategoriesPartVI 2.7, 3.10, 4.13 | board design only | yes (4.13(a) read) | R01 |
| 3.12 | ExtractionOfGaussianFlagsPartIV §0.21 | open pull request head | yes, clauses (ii), (iii) | |
| 3.12 | ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2, 3.1, 3.2 | open pull request head | yes, 2.2(e) sorting inequality | |
| 3.12 | HyperfiniteLengthCategoriesPartII 1.1; HyperfiniteLengthCategoriesPartIII 0.21, 2.7, 2.8 | board design only | yes (headings) | R01 |
| 3.14 | HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartVI 4.12 | board design only | yes (headings) | R01 |
| 3.15 | HyperfiniteLengthCategoriesPartII 4.13; HyperfiniteLengthCategoriesPartIV 1.4, 2.7, 3.9 | board design only | yes (headings) | R01 |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.12, 4.13; HyperfiniteLengthCategoriesPartIII 4.17; HyperfiniteLengthCategoriesPartIV 1.4; HyperfiniteLengthCategoriesPartVI 4.12 | board design only | yes (headings) | R01 |
| 3.17 | HyperfiniteLengthCategoriesPartII 4.12, 5.14 | board design only | yes (headings) | R01 |
| 3.18 | HyperfiniteLengthCategoriesPartII 1.1 | board design only | yes (heading) | R01 |
| 3.19 | HyperfiniteLengthCategoriesPartVI 4.12 | board design only | yes (heading) | R01 |
| 3.20 | ExtractionOfGaussianFlags §2.7 | open pull request head | yes, (d) apart, bad, flag transfer; (g) | |
| 3.20 | HyperfiniteLengthCategoriesPartII 4.13 | board design only | yes (heading) | R01 |
| 3.21 | HyperfiniteLengthCategoriesPartVI 4.14 | board design only | yes (4.14(a) read) | R01 |
| 3.23 | HyperfiniteLengthCategories 3.6, 3.8; HyperfiniteLengthCategoriesPartVI 4.13 | board design only | yes (headings) | R01 |
| 4.24 | ExtractionOfGaussianFlags §1.2 | open pull request head | yes, owe, tail, (d) values at 0 | |
| 4.24 | StandardDistributions §1.10 | main | yes, absolute moments | |
| contracts | RandomMatrices §2.7 (compared only) | this head, end of Layer 2 | statement matches the contract text | supplier addition, reviewed on its own |

- Source locators checked: 28 files of OAI26lib at 25d68c0, fetched from the authors' repository; all 158 declaration names in the Locator lines of 1.1, 1.3, 1.4, 2.5–2.7, 3.10, 3.12–3.19, 3.21, 3.23 and 4.24 found; statements read for about 60 of them; no file has sorry or axiom. OAI26TSF Theorem 13.5 p. 350, §13.2.2 and Definition 13.10 p. 354, §13.2.6 p. 365, Definition 13.14 p. 367, §13.2.7 p. 371, §13.2.9 p. 379 (running heads); OAI26BSD Definition 4.46 and Lemma 4.47 p. 173; Cha06 Theorem 1.1 (Ann. Probab. 34, 2061–2076).
- Library declarations opened at the pins: Mathlib `gaussianReal_conv_gaussianReal`, `gaussianReal_map_const_mul`, `gaussianPDFReal_def`, `integral_id_gaussianReal`, `variance_id_gaussianReal` (Probability/Distributions/Gaussian/Real.lean), `Submodule.finrank_sup_add_finrank_inf_eq` and `LinearMap.finrank_range_add_finrank_ker` (LinearAlgebra/FiniteDimensional/Lemmas.lean, division ring), `Module.finrank_pi_fintype`, `Finset.prod_range_div` (additive form `Finset.sum_range_sub`), `discrim_le_zero`, `sup_inf_assoc_of_le`; Tau Ceti `TauCeti.Probability.integral_abs_pow_three_gaussianReal` (2v√(2v/π)), `TauCeti.Probability.abs_integral_pi_sub_integral_pi_le`, `TauCeti.RankDegree.Semistable` and `RankDegree.slope` (rank in ℕ, strictly monotone, modular; degree supermodular).
- Cross-roadmap citations resolved: ControlledPermutationNetworks (13 sections) at the head of its open pull request; ExtractionOfGaussianFlags §§1.2, 2.7; ExtractionOfGaussianFlagsPartIV §§0.21, 4.12; ContinuousRankLatticesAndFiltrationsPartIII §§2.1, 2.2(e), 3.1–3.3; StandardDistributions §1.10 and RandomMatrices §10.1 on main; RandomMatrices §2.7 at this head; the five HyperfiniteLengthCategories designs, 42 ids. ExtractionOfGaussianFlagsPartVI uses 1.4, 2.5, 2.9, 3.12–3.23 and 4.24(a), (c) as stated here.
- Automatic checks at this head: dependency check "173 roadmaps, 1009 edges, 0 problem(s)"; section check "0 finding(s)", reading no citation of the five HyperfiniteLengthCategories roadmaps; `lake env lean` on Suggested.lean exits 0 with six `sorry` warnings and nothing else; the 14 elaborated signatures compared with the README: no lost binder, generality equal (finite Fintype I, U; division ring; s > 0 where stated).
- Padding: no declaration closes in one tactic (decided by reading: the rank and cost bounds average over 2^(2m·m) matrices; the Gaussian statements need convolution and Taylor estimates); the eight definitions are those the four headlines need.
- Filed text: 25 sections compared; departures: none. Ids follow the board's numbering (family §n to k.n; Part IV §12 to ExtractionOfGaussianFlagsPartIV §0.21; HLC Part III §8 to HyperfiniteLengthCategoriesPartIII 0.21; the RandomMatrices addition to §2.7, its filed constant-variance form kept as the stated special case). Beyond the filed text: 2.5(b), 2.6(a) prof(X, 0) = 0, 2.7(d), the first sum of RandomMatrices §2.7, the Checks and the Lean file, all checked above.
- Overlap check: read ExtractionOfGaussianFlagsPartVI, SamplingFromExpandingNetsPartII, ExtractionOfGaussianFlagsPartIV, ExtractionOfGaussianFlagsPartIII, ExtractionOfGaussianFlagsPartII and ExtractionOfGaussianFlags (none on main is listed). Nothing is shared. The rays, waves, rooms and opposite pairs of SamplingFromExpandingNetsPartII, the energy of Parts II–III and the keys of ExtractionOfGaussianFlags are other objects, as the Conventions say. The lattice quotient is owned by ExtractionOfGaussianFlagsPartIV §0.21 and cited.
- Ownership against open pull requests was checked with the heads listed in the brief and `roadmaps grep`; no Suggested.lean name collides (`owe` here, `gaussOwe` in ExtractionOfGaussianFlags).

Downstream use: 4.24(c) as ExtractionOfGaussianFlagsPartVI 4.13(a) applies it, 6 clauses: s > 0 → hypothesis; t² + s² = u² → hypothesis; φ_s → ExtractionOfGaussianFlags §1.2 tail, `hingeSq`; w(s, x) → 4.24, `gaussWeight`; c₃ = 2E|Z|³ → StandardDistributions §1.10, `TauCeti.Probability.integral_abs_pow_three_gaussianReal`; transfer to ℝˢ → HyperfiniteLengthCategories 2.5 (design). In Lean: `hingeSq_heat_step`.

Downstream use: 2.9(c) codecs, used by ExtractionOfGaussianFlagsPartVI 3.8 and 3.10, 7 clauses: tilt → 2.5; object V → HyperfiniteLengthCategoriesPartIII 3.9 (design); Ω internally finite, testable, nonempty → HyperfiniteLengthCategories 3.6, 3.8 (design); sector families S, P → HyperfiniteLengthCategoriesPartVI 4.14 (design); semistable deals → 2.7, 2.9(a); testable matrices, keys, hands of draws → hypothesis (Conventions); codec → 2.9. Not statable at the pins, as the docstring says.

Downstream use: 1.4(a) scripts theorem, used by ExtractionOfGaussianFlagsPartVI 1.3, 5 clauses: internal I, U and menu ℱ → HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategoriesPartVI 4.13(e) (design); the two size conditions → hypotheses, as Part VI checks them; Scripts → 1.4; hlength → 1.2; transfer → HyperfiniteLengthCategories 2.5 (design). Not statable at the pins; its finite form is `short_menu`.

Source independence: 11 passages compared with 4 sources (OAI26lib docstrings of small_menu, Opp, Splits, Cal, Beam and the heat theorem; OAI26TSF §13.2.2 and Definition 13.14; OAI26BSD Definition 4.46 and Lemma 4.47; Cha06 Theorem 1.1). None is shared beyond forced mathematical phrases of at most eight words. Largest share OAI26lib, 24 of 33 locators. Contents compared with OAI26lib's file tree: Layers 1–4 match its folders Lookup, Dither, Lab and Taylor.lean, in an order the needs lines force (2.6 on 2.5, 2.7 on 2.6, 2.8 on 2.7, 2.9 on 2.8; each Layer 3 section draws on several Lab files). This matches the filed layer plan: independent.

Research link: the four layers are the tools of the extraction theorem for Gaussian flags (OAI26TSF Theorem 13.5, OpenAI 2026, unrefereed), which that manuscript's proof of the finiteness of Tate–Shafarevich groups uses; 4.24 is one step of a Lindeberg replacement, compared with Chatterjee 2006, Theorem 1.1. Rests on the README's Summary and Comparisons and on OAI26TSF p. 350 and Cha06, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("headline targets and central notions carried by ... the OpenAI mathematics collection"). It meets published, personal and importance tests: small_menu, Stable.rank, Stable.cost_bound, the Wall instances, taylor and heat in openai/math (XTR, 25d68c0) carry the four headlines; 2.5(b), 2.7(d) restate two over ordered fields and division rings by that route. Field: mathematics. No cited author or owner matches CBirkbeck.

## Not verifiable

- The statements of collection declarations outside the sample (1.2, 2.8, 2.9, 3.11, 3.20, 3.22) were not opened: Sequence, Line, Compile, Send, Fix, Codec, Chord, Tail, Cost, Green, Lift and Project were not fetched.
- The five HyperfiniteLengthCategories roadmaps exist only as board designs. I compared all 42 cited ids by heading and read the statements of only Part VI §§2.5, 4.13 and 4.14. A design's ids can move when it is packaged.
- The collection's Lean proofs were not re-run; "no sorry and no axiom" was checked on the 28 files fetched.

## Source issues

- none

## For the human reviewers

- Licence: `short_menu`, `hingeSq_expansion`, `hingeSq_heat` and `hingeSq_heat_step` in Suggested.lean state the results of `small_menu` (Lookup/Local.lean) and `taylor`, `combo` and `heat` (Taylor.lean) in openai/math at 25d68c0, with other names and binders. That repository's licence is Apache 2.0, with the copyright placeholder unfilled.
