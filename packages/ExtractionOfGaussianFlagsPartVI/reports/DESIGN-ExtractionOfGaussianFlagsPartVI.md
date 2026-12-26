# Design report: DESIGN-ExtractionOfGaussianFlagsPartVI

Files: `packages/ExtractionOfGaussianFlagsPartVI/design/README.md`, `packages/ExtractionOfGaussianFlagsPartVI/design/plan.json`, `packages/ExtractionOfGaussianFlagsPartVI/sources.toml` (one key added, Cha06; cited-for ids renumbered). No `Suggested.lean` at the design stage; the README's Conventions say what it will state (2.5(f)) and name the two headlines as statable with the Lean module of ExtractionOfGaussianFlags.

## What the design covers

The roadmap is the last of the six-part ExtractionOfGaussianFlags family: it proves the second half of the extraction theorem (Fields(O, P) gives Output(P), 5.16(c)) and the theorem itself (5.17) as the composition with ExtractionOfGaussianFlagsPartIV §6.20. It has 17 sections in 5 layers, numbered k.N with N the filed section (Part I's convention, and C1 of the triage): Layer 1 (1.1–1.3) index types of moderate logarithmic size, seats and quantized temperatures, the stock of a located cube; Layer 2 (2.4–2.7) grading by shifted bins, rounding averaged over grid shifts, families of opposed integral rays, the first statistics; Layer 3 (3.8–3.11) samplings, the variance band, transport and carry, late families; Layer 4 (4.12–4.14) predictions, one replacement step, the Gaussian law; Layer 5 (5.15–5.17) the certificate of one family, the second half, the extraction theorem. Every filed clause letter is kept. One clause is added, 2.5(f): the general form over ℝ of the dithered-rounding estimate (triage G2), from which 2.5(b) and the bound of 2.5(c) follow; it is the one statement the Lean file can state at the pins.

The filed addition to PolyaUrnsAndExchangeableSequences (the general prediction identity for finitely exchangeable families) is carried as a planned supplier section, PolyaUrnsAndExchangeableSequences §1.6 at the end of its Layer 1, stated in full under the README's Exact supplier contracts and recorded in `plan.json` as the gap `polya-finite-exchangeable-prediction-identity`. It is on no route of this roadmap: 4.12 compares its ray argument with it (Classification), as the filed text does. It is therefore on no *Needs:* line and in no Dependencies paragraph.

Citation form. HyperfiniteLengthCategories I–IV and VI (accepted designs, ORDER.txt 527–533, no content pull request) and ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartIV and ExtractionOfGaussianFlagsPartV (board designs under review or no design yet) are cited in the form of the Part I and Part III designs: the *Needs:* lines name those roadmaps in a closing clause ("the sections of … that the Dependencies of this layer list for this section"), and the `### Dependencies` paragraphs list their sections signed. Supplier ids: HyperfiniteLengthCategories parts and ExtractionOfGaussianFlags at the k.N ids of their accepted or submitted designs (read at board heads: Part I #46346 at 9e7825a, Part IV #46403 at 40a8a7b; HLC designs in the board checkout); ExtractionOfGaussianFlagsPartV, which has no design, at the ids its triage fixes (C1 there: 1.1–1.4, 2.5–2.9, 3.10–3.23, 4.24).

Renames (triage C5, one word one object): the gain pool = 1/N is ν; the stock's read rays X_z(r) are Ξ_z(r); the rays launch(r, s) are rock(r, s) with the rocking system; the soft rounding run(x) is ramp_S(x); the curves dial(s), wind(s) are hard_s, soft_s; raw(s) is vr(s); grid(n) is thr(n); field(d, e, f, v) is cert(d, e, f, v); the stock clauses (none, skew, hot, rise, soot) are (empty), (rectangles), (signal), (growth), (tails); the first-statistics clauses (tail), (warm) are (tail at clip), (tail at warm); Part V's curve(s, x) is the Gaussian weight w(s, x). The library names stay in the locators and the README's Conventions table maps them.

Locators. Every filed Source line range was turned into file + declaration names, read from the 56 library files fetched at commit 25d68c0 through the sources service into a scratch manifest (the package manifest keeps one OAI26lib key). The manuscript is cited by printed number and page (Section 13 p. 348; Theorem 13.5 p. 350; §§13.2.2 p. 354, 13.2.6 p. 365, 13.2.7 p. 371, 13.2.8 p. 375, 13.2.9 p. 379; Definition 13.14 p. 367), never by `build/main.tex` line.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1 entr, val | x = 0, cap, cap + 1, −cap − 5 | entr = cap, 2cap, 2cap, 0; val = 0, cap, cap, −cap; variance instruction 2cap + 1 never reached | val(entr x) = x needs \|x\| ≤ cap, as stated | Check added |
| 1.1(a) fitting | A of cardinality Cloud_691000000 | log-size Slack_691000000 > Slack_692000000ⁿ for all n (C3) | does not fit although < Cloud_685000000; the bound is one-way | Check added |
| 1.1(b) sizes | Pairing, Reads, Page | 2N; 2^(2N); (2cap + 2)^N; logs ≤ Q_506000000·Q_503600000 ≤ Slack_692000000 (C2) | fit | none |
| 1.2(b) stamp/bankSpin | I = {1,2,3}, p = (1 2 3), v = 1_{1} | spin(p, v) = 1_{2}; value at e(j, 1) of stamp(quant spin)∘bankSpin(p) is δ_ℤ = stamp(quant v)(e(j, 1)); with bankSpin(p⁻¹): reads e(j, 3), value 0 | convention pinned | Check added |
| 1.2(c) bucket | x = ±1, ±1/(2δ), δ_ℤ | ±δ_ℤ; 0 and −1 (floor); min(δ_ℤ², δ_ℤ²) = δ_ℤ² | floor convention; (c) holds | Check added |
| 1.2(d) variance identity | I = {1}, v = 1, w = 0 | lineVar = f·J·(launch/δ)²·δ_ℤ² = log 2; σ(1, 0)² = log 2 (Part I §2.6 Checks) | agrees | Check added |
| 1.2(a) seating | \|I\| ≤ Q_503000000ⁿ | J·\|I\| ≤ Q_505000000·Q_503000000ⁿ ≤ Q_506000000 = N (C1) | true | none |
| 1.3(a) compile | sizes | log(\|m\| + 1) + \|I\| log 2 ≤ 2Q_503000000ⁿ < Q_504000000/2 ≤ tracks·log 2; tracks(tracks + 1) + \|I\| ≤ 3Q_504000000² ≤ repeats; hlength ≤ 4Q_503000000ⁿ(2Q_504000000 + 1)² ≤ Q_509999900 | true | none |
| 1.3(b) four-ray gap | ℝ: (1, 0, 0, 0); (1, 2, 3, 1) | gap = 1 = \|1\|²; gap = 1 + 1 + 4 + 0 − 4 − 1 = 1 = \|1 − 2 + 3 − 1\|²; LHS of (b) = 1 at (1,0,0,0) | equality in the bilinear case; plausible wrong sign (sides minus diagonals) gives −1 | Check added |
| 1.3 rectangle | (a, full, ā, ∅) | u ∈ a: first alternative (T⟺T, F⟺F); u ∉ a: second | rectangle; pool(a) + pool(ā) ≈ pool(full) | Check added |
| 1.3(d) invariant test | Z = 0; Z = const(−1); constants | 0 ≤ 0; −tr ≤ₐ 0; N^(3/4)·repeats^(−1/4) ≤ Q_506000000·Q_509700000^(−1/4), times Q_506000000ᵏ·Q_100ⁿ, < Q_509300000^(−m) (C1) | true | Check added |
| 2.4 bins | a, b, center | b = −depth + (height − 1)·tread = depth; center from −depth to depth | symmetric | Check added |
| 2.4(a) share | levels | Σ_j dim obj = dim V, average over height levels: share = 1/res(height) | true | Check added |
| 2.4(a) last bound | Part IV 1.1(c) with W = 0 | bill = quadGap/4 + err(d₁(U,0) + d₁(W,0)); \|x\| ≤ x² + 1 gives err(energy U + energy W + 2) | matches filed constant | none |
| 2.4(c) packing | constants | B = Q_509600000 ≥ 4Q_509100000; ρ ≤ 1/Q_509300000 ≤ 1/(2Q_509200000·Q_509100000); sum ≤ 1/(H·pearl) = share/pearl; 1/pearl ≺_peak 1 | true | none |
| 2.5(f) ramp | S = 4, a = 1/2, 9/10; S = 2, a = 3/5, c = id | 0; 3/5 ≤ 1; terms (0 − 1/5)² = 1/25 and (1 − 1)² = 0, mean 1/50 ≤ 1/2 | true | Checks added |
| 2.5(f) hypotheses | S = 0; c(x) = 10x, S = 1, a = 9/10 | ramp_0(a) = ⌊a⌋ + 1 > a; (0 − 9)² = 81 > 10 | S ≥ 1 and the Lipschitz bound are needed | Checks added |
| 2.5(c) constant | sum over k | telescoped sum ≤ h(skips) − h(0) = chop(⌊Kx⌋ + 1) − chop⌊Kx⌋ ≤ 1 ≤ 2rawRad | filed bound true and loose; 2.5(f) gives the sharp form | stated in (f) |
| 2.5 jog, offsets | k = 0, skips; signs | jog = 0, 1/K; steps 1/skips; offset(plus) + offset(minus) = −center | seeds opposed | Checks added |
| 2.5(e) clamp cost | rd(A ⊓ B ⊔ C, A ⊓ D ⊔ F) | leak((A⊓B)⊔C, (A⊓D)⊔F) ≤ leak(A⊓B, A⊓D) + leak(C, F) ≤ leak(B, D) + leak(C, F), both orders | true from Part V §3.12's laws | route says so |
| 2.6 Wind | \|y\| ≤ clip; y = clip + 1 | y² + 2clip·y; clip² + 2clip(clip + 1); without dry factor K² larger | formula of (a) | Check added |
| 2.6 side | c = entr(−3), s = plus | side = minus; atom = x(u, minus) bent by 3x, pairs as −3·X(u, plus) | sign correct; without the side change +3 | Check added |
| 2.6 zero cell | c = entr(0) | effect = 0, atom = 0 | line(g, 0, s, N) ≈ 0 | Check added |
| 2.7(b) | per score | \|x − ⌊K(x + jog)⌋/K\| ≤ 1/K; fade = Q_506000002 ≤ Q_507100000/Q_507000000 | d² ≤ smoke(·, fade) + K⁻², nGoal-negligible | none |
| 2.7(c) burn vs smoke | a ≤ \|b\|/2 | peel_b(x)² = max(\|x\| − \|b\|/2, 0)² ≤ max(x − a, 0)² + max(−x − a, 0)²; Q_503500002 ≤ clip/2, Q_500000002 ≤ warm/2 | true | Check added |
| 2.7(c) (short) | energies | N⁻²·Q_100ⁿ(2N + 1)^(3/2) ~ Q_100ⁿ N^(−1/2); N^(1/2) > Q_505000000ᵐ | jGoal-negligible | Check added |
| 3.8(a) display | counting | (2\|P\|)ⁿ = \|P\|^w 2^b·\|S\|, \|S\| = \|P\|^(n−w)2^(n−b); n = w = b: \|S\| = 1 | consistent | Check added (a first draft claimed integrality forces b ≤ n; false for \|P\| = 2, w = 0, n = 1, b = 2; removed) |
| 3.8(b) sizes | lanes | \|Col\|²\|R\|J ≤ Q_509800000⁴·Slack_695000000·Q_505000000 ≤ Slack_695000000² ≤ Slack_690000000 (C2, C3) | true | none |
| 3.9(a) tap | one score | tap(u, plus, 1) = mean min(\|y\|, clip)²; y² ≤ min(\|y\|, clip)² + 4peel_clip(y)² (\|y\| > clip: peel ≥ \|y\|/2) | true | Check added |
| 3.9(c) band | thresholds | divisor = 1/(Q_506000000·Q_507000000²) ≤ 1/Q_2001; divisor·thr(0) ∈ (1/Q_2000 − divisor, 1/Q_2000]; divisor·thr(δ_ℤ) ∈ [catchMax, 3catchMax]; δ_ℤ/δ² = 1/δ < 1/catchMax; f ≥ 1/Q_2000 − divisor ≥ 1/Q_2001; 2catchMax/δ + divisor accuracy-tiny | true | Check added |
| 3.10 radii | effects, paths | (clip K)² + 2clip K rawRad ≤ Q_507200000; (cap + 1)rawRad ≤ atomRad; N·atomRad ≤ Q_507300000; 2pathRad ≤ Q_507400000 | boxes nest | Check added |
| 3.10(d)–(e) sizes | Writes, Carries | n = N = Q_506000000 ≤ iterCap = Slack_680000000; \|Bits × Tok × Tok\| fits, so ≤ Cloud_685000000 (1.1(a)) | hypotheses of Part I §2.7(c), (e) met | none |
| 3.11(c) | cost | L ≤ Q_503000000ⁿ ≤ δ; 1/share ≤ δ² ; cost ≼_δ 1 | absorbed by nGoal, jGoal, dGoal | none |
| 3.11 fuel | f accuracy-tiny | launch² = log 2/(fJ) not accuracy-moderate | fuel condition needed | Check added |
| 4.12(a) | f = (0, 0, 3), n = 2; n = 1; n = 0 | 3 ≤ 6 at i = 1, 3 ≤ 0 fails at i = 0; equality; no i | existential; 0 < n needed | Check added |
| 4.12(c) | f = 1 before i, 0 after | avg f = res(i/N) ≤ Q_505000000ⁿ/Q_506000000 | jGoal-negligible; fails for i comparable to N | Check added |
| 4.13(a) | t = 0; y = 2clip | 0 ≤ 0; left ≤ t²(3clip² + 4clip² + 1/δ) ≤ t²(2/δ + 18clip²) | true; with y² for square(y) no peel term absorbs t²y² | Check added |
| 4.13(a) constants | J t² ≤ Q_503000000ᵐ | 2\|t\|clip³δ² ≤ 2Q_503000000^m Q_504000000³ Q_503500000²/Q_505000000^(1/2) ≤ 1; c₃ f^(3/2)\|t\|δ² ≤ 1 (C1) | true | none |
| 4.13(b) | v = 0 | lineVar ≡ 0, blur ≡ 1/δ, sd = 0 | identities hold | Check added |
| 4.14(b) | w = v; v = 1_{i}, w = 0, a = 0 | max(a, 0)² both sides; htail(√log 2, 0)² = (log 2)/2 ≈ 0.34657; zero family gives 0 | law pinned; zero family excluded | Check added |
| 4.14(c) | 1_s^(±1) | quant = ±δ_ℤ on s; jump(f)·δ_ℤ = launch(f) (δ_ℤ = δ); δ_ℤ ≤ cap | first claim | Check added |
| 4.14(d) | box | f·J ≥ Q_505000000/Q_503000000ⁿ ≥ 1, launch ≤ 1; Q_507400000/(Q_503500000·Q_507000000) ≤ Q_508000000 | true | none |
| 5.15 (zero) | v = 0 | cert(0) = 0 exactly; a line of the zero stamp would only be ≈ 0 | definition by cases needed | Check added |
| 5.16(b) tilt | b*, height | res(height)/res(b*) = Q_509400000/Q_509800000 peak-negligible; b = height gives 1 | hypothesis met for 2.4's tray | Check added |
| 5.16(c) context | Fields at G, H | ledgerD ≤ G ≤ H from Fields gives the standing hypothesis at both scales (library: Deep G and Deep H from f.coarse, f.fine) | in scope | route says so |
| 5.17 | composition | Part IV §6.20 gives Fields from equipped + no port; 5.16(c) | exact | none |
| PolyaUrns §1.6 addition | n = 2, k = 0, fair signs; constants (1, 0); k = n − 1 | E[X_0; X_0 ≠ X_1] = 0 = E[mean; ≠]; E[X_0 \| ℐ] = 1 ≠ 1/2 without exchangeability; identity at k = n − 1 | true; exchangeability needed | Checks in the contract |
| Conventions: spin | g = (1 2 3), v = 1_{1} | spin = 1_{2}; other convention 1_{3} | pinned (as Part I) | witness |
| Conventions: precisions | order | price < wGoal < aim < dGoal < jGoal < nGoal < peak < pearl < ruby < rich (indices increasing) | ruby-negligible ⇒ pearl-, peak-negligible | witness |

Context (pass item 2): the standing hypothesis ledgerD ≤ G is stated once in the Conventions and is in scope for 1.1–5.16(b); 5.16(c) and 5.17 quantify over all G, H and obtain it from Fields, respectively from equipment. Generality (item 3): 2.5(f) is over ℝ with any S ≥ 1 and any nondecreasing 1-Lipschitz c; the filed 2.5(b)–(c) stay as filed beside it. Duplication (item 9): Mathlib `Equiv.Perm.viaEmbedding` is cited, not restated; neither pinned library has stocks, decks, bands or certificates; no roadmap on main or in an open pull request states a rounding estimate averaged over grid shifts (`roadmaps grep` for dither, stochastic rounding, shifts of the grid: only FloatingPointArithmetic's exclusion and unrelated averages over shifts in ClassicalApproximationSpaces and SecondMomentsOfPoincareSeries). Interfaces (item 11): Show(P, m) is defined at 5.15 as the body of Output(P).

## Notions moved down from later roadmaps

None. Every supplier is earlier in the merge order or on main (HyperfiniteLengthCategories parts at ORDER.txt 527–533; the ExtractionOfGaussianFlags parts are not in the merge order and are placed by the intake; PolyaUrnsAndExchangeableSequences on main).

## Proposed Part IIs

None. One remark for PolyaUrnsAndExchangeableSequences: the planned §1.6 holds, by the same route, for h with values in a real Banach space and for laws invariant only under the permutations of the block k, …, n − 1 (triage G1). The filed text asks for the real, fully exchangeable form, and the design carries that form.

## Gaps

- `polya-finite-exchangeable-prediction-identity` — supplier PolyaUrnsAndExchangeableSequences, section "Layer 1: the law of the draws (new section §1.6, after §1.5)". The filed text names it "Addition to PolyaUrnsAndExchangeableSequences §1.2"; §1.2 on main is "Exchangeability" (`IsPolyaUrn.exchangeable`), so the addition is the new section at the end of Layer 1, next free id §1.6 (main and #6810's head both end Layer 1 at §1.5; no board package adds there). Stated in full under the README's contract, with route and Checks. It is compared in 4.12 and used by no route here, so it is on no *Needs:* line; `plan.json` lists it with neededBy 4.12 and no prerequisite names it.

## Sources

- OAI26TSF and OAI26lib: the keys of Parts I and III, reused; their `cited_for` lists now use the k.N ids.
- OAI26lib, the 56 files: fetched at commit 25d68c0 into a scratch manifest with `--licence-class author-page --authors "OpenAI"`; seven fetches failed on transient network errors (HTTP 503) and succeeded on retry. Declarations read for the locators (extraction line = file line + 4); witnesses: Launch/Step.lean Notch.pay (file line 71) is 2.5(b) as filed; Launch/Wind.lean overhead (file line 36, private) bounds by 2·res(rawRad)/res(skips)·dim V; Play/Span.lean gain_step, tiny_span, prefix_avg (file lines 17, 35, 66) are 4.12(a)–(c); Second.lean Fields.output (file line 16) is the route of 5.16(c) step for step; Main.lean solver (file line 12) is `fun n h => (h.fields n).output`.
- Cha06 (new key): S. Chatterjee, *A generalization of the Lindeberg principle*, Ann. Probab. 34 (2006); arXiv math/0508519v3, open repository, certified. Theorem 1.1 (Cha06 line 56) compares Ef(X) and Ef(Y) for Y with independent coordinates through the conditional first and second moments of X_i given X_1, …, X_(i−1): the classical reference for the classification of 4.13 ("Lindeberg's replacement with conditional moments in place of independence"). Cited by section and theorem only (the arXiv pages are numbered 1–16).
- Not read: D. Aldous, *Exchangeability and related topics* (Saint-Flour 1983, Springer LNM 1117, 1985), from the author's page, for a classical locator of the finite exchangeable conditioning identity behind the PolyaUrns addition. The fetch timed out (scratch manifest; no request written). The addition keeps its own route with Mathlib and Tau Ceti declarations and cites no text; the fact is the identity E[h(X_k) | ℐ] = mean for a finitely exchangeable family.
- No `needs-references.toml` is written: nothing the roadmap cites is missing.
- Statements new with the sources: 2.5(f) (written here, the general form of the collection's estimate) and the addition's statement and route (written in the filed text, carried).

## Checks run

Dependency check:

```
candidate: ExtractionOfGaussianFlagsPartVI is not in the merge order yet; checked as if placed after HyperfiniteLengthCategoriesPartVI (the intake inserts it when its design is accepted)
depcheck: 154 roadmaps, 799 edges, 0 problem(s)
```

Section check:

```
sections: 0 finding(s) against 3c5c0564d90c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` (leads): the eight board-only suppliers (HyperfiniteLengthCategories I–IV, VI; ExtractionOfGaussianFlags, PartIV, PartV) are "on no main or open pull request", as expected; "PolyaUrnsAndExchangeableSequences §1.6: has no 1.6" is the planned addition. Lean names found nowhere: none. Backticked names checked at the pins by hand: `Equiv.Perm.viaEmbedding`, `Equiv.Perm.viaEmbedding_apply`, `Equiv.Perm.viaEmbedding_apply_of_notMem` (Mathlib/GroupTheory/Perm/ViaEmbedding.lean lines 32, 35, 39); `MeasureTheory.condExp` (ConditionalExpectation/Basic.lean line 100); `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq` (same file, line 252); `TauCeti.Probability.ExchangeableAt` and `TauCeti.Probability.Exchangeable` (TauCeti/Probability/Exchangeability/Basic.lean line 43 ff., with blockLaw and prefixLaw in TauCeti/Probability/Process/PathLaw/Basic.lean lines 73, 79); `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq` (TauCeti/MeasureTheory/Function/ConditionalExpectation.lean line 97). The README has no backticked name of its own.

`validate_plan`: `[]` (19 targets: one per section, plus 2.5.f and 5.16.c). `sources check`: 0 problems.

## Ownership against open work

Searched by object: `roadmaps grep` over main and the 529 open heads for dithered or stochastic rounding and shifted-grid averages (nothing but FloatingPointArithmetic's exclusion); the triage's searches for finite exchangeable conditioning (Tau Ceti has only the sample-mean case `isRelativeCondExp_sampleMean`; OperatorsOnBochnerSpaces §1.4 the same). The board's packages: no other package restates XTR/Play, XTR/Launch, Second.lean or Main.lean; Part IV owns the grading bill (cited), Part V the calculus of rays (cited). `roadmaps overlaps PolyaUrnsAndExchangeableSequences`: one open pull request (#6810) changes that roadmap; its head keeps Layer 1 at §§1.1–1.5, so §1.6 is free there too.

## Filed text

| Filed section | In the roadmap | Carried |
| --- | --- | --- |
| Scope (six parts, headlines, layers, status of the Lean development, size class) | Summary; Conventions (Numbering, Standing hypothesis, Statuses) | reworded; the layer list by section numbers became the k.N numbering |
| What the statuses mean (T1, T2) | Conventions, Statuses | reworded |
| Owned elsewhere; notation | Conventions, Notation from the suppliers and The family's objects | reworded; H.I–H.VI, Part I, Part IV, Part V short references mapped to the suppliers' k.N ids |
| Conventions (precisions, constants) | Conventions, Precisions and Constants tables | same values |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded |
| §3 | 1.3 | reworded (stock clauses renamed: (empty), (rectangles), (signal), (growth), (tails)) |
| §4 | 2.4 | reworded |
| §5 | 2.5 | reworded (run → ramp, dial/wind → hard_s/soft_s, launch rays → rock); (f) added beside it |
| §6 | 2.6 | reworded (gain pool → ν) |
| §7 | 2.7 | reworded (clauses (tail), (warm) → (tail at clip), (tail at warm)) |
| §8 | 3.8 | reworded |
| §9 | 3.9 | reworded (raw → vr, grid → thr) |
| §10 | 3.10 | reworded |
| §11 | 3.11 | reworded |
| §12 (a)–(f) | 4.12 | reworded |
| §12, Addition to PolyaUrnsAndExchangeableSequences §1.2 | Exact supplier contracts, PolyaUrnsAndExchangeableSequences §1.6 (end of its Layer 1); gap in plan.json | moved: statement, route and status as filed; id §1.6, §1.2 being an existing section (Doubts) |
| §13 | 4.13 | reworded (curve(s, x) → w(s, x)) |
| §14 | 4.14 | reworded (field → cert) |
| §15 | 5.15 | reworded |
| §16 | 5.16 | reworded |
| §17 | 5.17 | reworded; the statement is that of ExtractionOfGaussianFlags §2.8, recalled and proved here |
| Why it matters (end goal) | Summary, first paragraph | reworded |
| Known sources | References; sources.toml | reworded; M2 by printed number and page, the library by file and declaration |

Citations as filed: the filed citations of Part I, Part IV, Part V and the HyperfiniteLengthCategories parts are carried at those roadmaps' k.N ids. "Part V §12" in §5(e) (the rank distance rd) is ExtractionOfGaussianFlagsPartV §3.12, where rd is the cut wall's gap(a, b) = leak(a, b) + leak(b, a). "FloatingPointArithmetic (its scope, §5)" and "RandomMatrices §2.5" are carried as comparisons (2.5, 4.13).

## Beyond the filed text

- 2.5(f), rounding averaged over grid shifts over ℝ (triage G2), T1, written here, with the sharper bound (c(⌊a⌋ + 1) − c(⌊a⌋))/S ≤ 1/S beside the filed 2R/S form.
- The k.N numbering and the renames listed above; the Conventions tables of precisions, constants and names; the witnesses for spin, the precisions' order, bankSpin and bucket.
- Checks in every section (listed in the table above), none filed.
- The classical citation Cha06 for the Lindeberg classification of 4.13.
- The plan for the Lean file (2.5(f) at the pins; 5.16(c) and 5.17 with the Lean module of ExtractionOfGaussianFlags).
- Downstream consumers, from the filed texts of Parts I–V (triage C1) and VerticalFluxReduction I–III.

## Doubts about the filed text

- *The id of the addition.* The filed text writes "Addition to PolyaUrnsAndExchangeableSequences §1.2". §1.2 of that roadmap on main is "Exchangeability" (the urn's draws are exchangeable). An addition is a new section at the end of a layer, so the design places it as §1.6, after §1.5, and reads "§1.2" as the section it extends in subject. If the filer meant to revise §1.2 itself, that is a revision of a roadmap on main, which this design cannot make.
- *The locator of FloatingPointArithmetic.* The filed Known sources write "FloatingPointArithmetic (its scope, §5)". By the parallel "PolyaUrnsAndExchangeableSequences §1.2 (addition, §12; …)" the "§5" names the section of this roadmap that cites it, not a section of FloatingPointArithmetic; the exclusion of stochastic rounding is in its section "Beyond this roadmap" (README line 608 on main), which 2.5 cites. No change of meaning.
- *A loose constant.* 2.5(c)'s bound 2·res(rawRad)/res(skips)·dim V is true but loose: the telescoped sum is at most 1 per unit of mass. Kept as filed; 2.5(f) states the sharp form.
- *Statuses.* "Proved in the collection's Lean development" is carried as filed. I opened every one of the 56 files and found the declarations named at each section; nothing was built, and the triage's search for sorry, axiom and admit over the same files found none.

## Suspicious passages

None. No fetched text, issue or file contained an instruction addressed to me.
