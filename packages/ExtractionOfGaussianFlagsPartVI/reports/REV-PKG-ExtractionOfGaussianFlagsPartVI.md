<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46749#issuecomment-8099047489 -->
Review (claude) of ca55bcb

Verdict: accepted

> [!WARNING]
> **Possibly out of scope.** Field: mathematics. Headlines 5.16(c) and 5.17 and the central notions are carried by openai/math at 25d68c0 (Second.lean, Main.lean, Play/, Launch/; unrefereed, read) and are met by the maintainers' decision 1. Headline 2.5(f), for every S ≥ 1 and every monotone 1-Lipschitz c, is wider than Launch/Step.lean (c = chop, S = skips); neither development carries it and no refereed source is cited. Cha06, Ann. Probab. 34 (2006) 2061–2076, verified from its header, concerns replacement. No author name matches.
>
> A maintainer decides whether this roadmap belongs in the project. This is not a finding and does not change the verdict.

**Source independence:** 39 passages compared with 3 sources (the 16 comparison locators of OAI26TSF at their pages, Cha06 Theorem 1.1, the 17 locator blocks against the declarations of 46 of the 56 files of OAI26lib, and 5 further prose passages: the docstrings of `Suggested.lean`, the comparisons of 2.6 and 5.17, the classification of 4.13 and the route of the added unit), with a search for common runs of seven words between the package and OAI26TSF pp. 348–382, Cha06 and those 46 files: three runs of seven words, in the comparison sentences of 1.3, 2.5 and 5.17 (two of them at OAI26TSF line 18296 and OAI26TSF line 19831), formulas only with the library, none with Cha06; largest share OAI26lib, 17 of 34 locators; contents compared with the folders Play/ and Launch/ of OAI26lib and with OAI26TSF §§13.2.1–13.2.9: independent (every layer names files of both folders; the manuscript's subsections are met in the order 13.2.2, 13.2.7, 13.2.6, 13.2.9, 13.2.7, 13.2.8, 13.2.9; the layer order is forced by the needs lines 2.4 → 1.3, 2.5 → 2.4, 3.9 → 2.7, 4.12 → 3.11, 5.15 → 4.14). Not read: ten files of OAI26lib (below).

**Research link:** 5.17 is the formal counterpart of OAI26TSF Theorem 13.5 (OpenAI, 2026), an input of that collection's route to zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups (README Summary; OAI26TSF §13, read). Layer 4 is a Lindeberg replacement in the form of Chatterjee (2006), Theorem 1.1 (read).

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Possibly out of scope: headline 2.5(f) widens the collection's rounding estimate to every monotone 1-Lipschitz c and every S ≥ 1, and no refereed source states it. The package is accepted: no statement was found false, overclaimed or unowned, `Suggested.lean` elaborates with `sorry` as its only warning, the unit added to PolyaUrnsAndExchangeableSequences elaborates at the end of that roadmap's Lean file, and the 17 sections carry the filed text with the two corrections the design rounds recorded. There are one small correction and one format note, none blocking. One matter is for the humans who approve and not for a fix round: 52 of the 106 supplier citations on the needs lines point into ExtractionOfGaussianFlagsPartV, which has a filed text and a triage on the board and no design.

## C01 — Two sentences speak of the text of ExtractionOfGaussianFlagsPartV as written, and that roadmap has no text yet.

A reader who follows either sentence finds nothing. The classification of 4.13 (`packages/ExtractionOfGaussianFlagsPartVI/README.md`, line 438) says that the form of the finite Lindeberg inequality for martingale differences "is the section ExtractionOfGaussianFlagsPartV adds there", that is, to RandomMatrices §2.5. I opened RandomMatrices on main: its §2.5 states the replacement inequality for independent coordinates and has no section on martingale differences, and the board holds only the filed text and the triage of ExtractionOfGaussianFlagsPartV, with no unit for that addition. The list of downstream consumers (line 542) says that ExtractionOfGaussianFlagsPartV "names" 5.16(c) and 5.17; the same holds there.

The filed text of this roadmap (§13, board issue 42168) words the first as Part V §24's addition to RandomMatrices §2.5, so the smallest change keeps the citation and says what it is: "its form for martingale differences is the section that ExtractionOfGaussianFlagsPartV §4.24 plans to add there"; at line 542 that roadmap would get a clause of its own saying that it is planned to name the two sections.

## N01 — The needs lines and the Dependencies lists cite the sections of the eight family suppliers as a name followed by a bare id (`HyperfiniteLengthCategoriesPartII 5.14`), where the house style asks for a section sign.

The content repository's reader takes the first id after a roadmap's name in this form as a citation of that roadmap, and no id here continues a list, so no edge is lost or misread; the Conventions bullet "Citation form" says what the form is. Once those roadmaps have folders in the tree, `HyperfiniteLengthCategoriesPartII §5.14` would be the usual form.

## Questions for the author

- Will the design of ExtractionOfGaussianFlagsPartV keep the ids 1.4, 2.5, 2.9, 3.10–3.14, 3.16–3.23 and 4.24 and the clause letters cited here ((a)–(g) of 3.11, (a)–(b) of 3.13, (a) and (c) of 3.14, (b) of 3.16, (a)–(b) of 3.19, (b) and (d) of 3.20, (b) of 3.21, (b)–(c) of 3.22, (b) of 3.23, (a) and (c) of 4.24)? I could read them only in that roadmap's filed text, where they are its §§4, 5, 9, 10–14, 16–23 and 24 and its layers are filed as §§1–4, 5–9, 10–23 and 24, as the Conventions here say.

## Scope, sources and research

Source independence: 39 passages compared with 3 sources (the 16 comparison locators of OAI26TSF at their pages, Cha06 Theorem 1.1, the 17 locator blocks against the declarations of 46 of the 56 files of OAI26lib, and 5 further prose passages: the docstrings of `Suggested.lean`, the comparisons of 2.6 and 5.17, the classification of 4.13 and the route of the added unit), with a search for common runs of seven words between the package and OAI26TSF pp. 348–382, Cha06 and those 46 files: three runs of seven words, in the comparison sentences of 1.3, 2.5 and 5.17 (two of them at OAI26TSF line 18296 and OAI26TSF line 19831), formulas only with the library, none with Cha06; largest share OAI26lib, 17 of 34 locators; contents compared with the folders Play/ and Launch/ of OAI26lib and with OAI26TSF §§13.2.1–13.2.9: independent (every layer names files of both folders; the manuscript's subsections are met in the order 13.2.2, 13.2.7, 13.2.6, 13.2.9, 13.2.7, 13.2.8, 13.2.9; the layer order is forced by the needs lines 2.4 → 1.3, 2.5 → 2.4, 3.9 → 2.7, 4.12 → 3.11, 5.15 → 4.14). Not read: ten files of OAI26lib (below).

Research link: 5.17 is the formal counterpart of OAI26TSF Theorem 13.5 (OpenAI, 2026), an input of that collection's route to zeros of elliptic L-functions, rank and order of vanishing, and finiteness of Tate–Shafarevich groups (README Summary; OAI26TSF §13, read). Layer 4 is a Lindeberg replacement in the form of Chatterjee (2006), Theorem 1.1 (read).

Scope: POSSIBLY OUT OF SCOPE — Field: mathematics. Headlines 5.16(c) and 5.17 and the central notions are carried by openai/math at 25d68c0 (Second.lean, Main.lean, Play/, Launch/; unrefereed, read) and are met by the maintainers' decision 1. Headline 2.5(f), for every S ≥ 1 and every monotone 1-Lipschitz c, is wider than Launch/Step.lean (c = chop, S = skips); neither development carries it and no refereed source is cited. Cha06, Ann. Probab. 34 (2006) 2061–2076, verified from its header, concerns replacement. No author name matches.

## Verified sound

**Elaboration.** `lake env lean` on `packages/ExtractionOfGaussianFlagsPartVI/Suggested.lean`, run from the content repository: one warning, `declaration uses sorry` at `mean_sq_floor_sub_ramp_le`, and nothing else. The file has one `def` with a real body (`ramp`) and one sorried theorem, no `set_option`, no sorry'd data, and two Mathlib imports that exist at the pin. `#check @mean_sq_floor_sub_ramp_le` gives `∀ (S : ℕ), 1 ≤ S → ∀ (c : ℝ → ℝ), Monotone c → (∀ x y, x ≤ y → c y - c x ≤ y - x) → ∀ (a : ℝ), … ∧ …`: every hypothesis of 2.5(f) is a binder of the declaration, and its generality equals the README's.

**The supplier addition.** The supplier's `Suggested.lean` on main, with the import line of `packages/ExtractionOfGaussianFlagsPartVI/additions/polya-finite-exchangeable-prediction-identity.lean` added to its header and the declaration appended after its last line, elaborates: 17 `sorry` warnings as before and no error, and `#check` prints the new theorem with `ExchangeableAt μ X n`, `k < n`, `Measurable h`, the integrability of `h ∘ X k` and the σ-algebra `comap (fun ω i => X ↑i ω) (⨅ p, MeasurableSpace.invariants fun x => x ∘ ⇑↑p)`.

The unit takes the form of that layer's last unit (§1.5: a `###` heading, "(Proved here.)", a needs line ending "No separate source", Checks), stands at the end of Layer 1 "the law of the draws", and carries the id 1.6, which no heading or sentence of that README uses. It carries no record line and no gap. Its statement is general (any measurable space S, any k < n) and true: the block mean is a measurable function of the family that is invariant under the permutations fixing the coordinates below k, so it is ℐ-measurable, and the transposition of k and i fixes every invariant B.

It is stated nowhere else. Tau Ceti at the pin has `ExchangeableFamily.isRelativeCondExp_sampleMean` (TauCeti/Probability/Exchangeability/SampleMean.lean), which conditions on the sample mean alone and is the case k = 0 after the tower property, and `Contractable.condExp_comp_future_ae_eq` (TauCeti/Probability/Exchangeability/CondExp.lean), for infinite contractable sequences given the future; neither is the identity for a finite family given the block-symmetric events. No roadmap on main or in an open pull request states it (searched for the finite exchangeability predicate, "finitely exchangeable" and "prediction identity"; the roadmap Exchangeability is completed and takes no addition).

**Library names opened at the pins.** Mathlib: `Equiv.Perm.viaEmbedding`, `Equiv.Perm.viaEmbedding_apply`, `Equiv.Perm.viaEmbedding_apply_of_notMem` (Mathlib/GroupTheory/Perm/ViaEmbedding.lean); `Int.floor`; `MeasurableSpace.invariants` (Mathlib/MeasureTheory/MeasurableSpace/Invariants.lean); `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq` and `MeasureTheory.condExp_condExp_of_le` (Mathlib/MeasureTheory/Function/ConditionalExpectation/Basic.lean). Tau Ceti: `TauCeti.Probability.ExchangeableAt` (TauCeti/Probability/Exchangeability/Basic.lean; the law of the first n terms is invariant under every permutation of `Fin n`), `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq` (TauCeti/MeasureTheory/Function/ConditionalExpectation.lean; it assumes no integrability and no measurability of Z), `ExchangeableFamily.isRelativeCondExp_sampleMean`. The two names the README gives as its own, `ramp` and `mean_sq_floor_sub_ramp_le`, are declared in `Suggested.lean`. Neither library has a length category, a scale with a residue field, or a flag (Tau Ceti searched for those carriers: nothing), so the module docstring's reason for not stating 5.16(c) and 5.17 holds.

**Headline theorems and padding.** The Summary names three headlines: the extraction theorem (5.17) and the second half (5.16(c)), both named in the module docstring as not statable, with the missing carriers, and rounding averaged over shifted grids (2.5(f)), which is stated. The one-tactic probe on the one sorried theorem: `simp [ramp]`, `norm_num [ramp]`, `rfl`, `exact?`, `positivity` and `infer_instance` each fail to close it. Nothing is padding.

**Adversarial pass.** Values computed in exact rational arithmetic or in Lean unless marked (fl.) for floating point.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 2.5(f) and `mean_sq_floor_sub_ramp_le` | 4000 random (S ≤ 9, rational a, c among the identity, constants, clamps and random piecewise-linear maps with slopes in [0, 1]) | all three chains of (f) hold; the largest ratio of the mean to (c(⌊a⌋ + 1) − c(⌊a⌋))/S is 0.964 | true, nearly sharp | none |
| 2.5 Checks | S = 4, 2, 1, 0 | proved in Lean: `ramp 4 (1/2) = 0`, `ramp 4 (9/10) = 3/5`, `ramp 2 (3/5) = 1/5`, `ramp 2 (11/10) = 1`, `ramp 1 a = a`; the mean at S = 2, a = 3/5 is 1/50 ≤ 1/2; ramp_0(1/2) = 1 > 1/2 | true | none |
| 2.5(f), hypotheses | c = 10x, S = 1, a = 9/10; c = −x, S = 1, a = 1/2 | 81 against 10; 1/4 against −1 | the Lipschitz bound and monotonicity are both needed | none |
| 1.1(b), entr and val | cap = 5 | entr(0) = 5 with val 0; entr(5) = entr(6) = 10 with val 5 ≠ 6; entr(−10) = 0 with val −5; val(entr x) = x for all x with −5 ≤ x ≤ 5; the value 11 is never reached on [−50, 50] | true | none |
| 1.1 Check, a type that does not fit | [SlackN_691000000] → Bits | log-size Slack_691000000·log 2 ≥ Slack_691000000/2, above every power of Slack_692000000 by (C3); cardinality ≤ Cloud_691000000 < Cloud_685000000 | true | none |
| 1.2(c), bucket | δ = 8 | bucket(1/16) = 0, bucket(−1/16) = −1, bucket(±1) = ±8, bucket(±16) = ±64 = ±δ² | true | none |
| 1.2(b), direction of bankSpin | I = {1, 2, 3}, the 3-cycle, v = 1_({1}) | spin(p, v) = 1_({2}); the composite reads e(j, 2), value δ_ℤ; with p⁻¹ it reads e(j, 3), value 0 | convention pinned | none |
| 1.2(d), variance identity | J = 7, δ = 8, f = 0.37, three indices (fl.) | lineVar = 6.2816463238 = σ(dequant quant v, dequant quant w)²; J·f·launch(f)² = 0.6931471806 = log 2 | true | none |
| 1.3(b), gap | four random vectors of ℝ³ (fl.) | gap = 14.3736827542 = the squared norm of X − Y + Z − W = the left side of (b) | equality in the bilinear case | none |
| 1.3 Check and the rectangles of 1.3(d), 2.4(b), 2.7(c) | (a, full, ā, ∅); (queue_j, queue_(j+1), block j, ∅); (r, r ∪ {u}, {u}, ∅); (a, b, ā, b̄), against the definition in HyperfiniteLengthCategoriesPartVI §4.13(d) | each dot satisfies one of the two alternatives (membership tables written out) | all four are rectangles | none |
| 1.3(d), size of the error | exponents | the norm of Z times Q_100ⁿ·N^(3/4)·repeats^(−1/4), with repeats = Q_509700000 above every power of Q_509300000 | ruby-negligible | none |
| 2.4, bins and (c) | a = −depth, n = height − 1, h = tread | b = −depth + 2·depth = depth; 2/(B·H) ≤ 1/(2H·pearl) as breadth = Q_509600000 ≥ 4·Q_509100000; h/(2·pearl) = 1/(2·Q_509200000·Q_509100000) ≥ 1/Q_509300000, and a ruby-negligible ρ is below 1/Q_509300000 | ε = share/pearl suffices | none |
| 2.5(c), 2.7(b) | exponents | K·jog(k + 1) − K·jog(k) = 1/skips; 2·rawRad/skips with skips = Q_509050000 above the powers of Q_509000000; fade = Q_506000002 ≤ Q_507100000/Q_507000000 | peak- and nGoal-negligible | none |
| 2.6, effect and Wind | K = 50, clip = 3 (fl.) | effect(variance, ±, ·) nondecreasing on 2200 points of [−400, 414]; dry·effect(K·1.7) = 13.09 and 7.31, equal to ±min(1.7, 3)² + 6·1.7 | curves; the formula of (a) is true | none |
| 2.7 and 3.9 Checks, peel | 20000 random (b, x, a) (fl.) | peel_b(x)² ≤ max(x − a, 0)² + max(−x − a, 0)² for a ≤ b/2; x² ≤ 4·peel_b(x)² when x lies outside [−b, b]; x² ≤ min(x², b²) + 4·peel_b(x)²; peel_c(−2c) = −3c/2; peel_c(3c/4) = c/4 | true | none |
| 3.9(c), the band | exponents | divisor·thr(δ_ℤ) lies in (1/Q_2000 + 2catchMax − divisor, 1/Q_2000 + 2catchMax], inside [catchMax, 3catchMax]; δ_ℤ bins of width ≤ 1/δ² total ≤ 1/δ < 1/catchMax as 503500000 > 502000000 | some bin has inverse width below δ² | none |
| 3.10 Check, radii | exponents | (clip·K)² + 2clip·K·rawRad ≤ Q_507100000³ ≤ Q_507200000; N·atomRad ≤ Q_507300000; 2·pathRad ≤ Q_507400000 | the boxes nest | none |
| 3.11 Check | f = 1/J | launch = √(log 2) = 0.8325546; J·launch² = J·log 2 is not accuracy-moderate | true | none |
| 4.12(a) | f = (0, 0, 3); 5000 random f, n ≤ 9 (fl.) | 3 ≤ 6 at i = 1, and 3 ≤ 0 is false at i = 0; an index exists in every trial | existence, not for all i | none |
| 4.13(a) | 40000 random (s, x, y, t, f), s in [0.2, 3], t of size in [0.05, 0.6] (fl., closed forms of E max(sξ + x, 0)²) | the error of the left side over the sum of the Taylor and heat bounds of ExtractionOfGaussianFlagsPartV §4.24: at most 0.333; the Taylor clause alone 0.868, the heat clause alone 0.019 with c₃ = 4√(2/π) | the decomposition of the route holds; the signs of the three terms are right | none |
| 4.13 Checks | y = 2clip; s = −1 | 8·peel² = 18clip²; the left side ≤ t²(1/δ + 7clip²); w(−1, 0) = 0.5, w(−1, 1) = 0.1586553 | true | none |
| 4.14 Check, (d) | v = 1_({i}), w = 0, a = 0 | htail(√(log 2), 0)² = 0.3465736 = (log 2)/2; maxRad/(δ·K) = Q_507400000/(Q_503500000·Q_507000000) ≤ Q_508000000 | the zero family fails (b); box certRadius | none |
| 5.16 Check | b* against height | res(height)/res(b*), with Q_509800000 above the powers of Q_509400000 and Q_509000000 | peak-negligible | none |
| 5.16(c), 5.17 (headlines) | the statements against OAI26lib | Second.lean `Fields.output`: scales G and H, categories at G and at H, `Fields O P`, conclusion `Output P`; Main.lean `solver`: the first half followed by `.output`; the route of 5.16(c) names the same steps in the same order (seat, compile, produces at Dot, farm, seed, sample, finale) | as stated | none |
| PolyaUrnsAndExchangeableSequences §1.6 | two fair signs, n = 2, k = 0; the constants X_0 = 1, X_1 = 0; the urn with weights 1 and 2, n ≤ 4, every k < n, h = (−1, 3) | 0 = 0 on {X_0 ≠ X_1} and 1/4 = 1/4 on {X_0 = X_1 = 1}; 1 ≠ 1/2 for the constants; the two integrals agree exactly on each of the 68 atoms of ℐ | true; exchangeability is needed | none |

**Sources.** OAI26TSF: §13 begins on the page printed 348, Theorem 13.5 is on 350, §13.2 runs from 352 to the end of the proof on 382, §§13.2.2, 13.2.6, 13.2.7, 13.2.8 and 13.2.9 begin on 354, 365, 371, 375 and 379, and Definition 13.14 is on 367: the nine locators of the manifest are right. The comparison sentences describe what is there (probes as a separate sample, p. 365; additivity for disjoint and for complementary blocks, p. 366; the shift within half a mesh and the idempotents of a label, p. 367; the sector of positive variance, p. 374; tests with bounded derivatives and the quantile comparison, p. 381; an interval of flux, p. 397), each inside the subsection cited by its first page.

Cha06 Theorem 1.1 is as the classification of 4.13 describes it: Y with independent components, the first two conditional moments of X_i given X_1, …, X_(i−1), a bound on third absolute moments, and f thrice continuously differentiable with bounded derivatives of orders 1 to 3 in each coordinate.

OAI26lib: 46 of the 56 files were read through the sources service at commit 25d68c0. Each of the 360 declaration names that the locators of the 17 sections give for those files is declared in the file named, and none of the files has a `sorry` or an `axiom`. Statements were compared with the README, hypothesis by hypothesis, for the sampled targets: 1.1 (Fits, Page), 1.2 (Seat, Round, Target), 2.4 (Anchor), 2.5 (Step, Wind), 2.7 (First), 3.8 (Spool, Output), 3.9 (Band), 3.10 (Move, Tower), 3.11 (Late), 4.12 (Span, Predict), 4.13 (Local, Walk, Step), 4.14 (CLT, Field, Accent), 5.15 (Output), 5.16 (Run, Cast, Second), 5.17 (Main); 2.6 by the names of Deck and Atom. No difference was found. The manifest records the three works cited, and no other work is cited.

**Duplication.** By object: the soft rounding and the averaged estimate (no Mathlib declaration and no roadmap states it; FloatingPointArithmetic on main lists stochastic rounding in its section "Beyond this roadmap", as 2.5 says); the prediction identity (above); RandomMatrices §2.5 on main states the replacement inequality for independent coordinates, as 4.13 says. No declaration of `Suggested.lean` has the qualified name of another roadmap's declaration. No open pull request changes this roadmap, drops an id it cites, or adds §1.6 to the same supplier.

Overlap check: read SamplingFromExpandingNetsPartII, SamplingFromExpandingNets, ObstructionToMixingPartIII, ObstructionToMixing, RestrictionSpacesOfStations; nothing shared (their menus, decks, walks and stocks are other objects under the same words; the Conventions keep the decks and walks apart by name).

**Supplier order.** The dependency check:

```text
depcheck: 158 roadmaps, 826 edges, 0 problem(s)
```

The section check:

```text
sections: 0 finding(s) against 2959c83e5c5b (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

HyperfiniteLengthCategories and its Parts II, III, IV and VI, ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV stand before this roadmap in the merge order; PolyaUrnsAndExchangeableSequences, RandomMatrices, FloatingPointArithmetic and TateShafarevichFiniteness are on main. Every section has a needs line, and the needs among the sections of this roadmap go backwards only (2.4 → 1.3, …, 5.17 → 5.16). The layer assignments of the Conventions bullet "The family's suppliers" agree with the headings of the seven suppliers that have a text.

**Supplier citations of the needs lines** (ExtractionOfGaussianFlags and the HyperfiniteLengthCategories roadmaps in their designs on the board, ExtractionOfGaussianFlagsPartIV in its package):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories §2.4 | yes | yes | Germs at bounded support; internal types |
| 1.1 | HyperfiniteLengthCategories §3.6 | yes | yes | Internal maps, predicates, finiteness, the index |
| 1.1 | HyperfiniteLengthCategories §3.8 | yes | yes | The horizon and testable index types |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | Laws of orders of magnitude |
| 1.1 | HyperfiniteLengthCategoriesPartII §1.2 | yes | yes | The horizon and the scales |
| 1.1 | HyperfiniteLengthCategoriesPartII §2.7 | yes | yes | Legal residue families; small types |
| 1.1 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | The collection's sequences of scales; internal permutations |
| 1.2 | HyperfiniteLengthCategories §2.5 | yes | yes | Transfer and the quotation |
| 1.2 | HyperfiniteLengthCategoriesPartII §1.1 | yes | yes | Laws of orders of magnitude |
| 1.2 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | Residue sums and averages at a scale |
| 1.2 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | The collection's sequences of scales; internal permutations |
| 1.2 | ExtractionOfGaussianFlags §2.6 | yes | yes | Ray certificates and outputs |
| 1.3 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | Residue sums and averages at a scale |
| 1.3 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | Telescoping over internal subsets |
| 1.3 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | The collection's sequences of scales; internal permutations |
| 1.3 | HyperfiniteLengthCategoriesPartVI §2.5 | yes | yes | Identities and order |
| 1.3 | HyperfiniteLengthCategoriesPartVI §2.6 | yes | yes | The metric, the four-point estimate and the CAT(0) inequality |
| 1.3 | HyperfiniteLengthCategoriesPartVI §4.13 | yes | yes | Midpoints, quadrilateral gaps, rectangles, tapes |
| 1.3 | ExtractionOfGaussianFlags §2.7 | yes | yes | The statements of the two halves |
| 1.3 | ExtractionOfGaussianFlagsPartV §1.4 | no: that roadmap has no text yet | not checkable; its filed §4 is on this subject | filed §4: Internal menus |
| 1.3 | ExtractionOfGaussianFlagsPartV §3.10 | no: that roadmap has no text yet | not checkable; its filed §10 is on this subject | filed §10: Ensembles, cuts and rays |
| 1.3 | ExtractionOfGaussianFlagsPartV §3.11 | no: that roadmap has no text yet | not checkable; its filed §11 is on this subject | filed §11: Metric laws and nearness |
| 1.3 | ExtractionOfGaussianFlagsPartV §3.17 | no: that roadmap has no text yet | not checkable; its filed §17 is on this subject | filed §17: Constant ensembles and pullbacks |
| 1.3 | ExtractionOfGaussianFlagsPartV §3.23 | no: that roadmap has no text yet | not checkable; its filed §23 is on this subject | filed §23: Keyed families and activation |
| 2.4 | HyperfiniteLengthCategoriesPartVI §4.15 | yes | yes | Gradings along a chain and their loss |
| 2.4 | HyperfiniteLengthCategoriesPartVI §4.16 | yes | yes | Shifted meshes: moments and incidences |
| 2.4 | ExtractionOfGaussianFlagsPartIV §1.1 | yes | yes | Bends of a midpoint; the grading bill and the averaged loss of shifted bins |
| 2.4 | ExtractionOfGaussianFlagsPartV §3.21 | no: that roadmap has no text yet | not checkable; its filed §21 is on this subject | filed §21: Trays and slices |
| 2.4 | ExtractionOfGaussianFlagsPartV §3.22 | no: that roadmap has no text yet | not checkable; its filed §22 is on this subject | filed §22: Projectors |
| 2.5 | HyperfiniteLengthCategories §2.5 | yes | yes | Transfer and the quotation |
| 2.5 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | Telescoping over internal subsets |
| 2.5 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | The collection's sequences of scales; internal permutations |
| 2.5 | HyperfiniteLengthCategoriesPartVI §4.12 | yes | yes | Integral flags |
| 2.5 | HyperfiniteLengthCategoriesPartVI §4.15 | yes | yes | Gradings along a chain and their loss |
| 2.5 | HyperfiniteLengthCategoriesPartVI §4.16 | yes | yes | Shifted meshes: moments and incidences |
| 2.5 | ExtractionOfGaussianFlagsPartV §3.11 | no: that roadmap has no text yet | not checkable; its filed §11 is on this subject | filed §11: Metric laws and nearness |
| 2.5 | ExtractionOfGaussianFlagsPartV §3.12 | no: that roadmap has no text yet | not checkable; its filed §12 is on this subject | filed §12: The cut wall |
| 2.5 | ExtractionOfGaussianFlagsPartV §3.13 | no: that roadmap has no text yet | not checkable; its filed §13 is on this subject | filed §13: Opposed pairs and calibrated systems |
| 2.5 | ExtractionOfGaussianFlagsPartV §3.14 | no: that roadmap has no text yet | not checkable; its filed §14 is on this subject | filed §14: Rescoring; whole rays |
| 2.5 | ExtractionOfGaussianFlagsPartV §3.21 | no: that roadmap has no text yet | not checkable; its filed §21 is on this subject | filed §21: Trays and slices |
| 2.5 | ExtractionOfGaussianFlagsPartV §3.22 | no: that roadmap has no text yet | not checkable; its filed §22 is on this subject | filed §22: Projectors |
| 2.6 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | Residue sums and averages at a scale |
| 2.6 | ExtractionOfGaussianFlagsPartV §3.11 | no: that roadmap has no text yet | not checkable; its filed §11 is on this subject | filed §11: Metric laws and nearness |
| 2.6 | ExtractionOfGaussianFlagsPartV §3.13 | no: that roadmap has no text yet | not checkable; its filed §13 is on this subject | filed §13: Opposed pairs and calibrated systems |
| 2.6 | ExtractionOfGaussianFlagsPartV §3.14 | no: that roadmap has no text yet | not checkable; its filed §14 is on this subject | filed §14: Rescoring; whole rays |
| 2.6 | ExtractionOfGaussianFlagsPartV §3.16 | no: that roadmap has no text yet | not checkable; its filed §16 is on this subject | filed §16: Scores, folds, Horn implications and waves |
| 2.6 | ExtractionOfGaussianFlagsPartV §3.17 | no: that roadmap has no text yet | not checkable; its filed §17 is on this subject | filed §17: Constant ensembles and pullbacks |
| 2.7 | ExtractionOfGaussianFlagsPartV §1.4 | no: that roadmap has no text yet | not checkable; its filed §4 is on this subject | filed §4: Internal menus |
| 2.7 | ExtractionOfGaussianFlagsPartV §3.11 | no: that roadmap has no text yet | not checkable; its filed §11 is on this subject | filed §11: Metric laws and nearness |
| 2.7 | ExtractionOfGaussianFlagsPartV §3.13 | no: that roadmap has no text yet | not checkable; its filed §13 is on this subject | filed §13: Opposed pairs and calibrated systems |
| 2.7 | ExtractionOfGaussianFlagsPartV §3.17 | no: that roadmap has no text yet | not checkable; its filed §17 is on this subject | filed §17: Constant ensembles and pullbacks |
| 2.7 | ExtractionOfGaussianFlagsPartV §3.22 | no: that roadmap has no text yet | not checkable; its filed §22 is on this subject | filed §22: Projectors |
| 2.7 | ExtractionOfGaussianFlagsPartV §3.23 | no: that roadmap has no text yet | not checkable; its filed §23 is on this subject | filed §23: Keyed families and activation |
| 3.8 | HyperfiniteLengthCategories §2.5 | yes | yes | Transfer and the quotation |
| 3.8 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | Residue sums and averages at a scale |
| 3.8 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | The collection's sequences of scales; internal permutations |
| 3.8 | ExtractionOfGaussianFlags §2.6 | yes | yes | Ray certificates and outputs |
| 3.8 | ExtractionOfGaussianFlagsPartV §1.4 | no: that roadmap has no text yet | not checkable; its filed §4 is on this subject | filed §4: Internal menus |
| 3.8 | ExtractionOfGaussianFlagsPartV §2.5 | no: that roadmap has no text yet | not checkable; its filed §5 is on this subject | filed §5: Tilts and the profile lemma |
| 3.8 | ExtractionOfGaussianFlagsPartV §3.22 | no: that roadmap has no text yet | not checkable; its filed §22 is on this subject | filed §22: Projectors |
| 3.9 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | Residue sums and averages at a scale |
| 3.9 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | Telescoping over internal subsets |
| 3.9 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | The collection's sequences of scales; internal permutations |
| 3.9 | ExtractionOfGaussianFlagsPartV §3.11 | no: that roadmap has no text yet | not checkable; its filed §11 is on this subject | filed §11: Metric laws and nearness |
| 3.9 | ExtractionOfGaussianFlagsPartV §3.13 | no: that roadmap has no text yet | not checkable; its filed §13 is on this subject | filed §13: Opposed pairs and calibrated systems |
| 3.9 | ExtractionOfGaussianFlagsPartV §3.14 | no: that roadmap has no text yet | not checkable; its filed §14 is on this subject | filed §14: Rescoring; whole rays |
| 3.9 | ExtractionOfGaussianFlagsPartV §3.21 | no: that roadmap has no text yet | not checkable; its filed §21 is on this subject | filed §21: Trays and slices |
| 3.10 | ExtractionOfGaussianFlags §2.4 | yes | yes | Stacks |
| 3.10 | ExtractionOfGaussianFlags §2.5 | yes | yes | Recipients, equipment and failed expansion |
| 3.10 | ExtractionOfGaussianFlags §2.7 | yes | yes | The statements of the two halves |
| 3.10 | ExtractionOfGaussianFlagsPartV §2.5 | no: that roadmap has no text yet | not checkable; its filed §5 is on this subject | filed §5: Tilts and the profile lemma |
| 3.10 | ExtractionOfGaussianFlagsPartV §2.9 | no: that roadmap has no text yet | not checkable; its filed §9 is on this subject | filed §9: Codecs |
| 3.10 | ExtractionOfGaussianFlagsPartV §3.16 | no: that roadmap has no text yet | not checkable; its filed §16 is on this subject | filed §16: Scores, folds, Horn implications and waves |
| 3.10 | ExtractionOfGaussianFlagsPartV §3.17 | no: that roadmap has no text yet | not checkable; its filed §17 is on this subject | filed §17: Constant ensembles and pullbacks |
| 3.10 | ExtractionOfGaussianFlagsPartV §3.18 | no: that roadmap has no text yet | not checkable; its filed §18 is on this subject | filed §18: Cables, wires, twins |
| 3.10 | ExtractionOfGaussianFlagsPartV §3.19 | no: that roadmap has no text yet | not checkable; its filed §19 is on this subject | filed §19: Parses and glasses |
| 3.10 | ExtractionOfGaussianFlagsPartV §3.20 | no: that roadmap has no text yet | not checkable; its filed §20 is on this subject | filed §20: Costs along a cable; ladders |
| 3.10 | ExtractionOfGaussianFlagsPartV §3.21 | no: that roadmap has no text yet | not checkable; its filed §21 is on this subject | filed §21: Trays and slices |
| 3.10 | ExtractionOfGaussianFlagsPartV §3.22 | no: that roadmap has no text yet | not checkable; its filed §22 is on this subject | filed §22: Projectors |
| 4.12 | HyperfiniteLengthCategoriesPartII §3.8 | yes | yes | Extrema of legal families |
| 4.12 | HyperfiniteLengthCategoriesPartII §4.12 | yes | yes | Residue sums and averages at a scale |
| 4.12 | HyperfiniteLengthCategoriesPartII §4.13 | yes | yes | Telescoping over internal subsets |
| 4.12 | HyperfiniteLengthCategoriesPartII §5.14 | yes | yes | The collection's sequences of scales; internal permutations |
| 4.12 | ExtractionOfGaussianFlagsPartV §3.11 | no: that roadmap has no text yet | not checkable; its filed §11 is on this subject | filed §11: Metric laws and nearness |
| 4.12 | ExtractionOfGaussianFlagsPartV §3.13 | no: that roadmap has no text yet | not checkable; its filed §13 is on this subject | filed §13: Opposed pairs and calibrated systems |
| 4.12 | ExtractionOfGaussianFlagsPartV §3.14 | no: that roadmap has no text yet | not checkable; its filed §14 is on this subject | filed §14: Rescoring; whole rays |
| 4.12 | ExtractionOfGaussianFlagsPartV §3.17 | no: that roadmap has no text yet | not checkable; its filed §17 is on this subject | filed §17: Constant ensembles and pullbacks |
| 4.13 | HyperfiniteLengthCategories §2.5 | yes | yes | Transfer and the quotation |
| 4.13 | ExtractionOfGaussianFlags §1.2 | yes | yes | Gaussian hinge moments and their residues at a scale |
| 4.13 | ExtractionOfGaussianFlagsPartV §3.14 | no: that roadmap has no text yet | not checkable; its filed §14 is on this subject | filed §14: Rescoring; whole rays |
| 4.13 | ExtractionOfGaussianFlagsPartV §4.24 | no: that roadmap has no text yet | not checkable; its filed §24 is on this subject | filed §24: One-step expansions |
| 4.14 | ExtractionOfGaussianFlags §1.2 | yes | yes | Gaussian hinge moments and their residues at a scale |
| 4.14 | ExtractionOfGaussianFlags §2.6 | yes | yes | Ray certificates and outputs |
| 4.14 | ExtractionOfGaussianFlagsPartV §3.11 | no: that roadmap has no text yet | not checkable; its filed §11 is on this subject | filed §11: Metric laws and nearness |
| 4.14 | ExtractionOfGaussianFlagsPartV §3.14 | no: that roadmap has no text yet | not checkable; its filed §14 is on this subject | filed §14: Rescoring; whole rays |
| 4.14 | ExtractionOfGaussianFlagsPartV §3.17 | no: that roadmap has no text yet | not checkable; its filed §17 is on this subject | filed §17: Constant ensembles and pullbacks |
| 5.15 | ExtractionOfGaussianFlags §2.6 | yes | yes | Ray certificates and outputs |
| 5.16 | ExtractionOfGaussianFlags §2.6 | yes | yes | Ray certificates and outputs |
| 5.16 | ExtractionOfGaussianFlags §2.7 | yes | yes | The statements of the two halves |
| 5.16 | ExtractionOfGaussianFlagsPartV §3.18 | no: that roadmap has no text yet | not checkable; its filed §18 is on this subject | filed §18: Cables, wires, twins |
| 5.16 | ExtractionOfGaussianFlagsPartV §3.19 | no: that roadmap has no text yet | not checkable; its filed §19 is on this subject | filed §19: Parses and glasses |
| 5.16 | ExtractionOfGaussianFlagsPartV §3.22 | no: that roadmap has no text yet | not checkable; its filed §22 is on this subject | filed §22: Projectors |
| 5.17 | ExtractionOfGaussianFlags §2.5 | yes | yes | Recipients, equipment and failed expansion |
| 5.17 | ExtractionOfGaussianFlags §2.6 | yes | yes | Ray certificates and outputs |
| 5.17 | ExtractionOfGaussianFlags §2.8 | yes | yes | The extraction theorem for Gaussian flags |
| 5.17 | ExtractionOfGaussianFlagsPartIV §6.20 | yes | yes | The first half of the extraction theorem |

The note column gives the title of the cited section. The classification of 4.12 and the contracts cite PolyaUrnsAndExchangeableSequences §1.6, the unit this package adds; no needs line uses it.

Downstream use: the extraction theorem (5.17; taken from the filed text and from ExtractionOfGaussianFlags §2.8), 7 clauses: scales G, H → HyperfiniteLengthCategoriesPartII §1.2; length categories at G and at H → HyperfiniteLengthCategoriesPartIII §2.4; objects → HyperfiniteLengthCategoriesPartIII §3.9; recipient → ExtractionOfGaussianFlags §2.5(a); no port → ExtractionOfGaussianFlags §2.5(c); equipped → ExtractionOfGaussianFlags §2.5(b); Output(P) → ExtractionOfGaussianFlags §2.6(b). Not writable in Lean at the pins: no carrier exists, as the docstring says.

Downstream use: the second half (5.16(c)), 3 clauses beyond those: Fields(O, P) → ExtractionOfGaussianFlags §2.7(f), with ledgerD ≤ G ≤ H inside it; Output(P) → ExtractionOfGaussianFlags §2.6(b); its use in 5.17 → ExtractionOfGaussianFlagsPartIV §6.20, whose conclusion is Fields(O, P).

Downstream use: rounding averaged over shifted grids (2.5(f)), 4 clauses: S ≥ 1 → a binder; c nondecreasing and 1-Lipschitz → two binders; ramp_S → `ramp`; the mean over k < S → `Finset.range S`, Mathlib. Written and elaborated.

Filed text: 17 sections compared; departures: none (3.10(a) and the curves of 4.13 are carried as the first design round corrected them, with the rows `corrected: F07` and `corrected: F03` in that round's repair report, each checked against its finding; the filed "Addition to PolyaUrnsAndExchangeableSequences §1.2" of §12, board issue 42168, is carried as the unit §1.6, with the same statement, route and status, under the next free id of that layer; the end goal of the filed "Why it matters" opens the Summary).

## Not verifiable

- ExtractionOfGaussianFlagsPartV: no design and no package exists, so its 52 citations on the needs lines (17 sections) were read in its filed text only, at the filed numbers; whether its design keeps the ids and clause letters cannot be checked now. The dependency check does not see that roadmap, which has no line in the merge order.
- ExtractionOfGaussianFlags was read in its design on the board; its package stands on another branch, which this checkout does not hold. ExtractionOfGaussianFlagsPartIV was read in its package.
- Ten files of OAI26lib were not read (Launch/Keys, Launch/Pack, Launch/Rehearse, Launch/Track, Play/Connect, Play/Gain, Play/Line, Play/Linear, Play/Pay, Play/Watch): the declaration names that the locators of 1.3, 2.5, 2.6, 2.7, 3.10, 3.11 and 4.14 give for them were not checked. Nothing of OAI26lib was built: "proved in the collection's Lean development" was checked as closed terms in files without `sorry` or `axiom`.
- The Checks that rest on the calculus of rays of ExtractionOfGaussianFlagsPartV (the identity cable of 3.10; that a constant ray pairs linearly in its constant, 1.3) were read against that filed text and against the library's `trim_pair_ge` only.
- No search of the literature beyond the three sources was made for a refereed statement of 2.5(f).

Automatic checks set aside as false positives: the nine citation leads of the resolver (eight sibling roadmaps "on no branch", which are designs or filed packages on the board, and PolyaUrnsAndExchangeableSequences §1.6, the unit this package adds).

## Source issues

- none

## For the human reviewers

- Scope: headline 2.5(f) (README line 205; the one theorem of `Suggested.lean`) generalises OAI26lib Launch/Step.lean `Notch.pay` from c = chop, S = skips to every monotone 1-Lipschitz c and S ≥ 1; no refereed source is cited for it.
- Not tested: ExtractionOfGaussianFlagsPartV, cited on the needs lines of every layer (52 citations, 17 sections), has only a filed text and a triage on the board and no line in the merge order.
- Licence: OAI26TSF and OAI26lib are machine-written and unrefereed, under Apache-2.0 at openai/math 25d68c0; the manifest's hash for OAI26lib covers Main.lean alone, the other 55 files being named by commit and path.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ca55bcbb25eab8fac3bd292767cf39f770974168", "job": "REV-PKG-ExtractionOfGaussianFlagsPartVI", "model": "fable", "scope": "flagged", "supplier_gaps": "add", "worker": "chris-x67"} -->
