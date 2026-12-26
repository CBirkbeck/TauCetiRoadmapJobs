# Design report: DESIGN-ExtractionOfGaussianFlags

## What the design covers

`packages/ExtractionOfGaussianFlags/design/README.md` (596 lines) and `design/plan.json` (3 layers, 14 targets, 43 tests, 2 supplier gaps; `validate_plan` returns `[]`). The design carries all fourteen filed sections of Part I of the family, at the ids k.N with N the filed number (the convention of the HyperfiniteLengthCategories designs, triage C1), every clause letter kept:

- **Layer 1, powers and matrices over hyperfinite index types; Gaussian hinge moments:** 1.1 (filed §1), 1.2 (filed §2, with the new clause 1.2(d)).
- **Layer 2, the statements:** 2.3 bands, vertical arrows, windows (with the new clause 2.3(d)); 2.4 stacks; 2.5 recipients, equipment, no port; 2.6 ray certificates and outputs; 2.7 the statements of the two halves and residue integrals at two scales; 2.8 the extraction theorem (statement); 2.9 templates, concerts, forwarding, reading and the statement of the stackable test.
- **Layer 3, the proof of the stackable test:** 3.10 cells, step flags, rounding, meshes; 3.11 grid, keys, transcription; 3.12 trials, penalty, subadditivity; 3.13 perturbation and the lift; 3.14 reading back and the stackable test.

The order of the layers is forced: Layer 2 uses 1.1(d) (2.4) and 1.2 (2.6), and Layer 3 uses 2.6 and 2.9 throughout. 3.10 needs nothing of Layer 2 but is used only by Layer 3. Titles are by mathematics (triage C7); library words (sheet, note, key, pad, trial, queue, hear, report, charge, printed, plays) name objects only.

Two general statements filed as additions are planned as supplier additions to roadmaps on main:
- **StandardDistributions §1.13**, *Hinge moments of a real random variable*, at the end of its Layer 1 (which ends at §1.12 on main);
- **StochasticOrders §4.7**, *Determination by stop-loss transforms of a higher degree*, at the end of its Layer 4 (which ends at §4.5 on main; HyperfiniteLengthCategoriesPartVI, earlier in the merge order, plans §4.6 there).

`sources.toml`: the three entries of the triage are kept, with `cited_for` moved to the new section ids and the OAI26lib locator rewritten in them; `sources check` reports 0 problems.

## Supplier status and citation form

- **On main:** StandardDistributions (§1.10 cited; §1.13 added), StochasticOrders (§4.1 cited; §4.7 added), MeansMajorizationAndDiscreteInequalities (§6.1, cited in the route of §4.7).
- **Content pull requests, signed on the Needs lines:**
  - SamplingFromExpandingNets: #9158 at 095dbb5, §§1.1 and 1.6;
  - GlobalAndLocalRegisters: #9167 at 7c69287, §4.11;
  - MetricPoincareInequalities: #8467, §1.1(a), compared only, not on a Needs line.

  At those heads the cited sections are identical to the board packages: diff of SEN §1.6 and of GLR §4.11 empty.
- **Accepted board designs in ORDER.txt with no content PR:** HyperfiniteLengthCategories (528) and Parts II (526), III (529), IV (530) and VI (532).
  - Their designs number the filed §N as k.N, as their Conventions tables say. HLC-I: 2.5, 3.8, 4.9–4.12. HLC-II: 1.1, 1.2, 2.6, 2.7, 3.8, 4.10–4.12, 5.14. HLC-III: 2.7, 3.9, 3.12–3.14, 4.15–4.17. HLC-IV: 1.1–1.4, 2.5–2.7, 3.8–3.10. HLC-VI: 1.1, 1.2, 2.5, 2.7, 3.9, 3.10, 4.11–4.14.
  - Every cited clause was read in those designs.
  - They are cited signed, per section, in each layer's `### Dependencies`. Each *Needs:* line ends with a pointer clause that names the roadmaps that section uses. This is the form of the accepted GlobalAndLocalRegistersPartIV design and of the GlobalAndLocalRegistersPartV repair.
- **The additions on the Needs lines:** "StandardDistributions Layer 1 (its section on …)" and "StochasticOrders Layer 4 (its section on …)". The exact ids §1.13 and §4.7 appear in the routes, the Remark of 2.6, Scope and the contracts.

## Gate output

Dependency direction:

```
candidate: ExtractionOfGaussianFlags is not in the merge order yet; checked as if placed after GlobalAndLocalRegisters (the intake inserts it when its design is accepted)
depcheck: 153 roadmaps, 796 edges, 0 problem(s)
```

Needs of the sections:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: GlobalAndLocalRegisters (#9167 at 7c69287); SamplingFromExpandingNets (#9158 at 095dbb5)
sections: 0 finding(s) against 8addeac9c57a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` lists, as expected:
- the five HyperfiniteLengthCategories parts ("no roadmap … on main or in an open pull request": accepted board designs, see above);
- StochasticOrders §4.7 and §4.6 (the planned additions, of this roadmap and of HyperfiniteLengthCategoriesPartVI).

It lists no Lean name as found nowhere.

The worker's `depgraph.supplier_edges` finds exactly the eleven suppliers: GlobalAndLocalRegisters, HyperfiniteLengthCategories and its Parts II, III, IV and VI, MeansMajorizationAndDiscreteInequalities, MetricPoincareInequalities, SamplingFromExpandingNets, StandardDistributions and StochasticOrders. With every consumer in `known` (ExtractionOfGaussianFlags II–VI, VerticalFluxReduction I–III, RestrictionToSynchronizedIntervals I, II, III, VIII, the end-goal roadmaps), it finds no edge to them. `sign_problems` is `[]`. The worker's scans report nothing: process residue, TeX residue, LaTeX, PR numbers, private paths, target ids, layer ids and long fences are all 0.

## Ownership and overlap checks

- `roadmaps overlaps ExtractionOfGaussianFlags`: no such roadmap on main or in an open pull request.
- `roadmaps grep`, on main and at the open heads, found no owner of these objects. Searched: "ray certificate", "stackable test", "vertical arrow from", "located cube", "recipient on", "Gaussian flag", "certRadius|ledgerD|iterCap", "matrix of maps|matrices of maps", "squared hinge" and "hinge moment|stop-loss transforms? of (a )?(higher )?degree". The hits are commutative-diagram arrows, Smith-theory matrices and the hinge loss of StatisticalLearningTheory.
- `StandardDistributions §1.1[3-9]|StochasticOrders §4.[6-9]`: no match on main or in any open pull request. On the board only HyperfiniteLengthCategoriesPartVI plans an addition to StochasticOrders Layer 4 (§4.6, stop-loss comparison on a half-line or a window, a different statement). No board plan touches StandardDistributions Layer 1.
- Board designs (grep of every `packages/*/README.md` and `design/README.md`): no other plan of ray certificates, the stackable test, located cubes or hinge moments.
- HyperfiniteLengthCategoriesPartIII (4.15–4.17) has products, block, copi, Σ and ⋁, but no powers X^I and no matrices of maps.
- HyperfiniteLengthCategoriesPartIV has grains with ceil, flags and line measures, but no cells, picks, rounding or uniform meshes. Grep of its design for "cell", "round(", "pick" and "uniform(" gives only frame cells in a comparison.
- So 1.1 and 3.10 are this roadmap's, as filed (triage, Boundaries).
- No declaration of a future `Suggested.lean` is named in the README; the proposed names in `plan.json` are in this roadmap's namespace.

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) powers | I = pt; I empty; f = 0, id | f^pt ≅ f; X^∅ has one subobject ⊥ = ⊤; 0^I = 0, id^I = id componentwise | holds | none |
| 1.1(b) matrices | composite of 2 × 2 scalar matrices over a field, f = [[0,1],[0,0]], g = [[0,0],[1,0]]; empty middle index | rule gives g·f = [[0,0],[0,1]]; reversed order gives f·g = [[1,0],[0,0]]; empty middle sum = 0 | holds; order of indices pinned | Check added |
| 1.1(c) unions, repetitions | k ≡ 0; k ≡ 1; I = {i₀}, k = 3 | Reps empty, both sides 0; index bijective; res(3)·f(i₀) = 3f(i₀) | holds | Check added |
| 1.1(c) residue sum route | tiny errors per index | needs one uniform tiny bound: HLC-II §3.8(d) on a testable type, times G-moderate \|I\|ₕ | holds | route names HLC-II §3.8(d) |
| 1.1(d) isomorphisms | pt; I ⊔ ∅ | X^pt ≅ X by eval/diag; X^(I⊔∅) ≅ X^I × 0 | holds | none |
| 1.2(a) bounds | σ = 1, a = 0; σ = 0, a = 10; σ = 0, a = −1 | owe(1,0) = 0.39894 ≤ tail(1,0) = 0.70711 ≤ 1 ≤ e¹; tail(0,10) = 10 ≤ e^10; tail(0,−1) = 0 | holds | Check added |
| 1.2(a) Lipschitz, homogeneity | wrong variant s = tail² | s(2σ, 2a) = 4s(σ, a); s(0, 2) = 4 ≠ 2 | the root is needed | Check added |
| 1.2(c) asymptotic | σ = b, a = b (a/b finite) | htail(b, −b) = b·tail(1, −1), tail(1,−1)² = 2·0.158655 − 0.241971 = 0.075340, tail(1, −1) = 0.27448 | conclusion fails without b ≺ a: hypothesis needed | negative control added |
| 1.2(c) residue form | b g-tiny | val σ ≼ b forces σ = 0, rtail(0, −a) = 0 ≺ b | holds | route written |
| 1.2(d) values | σ = 1, a = 0 | owe = (0 + √(2/π))/2 = 0.39894 = 1/√(2π), matching StochasticOrders' Check value; tail² = (1 + 0)/2 = 1/2 | holds | clause added |
| 1.2(d) scaled bound | σ = 0; a = 0 | max(−a,0) = 0 ≤ b·e^(−a/b); 0 ≤ b | holds | Check added |
| 2.3(a)–(c) bands, arrows | identity arrow: G = H, E = C, slack = dim hi − dim lo, pass(a) = a.lo, unit 1 | slack modular; tight = (u, u); width equality dim w − dim u = D(w, u); windows w/u, all subobjects live | consistent | Check added |
| 2.3(b) width clause | slack ≡ 0, pass(a) = a.hi, a = (⊥,⊥) ≤ b = (⊥,⊤) | coarse width dim V, actual D(⊥, ⊥) = 0 | fails: the clause measures from a.hi to b.lo | negative control added |
| 2.3(d) sublattice | slack 0,0,0 at a, b, a ⊓ b and 1 at a ⊔ b | a ⊔ b not tight | submodularity needed | clause and Check added |
| 2.4 stacks | I = pt; dim O = 1 | O stack of O; dim obj(s) ≤ res(\|I\|ₕ)·dim O, so an object of dimension 2·res(\|I\|ₕ) + 1 is no stack through I | holds | Checks added |
| 2.5(b) equipment | identity arrow (G = H) | excluded by G < H | holds | Check added |
| 2.5(c) no port | vector spaces over 𝔽₂; q = v(ledgerD)², q = Q_509999999 | id + id = 0 not injective on nonzero objects; v(ledgerD)² equivalent to v(ledgerD); Q_510000000 exceeds every power of Q_509999999 (C1) | clauses do what they say | Checks added |
| 2.6(a) ray certificate | zero family; v = w; f > G; dim V = 0 | F ≡ 0 fails (law) at v = 1_({i}), w = 0, a = 0: 0 vs (log 2)/2 = 0.34657. At v = w: both sides max(a, 0)² when dim V > 0 and f ≤ G. f > G: res a = 0 for a f-moderate not G-moderate, so (law) fails. dim V = 0: left side 0, so (law) at a = 1 fails | certificates need dim V > 0 and f ≤ G; all uses satisfy this (accuracy < ledgerD < H; precision < receipt) | Checks added; noted below |
| 2.6 spin convention | g = 3-cycle on {1,2,3}, v = 1_({1}) | spin(g, v) = 1_({2}); the other convention gives 1_({3}) | pinned | witness in Conventions |
| 2.6 σ normalisation | I = {1,2}, v = (1,0), w = (0,1); I = {1} | √(2 log 2) = 1.17741; √(log 2) = 0.83255 = OAI26TSF's c | pinned | Check added |
| 2.6(c) bounds | v = 1_I, w = 0 | σ² = log 2·\|I\|ₕ·(v_i − w_i)² for every i | sharp | Check added |
| 2.6(d) lanes testable | \|I\|ₕ = 1, n slots | 4ⁿ = 2^(n·(1+1)) lanes; exponent ≤ 2·Slack_690000000·Q_503000000^k ≤ Slack_690000000² (C2) ≤ Slack_689000000 (C3), card ≤ Cloud_689000000, testable (C4, 689000000 > 0) | holds | route written out |
| 2.6 Remark | (law) at a = 0 both ways | htail(σ,0)² = σ²/2, tail² + tail² = d² (HLC-VI §2.5(d)), sum σ² | holds | none |
| 2.7(a) LocStep | i = 100, 509999900, 99; b = Q_(i+1) | holds at 100 and 509999900; fails at 99 and for i + 1 | as filed | Check added |
| 2.7(d) apart, bad | three lines of a plane | apart(ℓ₁,ℓ₂) = 0; apart(ℓ₁,ℓ₁) = 2; bad(ℓ₁,ℓ₂,ℓ₁,ℓ₃,⊤) = 0; bad(ℓ₁,ℓ₂,ℓ₁,ℓ₃,⊥) = 1 | as defined | Check added |
| 2.7(d) flag transfer | Y = X, G′ = G | factor 1 transfer at every scale | holds | Check added |
| 2.7(c) Writes | size of nr | iterCap = Slack_680000000 ≤ Slack_0 = Q_510000000, ledgerD-moderate; with ledgerD ≤ G (Fields), nr is G-moderate | consistent inside Fields | none |
| 2.7(g)(i) | L ≼_s 1, G-tiny errors | L·(G-tiny) ≺_s 1 when s moderate at G | holds | route written |
| 2.7(g)(ii) | s = 2, weights ε, 1; f = (1, 0); g = (res(1/ε), 0) | ∫f = ε ≺ 1, ∫g = 1 | hypothesis val g ≼_s 1 needed | negative control added |
| 2.7(g)(ii) route | c = (ε + \|h\|)^(−1/2) | 1 ≺_s c; c·h ≤ \|h\|^(1/2) ≺_s 1; c·a′_i exceeds every element ≼_s 1 when a′_i is not ≺_s 1 | holds | none |
| 2.8 | O with dim O = 1, G = H | equipment needs G < H; the statement quantifies all G, H | as filed | none |
| 2.9(c) forwarding | dim W = 1; x = (u, u′), y = (ℓ, ℓ) in planes; W at scale receipt | meet length 0 vs 1/2, not forwarded. At G′ = receipt the order, ⊥ and ⊤ clauses follow from the length clause (R_receipt elements with receipt-close values are equal, HLC-II §2.6(a)) | as filed; redundancy noted | Checks added |
| 2.9(d)–(e) | concert sizes vs Output sizes | precision < accuracy, so a concert's sizes are accuracy-moderate (used in 3.13(d)) | holds | none |
| 3.10(a)–(b) cells | s = {0, 1/2, 1} | cells 1/2, 1, masses 1/2, Σ = 1; cellAt(1/4) = cellAt(1/2) = 1/2 | holds | Check added |
| 3.10(c) rounding | 1_u on {0, 1/2, 1} | round = 1_u for every pick | holds | Check added |
| 3.10(d) meshes | (0, 1, 3/10); (0, 1/5, 3/10); a = b | n = 4, width 1/4 ∈ [3/20, 3/10], 5 ≤ 5.33 points; n = 1, width 1/5; n = 1, no cell; n = ⌈x⌉ would be 0 | holds; max(·, 1) needed | Checks added |
| 3.11(a) grid | top point, k = halfGrid | −Q_508000000 + 2·Q_508000000 = certRadius; 0 | holds | Check added |
| 3.11(b) keys | x = 0, 1, −1, 1/3, x < −limit | find(0) = count/2, note 0; find(1) = count/2 + Q_508500000, note 1; note(find(1/3)) = ⌊Q_508500000/3⌋·step ≤ 1/3 < +step; clamp to 0 | holds | Check added |
| 3.11(b) testability | \|Key\|ₕ, \|Pad\|ₕ | ≤ 2Q_508500000² + 1 ≤ Cloud_590000000; exponent ≤ 3Q_502900000^n·Q_508500000², receipt-moderate (C2), ≤ Slack_590000000 (C3) | holds | route written out |
| 3.11(c) decode∘encode | X(round 0, l) = const_1 | decode∘encode gives 0 there | the vanishing hypothesis is needed | negative control added |
| 3.12(a) permitted | (off,1,·,·); (off, sew f) f ≠ id; (on,1,v,v) | permitted; not; permitted (f = id) | as filed; my first draft of the Check was wrong (claimed "exactly when g preserves s"), corrected | Check added |
| 3.12(a) queue | \|I\|ₕ = 2, m = {1} | queue = {1, sew(swap)}, 2 ≤ 5 ≤ 2e⁴ = 109.2 | holds | Check added |
| 3.12(b) subadditivity | empty index | dim 0, every charge 0, fine 0 = Σ_∅ | holds | Check added |
| 3.13(a) perturbation | constants X = c(S), Y = c(−S), shifts ±Δ, b = S + Δ | difference (18SΔ + 9Δ²)μ ≤ 27SΔμ ≤ 40SΔμ; worst bracket in general ≤ 3Δ·9S·μ = 27SΔμ | 40 holds with room | Check added |
| 3.13(b) | 80·Q_508000000/Q_508500000 | accuracy-tiny by (C1) | holds | route written out |
| 3.13(c) charge | Q_502925000 × accuracy-tiny | < 1 by (C1) | holds | none |
| 3.14(a) tiles | dim 1, X = const_x, Y = const_y | portion = [row = x][col = y]; hear(off,c) = max(x − y + c, 0)², hear(on) = (x − y)² | holds | Check added |
| 3.14(c) threshold | fine ≤ dim V/100 | \|defect\|/dim V ≤ 1.01/Q_502925000, precision-tiny (C1) | holds | Check added |
| Constants chain | indices | 100 < 502900000 < 503000000 < 509999900 (C1); locTier < receipt (C2); receipt < ledgerD (C3 at i = 0, Slack_0 = Q_510000000) | holds | witness in Conventions |
| StandardDistributions §1.13 (addition) | X standard Gaussian; X Rademacher; X ≡ 0; p = 1 | h_1(1,0) = 0.39894, h_2(1,0) = 0.70711; Rademacher h_1 = 1/2 ≤ h_2 = 0.70711; X ≡ 0 gives max(a, 0); p = 1 Minkowski is the triangle inequality | holds; p ≥ 1 needed for Minkowski | Checks in the contract |
| StochasticOrders §4.7 (addition) | N(0,1) vs Rademacher at n = 2; Cauchy laws | equal at t = 0 (1/2, 1/2), differ at t = 1 (0.07534 vs 0); Cauchy: integrands not integrable, moment hypothesis excludes | holds; all thresholds and the moment hypothesis are needed | Checks in the contract |

Context and generality: every statement of Layers 2–3 carries its standing hypotheses in its own sentence (the scale and category of 2.3–2.7, receipt ≤ G for 3.11–3.14), as the library's variable blocks do (read for Cert, Output, Solver, Template, Concert, Score, Music). The duplication check, by object, is the ownership section above; the pinned declarations cited were read at the pins: `Fintype.sum_sum_type` and `Finset.sum_sigma` (additive forms of `Fintype.prod_sum_type`, `Finset.prod_sigma`), `Finite.exists_max`, `ProbabilityTheory.gaussianReal`, `ProbabilityTheory.integral_id_gaussianReal`, `ProbabilityTheory.variance_id_gaussianReal`, `ProbabilityTheory.mgf_gaussianReal` (for X with `HasLaw X (gaussianReal μ v)`), `ProbabilityTheory.gaussianReal_map_neg`, `Real.add_one_le_exp`, `MeasureTheory.eLpNorm_add_le` (1 ≤ p), `MeasureTheory.eLpNorm_le_eLpNorm_of_exponent_le` (probability measure), the four `CategoryTheory.Limits.biproduct` declarations, and Tau Ceti `TauCeti.Probability.integral_abs_gaussianReal`, `TauCeti.Probability.integral_abs_sub_pow_gaussianReal` and `MeasureTheory.Integrable.integral_max_sub_zero_eq_integral_measureReal_Ioi` (namespace `MeasureTheory.Integrable` in `TauCeti/MeasureTheory/Integral/LayerCake.lean`). Neither pinned library has a convex order declaration.

## Notions moved down from later roadmaps

None. No section of this roadmap needs a roadmap later in the merge order. The consumers (the later parts of the family, VerticalFluxReduction, RestrictionToSynchronizedIntervals) are named only under Downstream consumers, in the Summary and in comparisons; `supplier_edges` reads no edge to them.

## Proposed Part IIs

None beyond the filed family: Parts II–VI of ExtractionOfGaussianFlags are filed targets of their own and carry the proofs of the two halves and of the extraction theorem.

## Gaps

Two, both written as supplier additions to roadmaps on main, with full statements and routes in `## Exact supplier contracts` and in `plan.json` `gaps`:
- `hinge-moments-real-random-variable` → StandardDistributions, Layer 1, §1.13 (needed by 1.2);
- `stop-loss-determination-higher-degree` → StochasticOrders, Layer 4, §4.7 (needed by the Remark of 2.6 only, on no route).

## Sources

No new source was cited and none is missing: `needs-references.toml` was not written.
- The three manifest entries are those of the triage.
- I read through the sources service, without the manifest and under the OAI26lib key, the library files that were not in the cache: EllipticRank/HX/Matrix.lean and Biprod.lean, RankCircuits/Harp/Arity.lean, XTR/Music/Grid.lean and Write.lean, RankCircuits/Flags/Cell.lean, XTR/Sigma.lean and Lanes.lean. The fetch of RankCircuits/Flags/Mesh.lean returned no text.
- The cached files were: XTR/{Vertical, BaseSpec, Input, Stack, Cert, Output, FirstSpec, Located, Main, Music}, Flux/{Solver, Template}, Desk/{Concert, Score}, Leaf/{Normal, NormalResidue}.
- The filed declaration names of 1.1, 1.2, 2.3–2.6, 2.8, 2.9, 3.11 and 3.14 were matched against these files.
- For RankCircuits/Flags/{Steps, Round, Mesh} and XTR/Music/{Audition, Stack, Tune, Lift, Echo, Read}, XTR/{FlagTransfer, Bad, Cross}, the locators give the file and the declaration names the filed text gives; I did not open those files.
- Manuscript pages were checked in the extractions: OAI26TSF line 17455 is Theorem 13.5 on page 350; line 17413 is Definition 13.3 on p. 349; line 17500 is Definition 13.6 on p. 351; line 17534 is §13.2 on p. 352; line 19078 is the end of the proof on p. 382; line 19114 is Theorem 13.17 on p. 383; line 6413 is §7.3 on p. 130. OAI26BSD line 4263 is Definition 3.63 on p. 87.

**Statements new with the text.** The only references are the OpenAI manuscripts and library. Everything in Layers 1–3 is the collection's own development in its hyperfinite setting, and I take all of it to be new with that text. The classical inputs are cited to pinned declarations, not to the manuscripts: finite sums, Gaussian moments, the moment generating function, Minkowski and Hölder in the L^p form, x + 1 ≤ e^x, and the layer-cake formula. The two additions are standard facts of probability with complete routes from those declarations and StochasticOrders §4.1, which in turn cites Shaked–Shanthikumar, Thm 4.A.2, for the degree-one stop-loss form. I added no classical text for hinge moments or for higher-degree stop-loss determination: the filed text gives none, and the rule asks for no text when the route is complete.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope, statuses, notation, constants (C1)–(C4) | Summary; Conventions (numbering, suppliers, notation, constants table with the four facts and the order witness, statuses) | reworded |
| §1 Powers, unions, repetitions, matrices | 1.1 | reworded; Route and comparison with Mathlib kept |
| §2 Gaussian hinges at a scale | 1.2 (a)–(c) | reworded; the filed addition "Hinge moments of a real random variable" moved to StandardDistributions §1.13 as a supplier addition, as filed (to StandardDistributions, in the layer of §1.10) |
| §3 Bands, vertical arrows, windows | 2.3 (a)–(c) | reworded; manuscript difference (4) kept as comparison |
| §4 Stacks | 2.4 | reworded |
| §5 Recipients, equipment, failed expansion | 2.5 | reworded; differences (1), (2), (3), (5) and the MPI comparison kept |
| §6 Ray certificates and outputs | 2.6, with its Remark | reworded; the filed addition "Determination by stop-loss transforms of a higher degree" moved to StochasticOrders §4.7, as filed (to StochasticOrders, in the layer of §4.1); differences (7)–(9) kept |
| §7 The two halves | 2.7 (a)–(g) | reworded; statuses (definitions; (g) T1) as filed |
| §8 The extraction theorem | 2.8 | reworded; status "stated here", proof in the later parts, as filed; difference (6) kept |
| §9 Templates, concerts, the stackable test | 2.9 (a)–(e) | reworded; difference (10) and M2 Theorem 13.17 kept as comparison |
| §10 Flags on a grain | 3.10 | reworded |
| §11 Grids, keys, transcription | 3.11 | reworded |
| §12 Auditions, penalty, stacking | 3.12 | reworded (the index type of (b) written I′ to avoid a clash with the concert's I) |
| §13 Perturbation and the lift | 3.13 | reworded |
| §14 Reading back; the stackable test proved | 3.14 | reworded; status T1 as filed |
| Why it matters (end goal) | Summary, first two sentences; Downstream consumers | the end goal (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) and the roadmaps between (VerticalFluxReduction, RestrictionToSynchronizedIntervals, Parts II–VI) |
| Citations of other roadmaps (HLC-I, II, III, IV, VI; SEN-I; GLR-I; MPI) | Needs pointer clauses, Dependencies, contracts | followed to the ids those roadmaps now have: HLC filed §N = design section k.N; SEN-I = SamplingFromExpandingNets §§1.1, 1.6; GLR-I §11 = GlobalAndLocalRegisters §4.11; MPI §1(a) = MetricPoincareInequalities §1.1(a) |

No filed statement is dropped, weakened or strengthened; no earlier repair exists, so no row reads `corrected:`.

## Beyond the filed text

- 1.2(d): the real values owe(σ, 0) = |σ|/√(2π) and tail(σ, 0)² = σ²/2, and the scaled bound tail(σ, −a) ≤ b·exp(−a/b + (σ/b)²) for b > 0, a ≥ 0. The second is the triage's G3. The values are what the Remark of 2.6 uses (htail(σ, 0)² = σ²/2, filed there without a section).
- 2.3(d): tight sectors form a sublattice containing south and north, with its route.
- The Checks of every section; the computed witnesses of the spin convention, of σ and of the order of the constants.
- The observation, recorded as a Check, that a ray certificate at f on V needs dim V > 0 and f ≤ G.
- The observation, recorded as a Check, that at the scale receipt the order clauses of forwarding follow from its length clause.
- The pinned declarations named in the routes of 1.2(d) and in the additions; the second route of StochasticOrders §4.7 by the layer-cake formula (the triage's alternative).
- The plan of the Lean file in Conventions (real-level clauses only; the headlines named as not statable at the pins, per triage R2).

## Doubts about the filed text

- **Manuscript locators.** The filing cites M2 and M1 by lines of build/main.tex. The design cites printed numbers and pages (triage C2), checked in the extractions (Sources above). This is a change of form only.
- **Library line ranges.** The filed Source lines give file line ranges. The design cites files and declaration names. HX/Matrix.lean at 25d68c0 holds pow, matrix, entry and their laws as filed. (A sibling file HX/MatrixZ.lean holds integer matrices; it is not cited.)
- **Implicit conditions on certificates.** A ray certificate at accuracy f on an object of a category at G cannot exist when f > G, nor when dim V = 0 (2.6, Checks). This is not an error: Output requires dim W > 0, and every use has f below the scale of the category (accuracy < ledgerD ≤ G < H for outputs; precision < receipt for books). I report it and changed nothing.
- **Redundant clauses of forwarding at receipt.** Reading quantifies over categories at the scale receipt exactly. There the ⊥, ⊤ and order clauses of forwarding follow from the length clause. The filed definition (stated for any G′) is kept as filed.
- No filed statement was found false.

## Untrusted text

The board files, the filed text, the triage, the supplier designs and READMEs, the open pull-request heads and the fetched library files were read as data. None of them contained an instruction addressed to the agent.
