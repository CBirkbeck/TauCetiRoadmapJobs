<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46446#issuecomment-8092910840 -->
Review (codex) of f16f362

Verdict: needs_changes

> [!WARNING]
> **Possibly out of scope.** The two extraction headlines and central flag constructions are carried by openai/math, covered by maintainers' decision 1 despite their unrefereed status. The added general real headline 2.5(f) is broader than Launch/Step.lean's clipping specialization; no refereed source for that exact headline was found in the design or inspected sources. Cha06, Annals of Probability 34 (2006), 2061–2076, verified from its reprint, concerns replacement rather than rounding. The field is mathematics; only the scope of this addition needs a human decision.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 20 passages compared with 3 sources; no copied prose passage or reused table/figure identified. Counting one formal-source locator block per numbered section and separate numbered manuscript locators in those sections, OAI26lib has the largest share, 17 of 34 locator units. Its file/import organization and OAI26TSF's contents were compared with the five layers: independent organization. The formal source has files rather than a book-style contents page. The manuscript order is not reproduced: for example 1.3 and 2.4 use §13.2.7 before 2.5–2.7 compare §13.2.6. The chain 1.3→2.4→2.5→2.7→3.9→3.11→4.12→4.13→4.14→5.15→5.16→5.17 is forced by the stated constructions. The five additional prose comparisons were the fitting argument of 1.1, variance computation of 1.2, variance-effect description of 2.6, transport route of 3.10, and local-error route of 4.13.

**Research link:** The README and OpenAI's 2026 collection place this extraction theorem in the arithmetic refinement chain toward rank, L-function-zero and Tate–Shafarevich finiteness results. OAI26TSF Theorem 13.5 and §13.2 exhibit the Gaussian-flag route. Chatterjee (2006), Theorem 1.1, supplies the published Lindeberg comparison background, not these extraction headlines.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P1) Three essential suppliers have no available roadmap sections at the cited identifiers.

   The extraction theorem cannot yet be scheduled against the supplier interfaces that this design claims to import. In `packages/ExtractionOfGaussianFlagsPartVI/design/README.md`, lines 30, 599–624 and 506–510, the required interfaces include ExtractionOfGaussianFlags §§2.5–2.8, ExtractionOfGaussianFlagsPartIV §6.20, and ExtractionOfGaussianFlagsPartV §§3.10–3.23 and 4.24. None of these three roadmaps has a README on the supplied main or open heads, or a design/package README in its board folder; no alternative board head with those sections was supplied. Their names do exist as filed targets: board issue 42163 §§5–8, board issue 42166 §20, and board issue 42167 §§10–24. Those filings contain the intended mathematics, but not the claimed layer-qualified section headings. Thus this is not a claim that the subjects or sources are absent. OAI26lib also supplies their mathematics, but an external source is not a scheduled supplier roadmap.

   Resolve these dependencies to reviewable, earlier supplier designs under their actual identifiers before accepting this design. Preserve the filed ownership and theorem; do not reproduce the three suppliers here or make the extraction theorem conditional on new mathematical assumptions. The repair is a dependency/interface repair, not a request to write a supplier addition during design. Unlike the expressly planned PolyaUrnsAndExchangeableSequences §1.6, these imports are not covered by an addition in the plan. In particular, resolving the chain must supply both the input predicates and the first-half implication used by 5.17.

2. **F02** (P2) The validity of quantized stamps was weakened from the filed unconditional statement.

   The extra accuracy hypothesis prevents an implementer from using a bounded stamp at temperatures outside the approximation range. In 1.2(c), `packages/ExtractionOfGaussianFlagsPartVI/design/README.md`, line 113, stamp validity is limited to temperatures with accuracy-moderate coordinates. The filed text, board issue 42168 §2(c), makes both validity assertions for arbitrary temperatures. OAI26lib, `Play/Round.lean`, `stamp_valid` and `stamp_change_valid` (extraction lines 53–60), likewise has no moderation hypothesis; only `bucket_close` has one (lines 40–41).

   Remove the added restriction from the two stamp-validity assertions, while retaining it for approximation by dequantization. For a singleton index, take v = 2δ and w = −2δ: their buckets are δ² and −δ². Their difference has absolute value 2δ² ≤ cap, even though v and w are not accuracy-moderate. Off the seat image the value is 0. This verifies the unrestricted validity claimed in the filed text.

3. **F03** (P2) The Gaussian functions are not curves for arbitrary parameters.

   The curve construction in 4.13 admits parameters for which monotonicity or preservation of moderate values fails. `packages/ExtractionOfGaussianFlagsPartVI/design/README.md`, line 411, introduces hot, slope and lamp as curves for all a,s ∈ ℝˢ, while line 33 defines curves to be monotone and to preserve moderate elements. At a = 0 and s = −1, lamp(0) = 1/2 but lamp(1) = P(ξ ≥ 1) ≈ 0.158655, so lamp decreases. Also, with s = 0 and positive a not G-moderate, hot(a,0)(0) = slope(a,0)(0) = a, although 0 is moderate.

   Use the domains in OAI26lib, `Play/Curves.lean`: `hot` and `slope` take accuracy-moderate a and s (lines 18–21 and 39), and `lamp` takes s > 0 (line 60). The scalar formulas may still be written separately; they are not automatically curve-valued. These hypotheses cover the use in 4.13(c), since a is accuracy-moderate and 4.13(b) gives an accuracy-moderate blur at least 1/δ > 0. The same issue is present in the filed §13; this finding corrects its mathematics rather than reporting a new fidelity departure.

4. **F04** (P2) Two uses of peel contradict its signed half-threshold definition.

   The Check in 3.9 and the replacement proof in 4.13 give incorrect scalar identities, even though the inequalities they are intended to justify can be retained. The definition in `packages/ExtractionOfGaussianFlagsPartVI/design/README.md`, line 244, is peel_b(y) = max(0,y−|b|/2) + min(0,y+|b|/2). In the Check of 3.9, line 326, set c = clip > 0 and y = −2c: peel_c(y) = −3c/2, whereas the asserted |y|−c/2 is +3c/2. In the proof of 4.13, line 417, set y = 3c/4: |y| ≤ c but peel_c(y) = c/4, not 0. These computations also agree with OAI26lib, `Play/First.lean`, `peel`, and the small-score branch of `Play/Local.lean`, `local_heat`, which uses nonnegativity of the squared peel rather than its vanishing.

   In line 326 put absolute-value bars around peel_c(y). In line 417 remove the assertion that peel vanishes throughout |y| ≤ c; the Taylor estimate there already gives the required bound, and adding 8t²·peel_c(y)² only increases it. Keep the correct vanishing interval |y| ≤ c/2 from the Check of 2.7. The two examples above then give respectively |−3c/2| = 3c/2 and a nonnegative extra term t²c²/2.

5. **F05** (P2) Accuracy-tiny variance does not force the launch factor to be non-moderate.

   The explanation of why a fuel must not be tiny identifies the wrong quantity. In the Check of 3.11, `packages/ExtractionOfGaussianFlagsPartVI/design/README.md`, line 371, the scalar formula for launch at f = 1/J gives sqrt(log 2), approximately 0.832555, which is accuracy-moderate. Nevertheless 1/J is accuracy-tiny because J = Q_505000000 exceeds every standard power of Q_503000000. It is J·launch² = J log 2 that is not accuracy-moderate. This distinguishes the two conclusions of OAI26lib, `Play/Target.lean`, `launch_gain`, lines 21–24.

   Replace the last sentence by the assertion that the non-tiny fuel condition controls J·launch² = log 2/f, and use f = 1/J as the negative control. This is a test of the scalar formula outside the Fuel domain, not an attempt to construct a Fuel with contradictory fields.

6. **F06** (P2) The unweighted energy is zero for the empty read set in the constructed family.

   The Check for the bank weight incorrectly rules out small unweighted energy. In `packages/ExtractionOfGaussianFlagsPartVI/design/README.md`, line 274, it says that energy Y(r,plus) itself is not small, without restricting r. For the stock family of 2.7(a), take r = ∅. By 2.4(b), cast(∅) = 0. At each jog k < skips, the plus hard curve reads floor(K·jog(k)) = floor(k/skips) = 0; hence horn(∅,plus) = 0 and Y(∅,plus) = 0. Both its energy and the energy after multiplication by ν are exactly 0. Even for an arbitrary family with the first statistics, the (zero) clause already requires negligible energy at this read set.

   Change “itself is not small” to “is not required to be small for every read set.” Retain the displayed N⁻² estimate. The empty set then gives 0 on both sides of the comparison, without contradicting the positive singleton energy required by (low).

7. **F07** (P2) The glass-transfer assertion omits the source's restrictions on the box radius.

   The source theorem cited for keeping the same box cannot be applied with the unrestricted radius in 3.10(a). In `packages/ExtractionOfGaussianFlagsPartVI/design/README.md`, line 336, a glass is said to give a wed deck with the same box and budget 1. OAI26lib, `Play/Dance.lean`, `Deck.flash`, lines 19–21, requires Box(r), 0 ≤ r and polish.Mod r. Neither radius condition is stated in that clause or in its standing conventions. The distinction is real: r = Q_509100000 is positive but not moderate at polish = QS_509000000, by (C1), so its radius conditions evaluate to true and false respectively. The unrestricted clause does not follow from the cited signature.

   State this transfer for a nonnegative polish-moderate radius r, and carry those hypotheses in the plan. The actual uses at rawRad and pathRad satisfy both conditions: their indices 507100000 and 507300000 are below 509000000. This preserves the route and records the theorem supplied by the source. The broad wording was already in the filed §10(a); its proved status is supported by the source only with these hypotheses.

8. **F08** (P2) Two plan statements omit essential size hypotheses retained in the README.

   A package worker reading the target statements would be asked for stronger, false estimates. In `packages/ExtractionOfGaussianFlagsPartVI/design/plan.json`, target 1.2, line 65, bucket approximation is asserted without accuracy-moderation of x; its hypothesis list supplies no such restriction. At x = 2δ, bucket(x)/δ = δ, and the error is δ, not accuracy-tiny. Target 1.3, line 114, asserts that hlength(tracks,|I|) is locTier-moderate without bounding |I|; its hypothesis list again omits that condition. For I = [QN_510000000] and the empty menu, log(|m|+1) = 0 is accuracy-moderate, but hlength = 4·Q_510000000·(tracks+1)·(2tracks+1) is not locTier-moderate.

   Restore “x accuracy-moderate” in target 1.2(c), and “I hyperfinite with |I| accuracy-moderate” in target 1.3(a). These are already the hypotheses of README 1.2(c) and 1.3(a), and of OAI26lib `Play/Round.lean`, `bucket_close`, lines 40–41, and `Launch/Keys.lean`, `compile` and `cost`, lines 92–94 and 107–108. The filed text, board issue 42168 §§2(c) and 3(a), also retains them. At x = 1, the repaired approximation is 1 = δ/δ; at |I| = 1, hlength is a fixed-degree expression in tracks and is locTier-moderate, as required.

**Summary.** Possibly out of scope: the added general rounding headline has no verified refereed source and exceeds the formal development's stated special case. Changes are needed for unresolved extraction suppliers, omitted hypotheses, a weakened filed statement, and incorrect mathematical Checks and proof commentary. There are eight findings, no small corrections and no format notes; the dependency and section checks pass, and all fifteen sampled source groups were readable.

## Verified sound

The review covered the 17 numbered sections, their definitions, hypotheses, routes and Checks; the additional real theorem 2.5(f); and the planned finite-exchangeability addition. There was no previous review or maintainer note to reconcile. The eight findings above prevent acceptance; the computations below are evidence about the inspected clauses, not a claim to have built the external formal development. The constructions are mathematical existence statements and estimates, including general menus and arbitrary admissible scales; no executable algorithm or restricted substitute for a filed headline was introduced.

**Sources.** All 56 distinct OAI26lib files named in the README resolved to cached texts at commit 25d68c0. Their cited declarations and surrounding binders were read; none of those 56 texts contains a `sorry` or `axiom` token. The two closing terms were read directly: `Second.lean`, `Fields.output`, and `Main.lean`, `solver`; `Fields.lean`, `Equipped.fields`, supplies the first-half input in the external development. This is textual verification of the declared proof terms, not independent kernel checking of their transitive imports. No source was flagged as unverified in the manifest, and no new source fetch was necessary.

The seeded sample was checked as follows. File paths in this table are relative to OAI26lib's `lean/OAI/NumberTheory/EllipticRank/XTR/`, not to the pinned Tau Ceti library. Manuscript comparisons are comparisons, not substitutes for the formal statements.

| Sampled section | Source declarations opened | Result of locator and hypothesis comparison |
| --- | --- | --- |
| 1.3 | Launch/Keys: compile, cost; Stock: Stock, farm; Skew: gap_split, Thin.near; Silent: silent | Formal stock and pairing statements found. OAI26TSF §13.2.2, p.354, supplies the gate-list comparison; §13.2.7, p.371, the independent-test argument. Plan's missing size restriction: R08. |
| 2.4 | Launch/Rack: bins, tray, share; Bounce: loss_price, cast_thin, trim_near; Anchor: packed | Source supports share, loss and packing at the stated constants. OAI26TSF §13.2.7, p.371, really counts endpoint incidences. |
| 2.5 | Launch/Rocking: jog_step, launch_beam; Step: Notch.range, step, pay; Wind: tune_near, horn_beam; Track: follows | Formal hard/soft comparison and integral rays found. 2.5(f) is an explicitly added general real theorem, not the literal source signature. §13.2.6 begins on p.365 and contains shifted boundaries. |
| 2.6 | Play/Atom, Deck, Gain, Numbers, Act, Line, Linear and Melt | Opposed integral rays, the K⁻² variance scaling, gain-weighted lines and symmetries match. OAI26TSF Definition 13.14, p.367, uses idempotent labels instead. |
| 2.7 | Play/First, Melt, Cast; Launch/Pack, Rehearse, Keys | The first-statistics clauses and their hypotheses match the formal construction. The added unweighted-energy Check fails: R06. Manuscript disjoint/complementary-block comparison is in §13.2.6, pp.365–366. |
| 3.8 | Play/Output: Sampling; Launch/Spool: Display.roll; Project: sample | Equivariant factorization, testability and the two-column sampling found. §13.2.9, pp.379–380, supplies the repeated-input comparison. |
| 3.9 | Play/Tap: tap_one, tap_le; Find: First.inspect, First.drop; Band: First.band, Band.thick | Positive-width band and fuel bounds found; inverse width is taken on a slice. The signed-peel Check fails: R04. Probe and sector comparisons are in §§13.2.6–13.2.7, pp.365–371. |
| 3.10 | Play/Move, Pay, Dance, Build, Screen and Tower | Slicing, writing, carry and budget composition found. Same-box glass transfer needs the omitted radius hypotheses: R07. Manuscript §§13.2.7 and 13.2.8 start on pp.371 and 375 and use the different transports stated in the README. |
| 3.11 | Play/Late: Band.inside, First.late; Watch: First.vane; Connect: Even.send, Even.release; Accent: Rest | Transfer of first statistics and resting symmetries matches. The added explanation of tiny fuel fails: R05. |
| 4.12 | Play/Span: gain_step, tiny_span, prefix_avg; Predict: Predict.first, Predict.second | Prefix/suffix scale separation and prediction statements found. The ordinary finite identity is a separate, proved-in-the-README addition. §13.2.9, pp.379–382, contains moment estimates without independent labels. |
| 4.13 | Play/Local: local_heat; Curves: hot, slope, lamp; Walk: blur_sq, first, last, step, mild; Step: Late.step | Replacement bound and blur identities found; curve domains and peel commentary require R03–R04. Cha06 Theorem 1.1 uses first two conditional-moment discrepancies together with third absolute moments and C³ test bounds; it is a methodological comparison, not an application to residue-valued rays. |
| 4.14 | Play/CLT: Late.clt; Field: Late.field, Box.field, Safe.field; Accent: Late.indicator_field, Late.keeps, Late.rotates; Connect: Accent.send | Squared-hinge law, exact zero branch, indicator signs and covariance found. The manuscript's prefix-sum comparison is at §13.2.9, p.379. |
| 5.15 | Play/Output: Deck.Show, Deck.output | Positive dimension, recipient, safety, freeness, late statistics, seating, accent and sampling are all present in the source. |
| 5.16 | Play/Run: Deck.play; Cast: First.cast, Marked.transfer, finale; Second: Fields.output | Both projector stages and the Fields-to-Output theorem found; source retains the coarse/fine scale data. Scheduled supplier resolution remains R01. |
| 5.17 | Main: solver; Fields: Equipped.fields; Second: Fields.output | The term composes the two halves with the same recipient. OAI26TSF Theorem 13.5 is on printed pp.350–351, with proof §13.2, pp.352–382; it has the manuscript's flux-interval conclusion, which the README expressly distinguishes. |

**Adversarial computations.** The finite scalar models below test formulas and conventions; they do not replace the fixed nonstandard Q-hierarchy by small numbers. The latter is checked using the stated exponent comparisons and source hypotheses. Inequalities and asymptotic relations are distinguished from literal equalities.

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1 cell clamp | Formal clamp parameter cap=2; x=0,2,3,−7 | entr=(2,4,4,0); val∘entr=(0,2,2,−2). At x=3 the requested unclamped value would be 3. No value reaches variance instruction 5. | Range and boundary hypothesis discriminate correctly. | None. |
| 1.2 quantization and sign | x=±1/(2δ), ±1, 2δ | bucket=(0,−1,δ,−δ,δ²); at x=2δ dequant=δ and error=δ. Stamped difference at v=2δ,w=−2δ is 2δ²≤cap. | Approximation requires moderation; validity does not. | R02, R08. |
| 1.2 permutation and variance | Three-cycle p, v=1_{1}; separately singleton v=1,w=0 | Correct bankSpin reads δ at e(j,1); inverse convention reads 0. Variance: fJ(launch/δ)²δ²=log 2=σ(1,0)². | Direction and normalization correct. | None. |
| 1.3 four-ray gap | Scalar rays (X,Y,Z,W)=(1,2,3,1) | gap=1+1+4+0−4−1=1; comparison side=(4−3)²+2(8−2−6)=1. For all four zero, both sides 0. | Equality in the additive scalar model; no sign reversal. | None. |
| 1.3 plan size bound | I=[QN_510000000], empty menu; compare I singleton | log(\|m\|+1)=0 in both cases. Large hlength≥4Q_510000000 is not locTier-moderate; singleton hlength=4(tracks+1)(2tracks+1) is. | Plan omits essential \|I\| bound. | R08. |
| 2.4 shifted bins and share | Three levels with tread=2; zero pair U=W | depth=2, centers=(−2,0,2); sector dimensions sum to dim V, so their mean is dim V/3 and share=1/3. loss(0,0)=0; with auxiliary X=Y=0 the edge-bound right side is also 0. | Averaging uses height, not height−1. | None. |
| 2.5 real ramp and telescope | S=4,a=1/2,9/10; S=2,a=3/5,c=id | ramp=(0,3/5); squared errors for the two shifts are (1/25,0); mean=1/50≤1/2. S=1,a=9/10,c=10x gives 81>10. S=0,a=1/2 gives ramp=1>1/2. | Both essential hypotheses have negative controls. | None. |
| 2.5 offsets and integral values | center=3,K=2,S=4,k=1 | jog=1/8; plus offset=1/8, minus=−25/8; sum=−3 cancels pole 3. At empty read, hard score=floor(k/S)=0. | Opposite convention and integrality correct. | None. |
| 2.6 variance effect and gains | Scalar clip=2, scores y=1,3; zero coefficient | Wind_plus=(1+4,4+12)=(5,16); subtract 2clip·y gives clipped squares (1,4). Gain K⁻² turns (K clip)² into clip²; K⁻¹ would leave K·clip². Zero coefficient gives 0. | Sign and squared scaling matter. | None. |
| 2.7 peel and empty read | b=2, x=0,1,3/2,−3; r=∅ | peel=(0,0,1/2,−2), squares=(0,0,1/4,4), equal to positive excess beyond \|b\|/2. For the constructed empty read, Y=0 and both weighted/unweighted energies=0. | Definition is sound; the unweighted-energy Check is not. | R06. |
| 3.8 finite displays | \|P\|=2,w=b=1,n=3; also n=w=b=0 | \|Ω\|=4, \|S\|=2^(3−1)2^(3−1)=16; source size=4³=64=4·16. At zero sizes both sides have cardinality 1. | Cardinal and empty-coordinate cases agree. | None. |
| 3.9 tap and peel | y=−2c, c=clip>0 | peel=−3c/2, asserted value=+3c/2; energy inequality is 4c²≤c²+4·9c²/4=10c². | Inequality survives the sign correction. | R04. |
| 3.9 positive band search | All δ bins assumed of width≤δ⁻² | Summed width≤δ·δ⁻²=δ⁻¹<catchMax⁻¹, contradicting the previously obtained width>catchMax⁻¹. | Strict separation yields a positive width; total inverse at 0 is not used. | None. |
| 3.10 budgets and radius domain | Identity transport; budgets 2 then 3; radius Q_509100000 | Identity energy comparison E≤1·E; composed factor=6. Radius predicates (r≥0, polish.Mod r)=(true,false), whereas rawRad/pathRad give (true,true). | Budget normalization correct; unrestricted glass statement unsupported. | R07. |
| 3.11 tiny fuel | Evaluate scalar formula at f=1/J | fJ=1; launch²=log 2 and launch≈0.832555; Jlaunch²=J log 2, non-moderate. | Directly refutes the stated explanation. | R05. |
| 4.12 finite increment and prediction | n=2, f(0,1,2)=(0,0,3); fair signs; constant nonexchangeable pair | Total increment 3≤2·3=6 at i=1; at i=0, 3≤0 fails, so existential choice matters. On unequal-sign event, each weighted integral=(1−1)/4=0; constant pair (1,0) gives conditional mean 1 versus average 1/2. | Increment and exchangeability tests discriminate. | None. |
| 4.13 zero walk and local bound | v=0, sd=0; t=0,r=s; y=3c/4 and 2c | blur=δ⁻¹; step identity δ⁻²+0=δ⁻². At t=0 both error sides 0. At 3c/4 peel=c/4≠0; at 2c bound is t²(2/δ+18c²), exceeding the route's t²(1/δ+7c²). | Blur and bound checks pass; vanishing assertion fails. | R04. |
| 4.13 curve domains | a=0,s=−1,x=0,1; s=0,a positive non-G-moderate,x=0 | lamp values 0.5 and 0.158655 violate nondecreasingness. hot/slope at 0 equal a, rather than a moderate value. | Invalid curve parameters. | R03. |
| 4.14 hinge law | v=w; a=−1,2; singleton v=1,w=0,a=0 | σ(v,v)=0, htail(0,a)²=(0,4). For singleton difference, σ²=log 2 and Gaussian squared hinge=log 2/2≈0.346574; a zero-ray model would give 0. | The nonzero variance excludes a trivial family. | None. |
| 5.15 certificate | Empty I/zero temperature; normalized scalar squared tail 6 on dimension 3 | cert(0)=0 and flag(0,x)=0 exactly; lane mean normalized by dimension gives 6/3=2, the same as the room mean. Omitting normalization would give 6. | Exact-zero branch and dimension normalization are necessary. | None. |
| 5.16 second half | Actual b*, share=1/height; replace b* by height | (1/b*)/share=height/b*, peak-negligible by index separation 509400000<509800000; replacement gives exactly 1, not negligible. | Projector scale separation holds. Source term has conclusion Output(P). | Supplier interface remains R01. |
| 5.17 composition | Substitute the first-half result into Fields.output | solver(n,h) reduces to (h.fields n).output; the intermediate type is Fields(O,P), the resulting and requested types are both Output(P); no additional premise is introduced. | Exact composition checked as text, not by elaboration. | Supplier interface remains R01. |
| Planned Polya §1.6 | n=2,k=0 fair signs; k=n−1 | On symmetric fibers ++,+−/−+,−−, both conditional expectation and block mean are respectively 1,0,−1. At the final index both sides are h(X_(n−1)). | General invariant-event statement and endpoint hold. | None. |

For 2.5(f), the proof is stronger evidence than sampling: with φ=a−floor(a) in [0,1), the ramp lies between floor(a) and a, and below floor(a+1/S). Monotonicity and the Lipschitz bound make the nonnegative c-increment at most 1, so its square is bounded by that increment, then by the adjacent hard-grid increment. Summing adjacent increments telescopes to c(floor(a)+1)−c(floor(a)). An independent exact-rational calculation additionally passed 9,648 cases: S=1,…,12, a=p/20 for −100≤p≤100, and c equal to the identity, zero, clipping to [−1,1], or x/2.

**Pinned library and duplication audit.** The inspected pins are Mathlib 9a422c5b432b4aff2bbb4f8c6a3dd49f0c778e52 and Tau Ceti f98bd9c3c208db35fc8f57a4d28b8c152fb83008. These are the declaration locations opened, with the relevant limits of their contracts:

| Declaration | Pinned file and line | What it supplies |
| --- | --- | --- |
| Equiv.Perm.viaEmbedding; viaEmbedding_apply; viaEmbedding_apply_of_notMem | Mathlib/GroupTheory/Perm/ViaEmbedding.lean:32, 35, 39 | Extension by the identity off the image of an embedding, with the exact action used for bankSpin. |
| MeasureTheory.condExp | Mathlib/MeasureTheory/Function/ConditionalExpectation/Basic.lean:100 | Conditional expectation relative to a specified measurable structure and measure. |
| MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq | Mathlib/MeasureTheory/Function/ConditionalExpectation/Basic.lean:252 | Uniqueness requires integrability, the appropriate measurability, a sub-σ-algebra and σ-finite trim; the proposed probability-space addition meets them. |
| TauCeti.Probability.ExchangeableAt; Exchangeable | TauCeti/Probability/Exchangeability/Basic.lean:43, 49 | Finite permutation-invariance of laws. The predicate does not by itself assert measurability of every X_i; the addition explicitly supplies it. |
| TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq | TauCeti/MeasureTheory/Function/ConditionalExpectation.lean:97 | Equal pair laws yield the stated conditional-expectation equality for a real Banach-valued, a.e. strongly measurable integrand. The real measurable h used here fits. |
| TauCeti.Probability.ExchangeableFamily.isRelativeCondExp_sampleMean | TauCeti/Probability/Exchangeability/SampleMean.lean:101 | Conditions on the sample mean; it does not state the proposed identity for the full block-invariant σ-algebra. Thus it is not a duplicate of the addition. |
| Int.floor | Mathlib/Algebra/Order/Floor/Defs.lean:256 | The native floor on a FloorRing, suitable for the real rounding headline. |

Searches by the objects—finite exchangeable prediction, invariant events, shifted rounding, located cubes, ray certificates, variance bands and squared hinges—were made in both pinned libraries, main roadmaps, available board designs, and the indexed open roadmaps. No existing declaration of the specialized extraction objects or the general ramp estimate was found. RandomMatrices §2.5, `TauCetiRoadmap/RandomMatrices/README.md`, line 373, owns finite replacement for independent coordinates and is correctly a comparison, not a second owner of the residue-ray theorem. FloatingPointArithmetic's “Beyond this roadmap”, line 608, explicitly excludes stochastic rounding. The names “deck”, “stock” and “ray” in neighboring roadmaps are not enough to identify their different objects.

The five HyperfiniteLengthCategories designs were opened at their cited sections. Resolved interfaces include: base §§2.4–2.5, 3.6–3.8 and 4.9–4.12 (internal objects, transfer, testability and legality); Part II §§1.1–1.2, 2.6–2.7, 3.8, 4.12–4.13, 5.14 (growth, residue, legal extrema/sums and scale sequences); Part III §§1.1, 2.4, 3.9, 3.14, 4.15–4.17 (precision and length-category carriers); Part IV §§1.2–1.4, 2.5–2.7, 3.10 (flags, layer integrals and pairings); Part VI §§2.5–2.7, 3.10, 4.12–4.16 (metric, integral flags, rectangles, sectors, slicing and bins). In particular, Part VI §4.16(d), `packages/HyperfiniteLengthCategoriesPartVI/design/README.md`, line 590, contains both the incidence and leakage estimates used here; these are not owned again in this roadmap. The missing three extraction suppliers are separated out in R01.

PolyaUrnsAndExchangeableSequences is on main. Its §1.2, `TauCetiRoadmap/PolyaUrnsAndExchangeableSequences/README.md`, line 107, supplies exchangeability; Layer 1 ends with §1.5 at line 186 before Examples at line 215. Expected §1.6 is free. The plan's single declared addition has that owner and layer and is fully stated in README lines 628–634. It concerns arbitrary measurable finitely exchangeable families, not just these rays. Its proof uses equal integrals on invariant events, establishes integrability by equal laws, and verifies the measurability of the block mean. It is a valid design-stage planned addition, not an unresolved supplier gap or drift.

Overlap check: read SamplingFromExpandingNetsPartII (open pull request 9109), SamplingFromExpandingNets (9158), RestrictionSpacesOfStations (9131), SimultaneousFeasibilityOfPricesPartIII (8736), and SimultaneousFeasibilityOfPricesPartIV (8871); their shared scale, legality, length-category and flag foundations belong to HyperfiniteLengthCategories and Parts II–VI. SamplingFromExpandingNets owns clocks, nets and ports, used upstream in the extraction input; this roadmap owns the equivariant lane sampling specialized to its two projector stages. None of the five claims the stock-to-certificate construction or the general ramp estimate. The other two closest-roadmap lists were empty. No second copy on main, conflicting head, or dropped cited identifier was found.

**Supplier direction and section checks.** All Needs lines and their explicitly delegated Dependencies paragraphs were read. No upward or cyclic edge was found. The design's placement after its last supplied Hyperfinite roadmap is legitimate; absence from ORDER is not a finding. Mechanical output was:

```text
candidate: ExtractionOfGaussianFlagsPartVI is not in the merge order yet; checked as if placed after HyperfiniteLengthCategoriesPartVI (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 799 edges, 0 problem(s)
```

```text
sections: 0 finding(s) against bd054d837317 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These successful checks do not establish the existence of the three supplier texts in R01. The base roadmap's recording of the extraction theorem and Part VI's proof of it are not a mathematical circular proof: the base supplies the statement and input/output objects, not its proof as an input to this proof.

**Headline acceptance plan and downstream use.** The three headlines are 5.16(c), 5.17 and 2.5(f). There is no Suggested.lean at this design stage. README line 83 plans the real rounding headline against the pins and names both extraction headlines, with their absent scale/flag/recipient carriers, for the future module docstring. Those absences are consistent with the pinned-object searches. The rounding theorem needs only a real ramp definition, floor, a finite sum, and ordinary monotonicity/Lipschitz hypotheses. Its proof needs a nontrivial pointwise estimate and telescoping; no one-tactic restatement or boundary-case surrogate was identified. There are no sorried declarations here on which to run a padding probe, no sorry'd data, and no set_option in a proposed Lean file. Source-file options are not options introduced by this design. Backticked library names were resolved above; the source's construction names are expressly source locators, not claims of new declarations in a nonexistent Lean file.

Downstream use: second half, 8 clauses: scales and Fields input → ExtractionOfGaussianFlags §2.7(f), unresolved as a roadmap in R01; arbitrary admissible I and menu → 1.2(a), 1.3(a), 5.16(c); located stock and initial statistics → 1.3(c), 2.7; positive output object satisfying P → 3.10(e); late free family with accent → 3.11, 4.14(e), 5.16(a)–(b); radius and safe cuts → 4.14(d); squared-hinge law → 4.14(b), 3.8; covariance and both preservation clauses → 4.14(c), 5.15.

Downstream use: extraction theorem, 5 clauses: scale/category/recipient carriers → ExtractionOfGaussianFlags §§2.5–2.7, unresolved in R01; no-port hypothesis → its §2.5(c), unresolved in R01; equipment hypothesis → its §2.5(b), unresolved in R01; production of Fields with the same O,P → ExtractionOfGaussianFlagsPartIV §6.20, unresolved in R01 but witnessed externally by OAI26lib Fields.lean; Output for every permitted I,menu → 5.16(c), assembled by 5.17. The external solver term has exactly this composition and no extra assumption.

Downstream use: averaged real rounding, 6 clauses: integer S≥1 → 2.5(f); arbitrary real a → 2.5(f); monotone c → 2.5(f); unit Lipschitz bound → 2.5(f); real ramp → its explicit max/floor definition in 2.5; mean-square bound → adjacent-grid estimate and telescoping in 2.5(f). All carriers are native at the pins. The optional bounded-c clause uses |c|≤R to replace the endpoint increment by 2R.

**Fidelity.** All 17 numbered sections of the filed text of board issue 42168 were compared, including their clause letters, quantifiers, statuses and cited owners. Naming changes such as ν for the gain formerly called pool, vr for the probe ray formerly called raw, and cert for field are explicit and preserve their definitions. The two filed closing headlines and their proved status are retained. No statement was substituted by the manuscript's different conclusion.

| Filed section, board issue 42168 | Design location | Comparison |
| --- | --- | --- |
| §1 | 1.1 | Reworded; clamp and fitting conventions retained. |
| §2 | 1.2 | R02: stamp validity narrowed in README. R08: approximation hypothesis omitted in plan. |
| §3 | 1.3 | README reworded with all clauses; R08: size hypothesis omitted from plan's word-length assertion. |
| §4 | 2.4 | Reworded; share, loss and packing retained. |
| §5 | 2.5(a)–(e) | Reworded; extra general real clause (f) is separate. |
| §6 | 2.6 | Reworded; gains, signs and opposed-ray families retained. |
| §7 | 2.7 | Reworded; all first-statistics and marked clauses retained. R06 concerns an added Check. |
| §8 | 3.8 | Reworded; finite display and lane sampling retained. |
| §9 | 3.9 | Reworded; band definition and proof status retained. R04 concerns an added Check. |
| §10 | 3.10 | Reworded; broad glass clause retained, but source support needs R07. |
| §11 | 3.11 | Reworded; late-family statements retained. R05 concerns an added Check. |
| §12 | 4.12; planned Polya §1.6 | Reworded; general finite identity kept under its original owner, appended after its Layer 1. No repointing to a different owner. |
| §13 | 4.13 | Reworded; curve-domain issue inherited and corrected by R03. R04 concerns the added zero-peel assertion. |
| §14 | 4.14 | Reworded; exact-zero branch, law, safety, covariance and accent transfer retained. |
| §15 | 5.15 | Reworded; full recipient and certificate conclusion retained. |
| §16 | 5.16(a)–(d) | Reworded; both projector stages, second half and transfer clauses retained. |
| §17 | 5.17 | Reworded; same quantified extraction theorem and proof by composition. |

Filed text: 17 sections compared; departures: R02, R08.

## Beyond the filed text

The additions are the general real theorem 2.5(f), explicit scale-comparison facts (C1)–(C4), worked Checks and terminology disambiguation, the pinned-library implementation route for the already-filed Polya addition, the headline Lean acceptance plan, and the Cha06 methodological comparison. The general real theorem is supported by the proof checked above; it is not claimed to be the exact signature of the collection's clipping theorem. R04–R06 concern mathematical errors in added explanations, not substitutions for filed theorems. R03 and R07 identify source-hypothesis problems in material already filed.

Source independence: 20 passages compared with 3 sources; no copied prose passage or reused table/figure identified. Counting one formal-source locator block per numbered section and separate numbered manuscript locators in those sections, OAI26lib has the largest share, 17 of 34 locator units. Its file/import organization and OAI26TSF's contents were compared with the five layers: independent organization. The formal source has files rather than a book-style contents page. The manuscript order is not reproduced: for example 1.3 and 2.4 use §13.2.7 before 2.5–2.7 compare §13.2.6. The chain 1.3→2.4→2.5→2.7→3.9→3.11→4.12→4.13→4.14→5.15→5.16→5.17 is forced by the stated constructions. The five additional prose comparisons were the fitting argument of 1.1, variance computation of 1.2, variance-effect description of 2.6, transport route of 3.10, and local-error route of 4.13.

Research link: The README and OpenAI's 2026 collection place this extraction theorem in the arithmetic refinement chain toward rank, L-function-zero and Tate–Shafarevich finiteness results. OAI26TSF Theorem 13.5 and §13.2 exhibit the Gaussian-flag route. Chatterjee (2006), Theorem 1.1, supplies the published Lindeberg comparison background, not these extraction headlines.

Scope: POSSIBLY OUT OF SCOPE — The two extraction headlines and central flag constructions are carried by openai/math, covered by maintainers' decision 1 despite their unrefereed status. The added general real headline 2.5(f) is broader than Launch/Step.lean's clipping specialization; no refereed source for that exact headline was found in the design or inspected sources. Cha06, Annals of Probability 34 (2006), 2061–2076, verified from its reprint, concerns replacement rather than rounding. The field is mathematics; only the scope of this addition needs a human decision.

## Not verifiable

- Elaboration: not available (this lane does not elaborate). No Suggested.lean, one-tactic Lean probe, elaborated #check types or external source build was produced. This is a design review, not a package build certification.
- Supplier interfaces for ExtractionOfGaussianFlags and Parts IV–V cannot be verified at the claimed roadmap headings; only their filed texts and external source declarations are available. This is R01, not an unavailable mathematical source.
- Proof terms in OAI26lib were inspected as source text. Their transitive dependencies and kernel acceptance were not rebuilt, and no claim about all axioms of the external collection is made.
- No pull-request author identity was supplied for a personal-authorship comparison. The source authors are recorded as OpenAI and Sourav Chatterjee; no inference about the roadmap operator's identity is made.

The planned Polya §1.6 is not treated as an absent delivered section. No dependency/section-check result was set aside: both commands reported zero problems. No missing-reference request is needed; every cited work was readable.

## Source issues

- none

## For the human reviewers

- Decide whether the general monotone 1-Lipschitz rounding headline in README 2.5(f), beyond OAI26lib Launch/Step.lean's stated specialization, is covered by the scope decision or needs a refereed source. Its elementary proof was checked; the scope question is separate.

<!-- tauceti-roadmap-review {"agent": "codex", "head": "f16f3624ab2d98ddacb7cb4307811caf4600d0b4", "job": "REV-DESIGN-ExtractionOfGaussianFlagsPartVI", "model": "gpt-6-astra", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-3"} -->
