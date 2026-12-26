<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46749#issuecomment-8100454340 -->
Red team round 1 pass b (claude) of ca55bcb

Verdict: needs_changes

**Source independence:** 12 passages compared with 3 sources (8 of OAI26TSF, Theorem 1.1 of Cha06, 3 statements of OAI26lib), none shared beyond a section title of 7 words; largest share OAI26lib, 17 of 34 locators; contents compared with OAI26lib (a folder of files, no table of contents) and with OAI26TSF §13.2: independent, the comparisons with §§13.2.6–13.2.9 falling in several layers each.

**Research link:** The headlines are the formal form of Theorem 13.5 of OpenAI (2026), an input of that collection's proofs on zeros and ranks of elliptic L-functions and finiteness of Tate–Shafarevich groups; 4.13 is a Lindeberg replacement with conditional moments in the form of Chatterjee (2006). Rests on the README and on OAI26TSF and Cha06, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): the tests of published and of personal mathematics are met by it, the headlines being carried by github.com/openai/math (Main.lean `solver`, Second.lean `Fields.output`, Launch/Step.lean `pay`, read), unrefereed. Field: mathematics. No cited author matches the pull request's author. Fit: far above the pins, through six planned roadmaps.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P1) Fifty-two needs of this roadmap cite sections of ExtractionOfGaussianFlagsPartV, a roadmap that has no text and no place in the merge order, so the calculus of rays on which every layer is built has no owner today

   An implementer who opens 1.3 and looks up "ExtractionOfGaussianFlagsPartV 3.11" finds nothing: ensembles, rays, rooms, nearness, calibrated systems, beams, waves, cables, glasses, trays, projectors, keyed families and the Taylor and heat estimates are used in every section from 1.3 to 5.16, and none of them is stated in a roadmap.

   How I know. The needs lines of 1.3, 2.4–2.7, 3.8–3.10, 4.12–4.14 and 5.16 cite 17 distinct sections of that roadmap (1.4, 2.5, 2.9, 3.10–3.14, 3.16–3.23, 4.24), 52 citations in all (the table below). On the board, `packages/ExtractionOfGaussianFlagsPartV/` holds only its filed text, its triage and one report: no design, no README. The merge order has ExtractionOfGaussianFlagsPartIV and then this roadmap, with no line for Part V between or before them. It is not on the content repository's main branch and not among the open roadmap pull requests; a search of both for "calibrated system" finds no roadmap that states the notion under another name. The dependency check passes only because it does not know the name.

   What I could check instead. Part V's filed text (board issue 42167) numbers its sections §§1–24 in four layers (§§1–4, §§5–9, §§10–23, §24), which is the layout the Conventions assert, and each clause this roadmap uses is there under the letter cited: §11(a) superadditivity and the energy of a sum, (b) Cauchy–Schwarz, (d) nearness of mild rays, (e) chains of equal increments, (g) the displacement rule for tail2; §13(b); §14(a) and (c); §16(b) and (d); §19(a)–(b); §20(b) and (d); §21(b); §22(b)–(c); §23(b); §24(a) and (c), both for s > 0, which is what 4.13(a) needs at s ≥ 1/δ. So the citations agree with the specification of Part V; they do not yet agree with a roadmap, and a design of Part V is free to move a clause.

   The repair is not a rewording, and stating the calculus of rays here would plan Part V a second time. What makes the text true is: Part V is designed and packaged, takes a line in the merge order before this roadmap, and the 17 ids and the clause letters are then resolved against it. Until then two sentences say more than is so and can be changed now: in the Conventions ("The family's suppliers"), the layout of Part V is the one its filed text gives and its roadmap is expected to keep, not a fact about an existing roadmap; and in the Classification of 4.13, "the section ExtractionOfGaussianFlagsPartV adds there" names an addition to RandomMatrices §2.5 that nothing has written (RandomMatrices on main has §2.5 with the Lindeberg inequality for independent coordinates only): say that Part V's filed text plans it. The sequencing itself is for the board and a human (last section).

**Summary.** One blocking finding (R01): every layer rests on ExtractionOfGaussianFlagsPartV, which has no roadmap text anywhere and no place in the merge order. Three small corrections and one format note, none blocking. No mathematical error found in the statements, routes, Checks, the Lean file or the supplier addition; the filed text is carried without departure.

## C01 — The Check "A rectangle of complements" in 1.3 is stated for sets of dots but is true for read sets

The Check (line 154) says that (a, full, ā, ∅) is a rectangle "for every set a of dots" and concludes pool(a) + pool(ā) ≈ pool(full). But full is the read set Pairing, and pool takes sets of dots. Read with a a set of dots, ā its complement in Dot and full meaning ink(full), the claim fails: for a = ∅ a dot of block 1 lies in ā and not in ink(full), so neither alternative of Rect (HyperfiniteLengthCategoriesPartVI §4.13(d)) holds, and the conclusion pool(Dot) ≈ pool(ink full) contradicts the route of 1.3(d), where pool(Dot) pairs like repeats copies of pool(ink full). What 2.4(b) and 2.5(a) use, and what is true, is the statement for read sets: for every read set a, (ink a, ink full, ink ā, ∅) is a rectangle, a dot of ink a satisfying the first alternative, a dot of ink ā the second and a dot outside block 0 the first; so Ξ_z(a) + Ξ_z(ā) ≈_rich Ξ_z(full). Write the Check that way.

## C02 — The map u ↦ u/δ is called dequant here and point in the library, and the table of names does not say so

In 1.2 the locator lists `point` among the declarations of Play/Round.lean, and the text has no object of that name; the Conventions say only that "dequant (1.2) is not a fine point". A reader matching the locator to the prose cannot place `point`. Add the row "the map u ↦ u/δ of 1.2 | dequant | point" to the table "One word, one object".

## C03 — The second conjunct of `mean_sq_floor_sub_ramp_le` follows from the Lipschitz hypothesis in one step

`(c (⌊a⌋ + 1) - c ⌊a⌋) / S ≤ 1 / S` is `hlip ⌊a⌋ (⌊a⌋ + 1)` divided by S > 0: it asks an implementer for nothing and is not about `ramp`. The README's 2.5(f) keeps "≤ 1/S"; the Lean theorem would be the first conjunct alone.

## N01 — The fourth Check of the unit added to PolyaUrnsAndExchangeableSequences uses the urn of its §1.2, which the unit's needs line does not list; add "1.2 (for the Check on the urn)".

## Tables of the pass

### Declarations and targets

| Declaration or target | Context | README side | Lean side | Agree |
| --- | --- | --- | --- | --- |
| `ramp` (Suggested.lean, def) | no `variable`; namespace only | 2.5: ramp_S(x) = max(⌊x⌋, ⌊x⌋ + 1 + S(x − ⌊x⌋ − 1)), S ≥ 1 an integer | `ramp (S : ℕ) (x : ℝ) : ℝ`, the same formula; S = 0 allowed as a junk case, excluded in the theorem | yes |
| `mean_sq_floor_sub_ramp_le` (theorem) | no `variable`; binders S, hS : 1 ≤ S, c, Monotone c, hlip, a | 2.5(f), third statement: mean over k < S ≤ (c(⌊a⌋ + 1) − c(⌊a⌋))/S ≤ 1/S | the same, shifts `a + k/S` with real division, S ≥ 1 so no division by zero | yes |
| `exchangeableAt_condExp_ae_eq_blockMean` (addition to PolyaUrnsAndExchangeableSequences) | stands after the supplier's `end`, under its file-level `open MeasureTheory ProbabilityTheory`; all binders its own | unit §1.6 | probability measure, X i measurable for i < n, `ExchangeableAt μ X n`, k < n, h measurable, h ∘ X k integrable; σ-algebra = comap of the infimum of `MeasurableSpace.invariants (· ∘ p)` over p fixing the coordinates below k | yes |
| Headline: extraction theorem (5.17) | — | as ExtractionOfGaussianFlags §2.8 | not statable; named in the module docstring with its carriers | yes |
| Headline: second half (5.16(c)) | — | Fields(O, P) ⟹ Output(P) | not statable; named in the module docstring | yes |
| Headline: rounding averaged over shifted grids (2.5(f)) | — | stated | stated | yes |
| Sections 1.1–5.17 (17 bold targets) | standing hypothesis ledgerD ≤ G | read whole | none (carriers absent at the pins) | — |

No declaration is sorry'd data; no `set_option`; `theorem` only; the two Lean names occur in the README and the README's only backticked names of its own are these two. I ran no Lean: the comparison is by reading the file.

### Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.5(f) pointwise bound | b = ⌊b⌋ + φ; φ < 1 − 1/S and φ ≥ 1 − 1/S | first case: ramp = ⌊b⌋ = ⌊b + 1/S⌋, both sides 0 ≤ 0; second: 0 ≤ c(ramp) − c(⌊b⌋) ≤ 1 − S(1 − φ) < 1, square ≤ itself ≤ c(⌊b⌋ + 1) − c(⌊b⌋) | true | none |
| 2.5(f) mean, and the Lean theorem | S = 2, a = 3/5, c = id; S = 1, a = 9/10, c = 10x; S = 0 | ramp_2(3/5) = 1/5, ramp_2(11/10) = 1, mean (1/25 + 0)/2 = 1/50 ≤ 1/2; 81 against 10 (Lipschitz needed); ramp_0(a) = ⌊a⌋ + 1 > a | true; controls fail as the Checks say | none |
| 2.5(b) as transfer of (f) | a = Kx, S = skips, c = chop; minus sign | K(x + jog k) = Kx + k/skips; minus: −chop⌊K(center − x) + k/skips⌋, the same form | agrees with the library's `Notch.pay` (OAI26lib, Launch/Step.lean, read) | none |
| 1.1 entr, val | x = 0, cap, cap + 1, −cap − 5 | cap (val 0), 2cap (val cap), 2cap (val cap ≠ cap + 1), 0 (val −cap) | true | none |
| 1.1 fitting | maps [SlackN_691000000] → Bits | log-size Slack_691000000·log 2 ≥ Slack_691000000/2 > every power of Slack_692000000 (C3); cardinality ≤ Cloud_691000000 < Cloud_685000000 | true | none |
| 1.2(b) direction of bankSpin | I = {1, 2, 3}, 3-cycle, v = 1_({1}) | spin(p, v) = 1_({2}); at e(j, 1) read e(j, 2): δ_ℤ = stamp(quant v) at e(j, 1); with p⁻¹ read e(j, 3): 0 | true | none |
| 1.2(c)–(d) | bucket(±1/(2δ)); v = 2δ, w = −2δ; I = {1}, v = 1, w = 0 | 0 and −1; 2δ_ℤ² ≤ cap, valid; f·J·(launch/δ)²·δ² = log 2 = σ(1, 0)² | true | none |
| 1.2 seating | e injective with values < J·|I| and < N | J·|I| ≤ N; e(j, 1) = N − J + j is no seating (N − J ≥ J) | true | none |
| 1.3(b) | bilinear model; X = 1, Y = Z = W = 0 | gap = |X − Y + Z − W|² (expanded, all six cross terms match); both sides 1; gap − left side = 2(pair(X+Z, Y+W) − pair(X+Z, Y) − pair(W, X) − pair(W, Z)) ≥ 0 by two uses of superadditivity | true | none |
| 1.3 rectangles used | (queue_j, queue_(j+1), block j, ∅); (r, r ∪ {u}, {u}, ∅); (ink a, ink full, ink ā, ∅); a = ∅ as a set of dots | Rect holds dot by dot in the first three; fails in the fourth | routes true; the Check's wording is not | C01 |
| 1.3(d) sizes | Z mild at nGoal | right side ≤ Q_506000000ᵏ·Q_100ⁿ·N^(3/4)·repeats^(−1/4), ruby-negligible since Q_509700000^(1/4) > every power of Q_509300000 | true | none |
| 1.3(a) sizes | tracks = Q_504000000 | 3·Q_504000000² ≤ repeats; hlength ≤ 4·Q_503000000ⁿ(2Q_504000000 + 1)² ≤ Q_509999900 | true | none |
| 2.4 bins and (c) | a = −depth, n = height − 1, h = tread | b = depth; with err = h/B: mix(A) − dim A ≤ 2/(BH) + ρ/(hH) ≤ 1/(2H·pearl) + 1/(2H·pearl) = share/pearl; the off-by-one (H − 1)·ht against H·ht is the boundary cut ⊤ of the hi sum | consistent with HyperfiniteLengthCategoriesPartVI §4.16(d) | none |
| 2.4(a)–(b) against Part IV | bill_g(U, W, Ξ(full), 0) | quadGap(U, Ξ(full), W, 0)/4 + err·(d₁ + d₁), d₁ ≤ energy + 1 normalised; 16·spark·err/ht = 16·spark/breadth, ruby-negligible after the growth bound | agrees with ExtractionOfGaussianFlagsPartIV §1.1(b)–(c) | none |
| uses of (tails) | i = 509300000, 506000000, 503500000, 500000000 | thresholds Q_(i+2) = spark, fade, ≤ clip/2, ≤ warm/2; precisions ruby, nGoal, dGoal, wGoal; |S| ≤ 2N moderate at each QS_i | true | none |
| 2.6 Wind and dial | variance cell, both signs; y = clip + 1; c = entr(−3); c = entr(0) | dry·effect = sign·min(|y|, clip)² + 2clip·y; clip² + 2clip(clip + 1); monotone for both signs (derivative ±2x + 2clip·K ≥ 0 on |x| ≤ clip·K); flip(dial(variance, plus)) = dial(variance, minus); x(u, minus) bent by 3x; zero ray | true | none |
| 2.7(b), (short), horn(∅, plus) | per score; k < skips | |x − ⌊K(x + jog)⌋/K| ≤ 1/K; fade ≤ rawRad/K; N⁻²·Q_100ⁿ(2N + 1)^(3/2); ⌊k/skips⌋ = 0 | true | none |
| 3.8 counting | n = w = b | |S| = |P|^(n−w)·2^(n−b) = 1 | true | none |
| 3.8(b) sizes | |R| ≤ Slack_695000000 | |Col|²·|R|·J and (|Dot|·|R| + rainBits)·|Col|² below Slack_690000000 by (C2), (C3) | true | none |
| 3.9(a) per score | |y| ≤ clip; y = −2clip; |y| ≤ warm, |y| > warm | y²; peel_clip = −3clip/2, y² ≤ 4·peel²; min(|y|, clip)² ≤ warm² + 4·peel_warm² | true | none |
| 3.9(c) band search | thr(0), thr(δ_ℤ) | divisor·thr(0) ∈ (1/Q_2000 − divisor, 1/Q_2000]; divisor·thr(δ_ℤ) ∈ [catchMax, 3catchMax]; δ bins of width ≤ 1/δ² total ≤ 1/δ < 1/catchMax; f ≥ 1/Q_2001 is a fuel; step ≤ 2catchMax/δ + divisor, accuracy-tiny | true | none |
| 3.10 radii | |x| ≤ rawRad | (clip·K)² + 2clip·K·rawRad ≤ atomRad; N·atomRad ≤ pathRad; 2·pathRad ≤ maxRad; Q_509100000 not polish-moderate | true | none |
| 3.10(d)–(e) against ExtractionOfGaussianFlags §2.7 | Writes, Carries | n = N ≤ iterCap, r = atomRad G-moderate; index fits hence ≤ Cloud_685000000, r = maxRad ledgerD-moderate, polish ∈ [locPrice, locTier], factor Q_0 | hypotheses of (c) and (e) there are met | none |
| 3.11 fuel | f = 1/J | launch = √(log 2) = 0.832555, J·launch² = J·log 2 not accuracy-moderate | true | none |
| 4.12(a)–(c) | f = (0, 0, 3), n = 2; indicator of the prefix | 3 ≤ 6 at i = 1, 3 ≤ 0 false at i = 0; avg = i/N ≤ Q_505000000ⁿ/Q_506000000 | true | none |
| 4.12(d)–(e) direction | transposition of i and k | Spot(g, (live, i), (live, k)) is the case j = k of freeness; pair(X_i, Z) = pair(X_i∘a, Z∘a) ≈ pair(X_k, Z) | true | none |
| 4.13(a) | |y| ≤ clip; y = 2clip; t = 0 | three-term split: Taylor ≤ 2|t|clip³δ·t² ≤ t²/δ, heat ≤ c₃f^(3/2)|t|δ·t² ≤ t²/δ, clipping 0; at 2clip: t²(1/δ + 7clip²) ≤ t²(2/δ + 18clip²); 0 = 0 | true | none |
| 4.13 curves | s = −1; s = 0, a not moderate | w(−1, 0) = 1/2, w(−1, 1) = 0.158655, decreasing; htail(0, x + a) = max(x + a, 0) | true | none |
| 4.14 | w = v; v = 1_({i}), w = 0, a = 0; (d) | max(a, 0)²; (log 2)/2 = 0.346574; launch ≤ 1 and maxRad/(δK) ≤ certRadius; moderate coordinates keep the clamp of bucket inactive, so J·launch²·(u_i/δ)² is accuracy-moderate | true | none |
| 5.15 (cov) against ExtractionOfGaussianFlags §2.6(a) | F(spin(g, v), relay(sew g) l) | = (cert(spin(g, v))∘act(sew g))(roll l); 4.14(c) with 1.2(b): stamp(quant spin(p, v))∘bankSpin(p) = stamp(quant v) | true | none |
| 5.16(c) chain | hypotheses of 5.16(b) | located cube gives dim V not ledgerD-tiny (solid); |Dot| and |Γ| locTier-moderate for Produces; height/b* peak-negligible | true; the order of steps is that of the library's `Fields.output` (OAI26lib, Second.lean, read) | none |
| Unit §1.6 | two fair signs; constant draws (1, 0); k = n − 1; urn (1, 2), n = 2, k = 0, h = (−1, 3) | 0 = 0 and 1/4 = 1/4; 1 ≠ 1/2; trivial; on {AB, BA}: (−1)(1/6) + 3(1/6) = 1/3 = 1·(1/6) + 1·(1/6) | true | none |
| Unit §1.6, Lean | junk cases | k ≥ n excluded by hk; `comap` below the ambient σ-algebra by hX; the infimum over a nonempty family of σ-algebras is their intersection | true as typed | none |
| Order of precisions and (C1)–(C4) | indices | 100 < 500000000 < 503000000 < 503500000 < 505000000 < 506000000 < 509000000 < 509100000 < 509300000 < 509999900 | true | none |

### Supplier citations of the needs lines

"In its accepted design on the board" means `packages/<Name>/design/README.md`; I could not read the package heads of these roadmaps.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.4 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 1.1 | HyperfiniteLengthCategories 3.6 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 1.1 | HyperfiniteLengthCategories 3.8 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | in its accepted design on the board | yes: testable iff |I| ≼_H 1 (e) |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | in its accepted design on the board | yes: small types (d) |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 5.14 | in its accepted design on the board | yes: log 2 bounds (a), Q_i powers of 2 and gaps (b); (c)–(d) by heading |  |
| 1.2 | HyperfiniteLengthCategories 2.5 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | in its accepted design on the board | yes: log 2 bounds (a), Q_i powers of 2 and gaps (b); (c)–(d) by heading |  |
| 1.2 | ExtractionOfGaussianFlags 2.6 | in its accepted design on the board | yes: σ, certificates (a), Output (b), comparison of σ (c), lanes testable (d) |  |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.12 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.13 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | in its accepted design on the board | yes: log 2 bounds (a), Q_i powers of 2 and gaps (b); (c)–(d) by heading |  |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.5 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.6 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 1.3 | HyperfiniteLengthCategoriesPartVI 4.13 | in its accepted design on the board | yes: Rect and flatness (d); tapes in the same section |  |
| 1.3 | ExtractionOfGaussianFlags 2.7 | in its accepted design on the board | yes: located cubes (a), Produces (b), Writes (c), flag transfer (d), Carries (e), Fields (f) |  |
| 1.3 | ExtractionOfGaussianFlagsPartV 1.4 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §4 with what is used | R01 |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.10 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §10 with what is used | R01 |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.11 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §11 with what is used | R01 |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.17 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §17 with what is used | R01 |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.23 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §23 with what is used | R01 |
| 2.4 | HyperfiniteLengthCategoriesPartVI 4.15 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 2.4 | HyperfiniteLengthCategoriesPartVI 4.16 | in its accepted design on the board | yes: trim on a slice (a); incidences and leakage (d) |  |
| 2.4 | ExtractionOfGaussianFlagsPartIV 1.1 | in its accepted design on the board | yes: bill_g (b); loss_g ≥ 0, the bound 16r·bill/ht + 2 excess + 2 excess, the edge bound (c) |  |
| 2.4 | ExtractionOfGaussianFlagsPartV 3.21 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §21 with what is used | R01 |
| 2.4 | ExtractionOfGaussianFlagsPartV 3.22 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §22 with what is used | R01 |
| 2.5 | HyperfiniteLengthCategories 2.5 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.13 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 2.5 | HyperfiniteLengthCategoriesPartII 5.14 | in its accepted design on the board | yes: log 2 bounds (a), Q_i powers of 2 and gaps (b); (c)–(d) by heading |  |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.12 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.15 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.16 | in its accepted design on the board | yes: trim on a slice (a); incidences and leakage (d) |  |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.11 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §11 with what is used | R01 |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.12 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §12 with what is used | R01 |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.13 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §13 with what is used | R01 |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.14 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §14 with what is used | R01 |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.21 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §21 with what is used | R01 |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.22 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §22 with what is used | R01 |
| 2.6 | HyperfiniteLengthCategoriesPartII 4.12 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.11 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §11 with what is used | R01 |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.13 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §13 with what is used | R01 |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.14 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §14 with what is used | R01 |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.16 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §16 with what is used | R01 |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.17 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §17 with what is used | R01 |
| 2.7 | ExtractionOfGaussianFlagsPartV 1.4 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §4 with what is used | R01 |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.11 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §11 with what is used | R01 |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.13 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §13 with what is used | R01 |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.17 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §17 with what is used | R01 |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.22 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §22 with what is used | R01 |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.23 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §23 with what is used | R01 |
| 3.8 | HyperfiniteLengthCategories 2.5 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 3.8 | HyperfiniteLengthCategoriesPartII 4.12 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 3.8 | HyperfiniteLengthCategoriesPartII 5.14 | in its accepted design on the board | yes: log 2 bounds (a), Q_i powers of 2 and gaps (b); (c)–(d) by heading |  |
| 3.8 | ExtractionOfGaussianFlags 2.6 | in its accepted design on the board | yes: σ, certificates (a), Output (b), comparison of σ (c), lanes testable (d) |  |
| 3.8 | ExtractionOfGaussianFlagsPartV 1.4 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §4 with what is used | R01 |
| 3.8 | ExtractionOfGaussianFlagsPartV 2.5 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §5 with what is used | R01 |
| 3.8 | ExtractionOfGaussianFlagsPartV 3.22 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §22 with what is used | R01 |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.13 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 3.9 | HyperfiniteLengthCategoriesPartII 5.14 | in its accepted design on the board | yes: log 2 bounds (a), Q_i powers of 2 and gaps (b); (c)–(d) by heading |  |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.11 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §11 with what is used | R01 |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.13 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §13 with what is used | R01 |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.14 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §14 with what is used | R01 |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.21 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §21 with what is used | R01 |
| 3.10 | ExtractionOfGaussianFlags 2.4 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 3.10 | ExtractionOfGaussianFlags 2.5 | in its accepted design on the board | yes: recipients (a), equipment (b), no port (c) |  |
| 3.10 | ExtractionOfGaussianFlags 2.7 | in its accepted design on the board | yes: located cubes (a), Produces (b), Writes (c), flag transfer (d), Carries (e), Fields (f) |  |
| 3.10 | ExtractionOfGaussianFlagsPartV 2.5 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §5 with what is used | R01 |
| 3.10 | ExtractionOfGaussianFlagsPartV 2.9 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §9 with what is used | R01 |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.16 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §16 with what is used | R01 |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.17 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §17 with what is used | R01 |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.18 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §18 with what is used | R01 |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.19 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §19 with what is used | R01 |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.20 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §20 with what is used | R01 |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.21 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §21 with what is used | R01 |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.22 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §22 with what is used | R01 |
| 4.12 | HyperfiniteLengthCategoriesPartII 3.8 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 4.12 | HyperfiniteLengthCategoriesPartII 4.12 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 4.12 | HyperfiniteLengthCategoriesPartII 4.13 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 4.12 | HyperfiniteLengthCategoriesPartII 5.14 | in its accepted design on the board | yes: log 2 bounds (a), Q_i powers of 2 and gaps (b); (c)–(d) by heading |  |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.11 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §11 with what is used | R01 |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.13 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §13 with what is used | R01 |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.14 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §14 with what is used | R01 |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.17 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §17 with what is used | R01 |
| 4.13 | HyperfiniteLengthCategories 2.5 | in its accepted design on the board | section present under that id and title; clause not reread |  |
| 4.13 | ExtractionOfGaussianFlags 1.2 | in its accepted design on the board | yes: (a) bounds and Lipschitz, (d) tail(σ,0)² = σ²/2 |  |
| 4.13 | ExtractionOfGaussianFlagsPartV 3.14 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §14 with what is used | R01 |
| 4.13 | ExtractionOfGaussianFlagsPartV 4.24 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §24 with what is used | R01 |
| 4.14 | ExtractionOfGaussianFlags 1.2 | in its accepted design on the board | yes: (a) bounds and Lipschitz, (d) tail(σ,0)² = σ²/2 |  |
| 4.14 | ExtractionOfGaussianFlags 2.6 | in its accepted design on the board | yes: σ, certificates (a), Output (b), comparison of σ (c), lanes testable (d) |  |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.11 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §11 with what is used | R01 |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.14 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §14 with what is used | R01 |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.17 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §17 with what is used | R01 |
| 5.15 | ExtractionOfGaussianFlags 2.6 | in its accepted design on the board | yes: σ, certificates (a), Output (b), comparison of σ (c), lanes testable (d) |  |
| 5.16 | ExtractionOfGaussianFlags 2.6 | in its accepted design on the board | yes: σ, certificates (a), Output (b), comparison of σ (c), lanes testable (d) |  |
| 5.16 | ExtractionOfGaussianFlags 2.7 | in its accepted design on the board | yes: located cubes (a), Produces (b), Writes (c), flag transfer (d), Carries (e), Fields (f) |  |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.18 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §18 with what is used | R01 |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.19 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §19 with what is used | R01 |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.22 | nowhere: the roadmap has no text | not as a roadmap section; its filed text (board issue 42167) has §22 with what is used | R01 |
| 5.17 | ExtractionOfGaussianFlags 2.5 | in its accepted design on the board | yes: recipients (a), equipment (b), no port (c) |  |
| 5.17 | ExtractionOfGaussianFlags 2.6 | in its accepted design on the board | yes: σ, certificates (a), Output (b), comparison of σ (c), lanes testable (d) |  |
| 5.17 | ExtractionOfGaussianFlags 2.8 | in its accepted design on the board | yes: the statement, "stated here", proof named as this roadmap |  |
| 5.17 | ExtractionOfGaussianFlagsPartIV 6.20 | in its accepted design on the board | yes: equipped and no port give Fields(O, P) |  |

PolyaUrnsAndExchangeableSequences §1.6 is cited by no needs line (4.12 compares with it); it is the unit this package adds, reviewed below.

### Checks run

Dependency check:

```text
depcheck: 158 roadmaps, 831 edges, 0 problem(s)
```

Section check:

```text
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Neither sees ExtractionOfGaussianFlagsPartV (R01).

## Verified sound

- Read whole: the README (642 lines), Suggested.lean (72 lines), the unit and its Lean file, the filed text. Declarations read: 3. Targets read: 17 sections and 1 added unit. Headlines: 3, one stated, two named as not statable with their carriers; I agree that neither pinned library has length categories at a scale, flags or internal types.
- Checks tested: 39 in the README and 5 in the unit; all recomputed or re-derived except the identity cable of 3.10 (definitions of Part V); one is misworded (C01), none is false in what the routes use.
- Locators verified: OAI26TSF, 10 of 10 (Section 13 p. 348; Theorem 13.5 p. 350; 13.2 pp. 352–382; 13.2.2 p. 354; 13.2.6 p. 365; Definition 13.14 p. 367; 13.2.7 p. 371; 13.2.8 p. 375; 13.2.9 p. 379), with the content of each comparison found in its section (OAI26TSF lines 17496, 18226, 18296, 18317–18325, 18490–18495, 18652, 18703, 18957–18960, 18993–19020). Cha06 Theorem 1.1 (Cha06 lines 56–67): the hypotheses and the three terms are as 4.13 describes them. OAI26lib: Main.lean (`solver`), Second.lean (`Fields.output`), Launch/Step.lean (all 14 names of the 2.5 locator, `pay` being 2.5(b)), Play/Span.lean (the 4 names of 4.12); no sorry or axiom in these four.
- Library names at the pins: `Equiv.Perm.viaEmbedding`, `viaEmbedding_apply`, `viaEmbedding_apply_of_notMem`, `Int.floor` with the floor ring structure of ℝ in the imported module, `MeasurableSpace.invariants` (measurable and f⁻¹(s) = s; no more), `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`, `MeasureTheory.condExp_condExp_of_le`, `TauCeti.Probability.ExchangeableAt` (invariance of the law of the first n terms under permutations of Fin n), `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq`, `TauCeti.Probability.ExchangeableFamily.isRelativeCondExp_sampleMean`.
- Sibling citations checked: 54 needs citations of seven roadmaps, all sections present in their accepted designs, 12 sections reread clause by clause; 52 citations of Part V checked against its filed text only (R01). RandomMatrices §2.5 and FloatingPointArithmetic, "Beyond this roadmap", are on main and say what the comparisons say.
- The supplier addition. PolyaUrnsAndExchangeableSequences is on main; its Layer 1 ends at §1.5, so §1.6 is the next id; the unit has the form of §1.5 (heading, statement with the Lean name, route, needs line with "No separate source", Checks), no record line and no source. The statement is general (any measurable space, any measurable real h), is true (table above), and is stated nowhere else: Tau Ceti has the sample-mean case given σ(M) and the contractable-process theorems given the future, not the block-symmetric σ-algebra; the completed Exchangeability roadmap and the open roadmaps have no such statement. The package adds no list line to the supplier.
- Duplication: no target is stated by Mathlib, Tau Ceti, a roadmap on main or an open roadmap pull request; the nearest roadmaps by vocabulary (ExtractionOfGaussianFlagsPartII, SamplingFromExpandingNets and its Part II, ObstructionToMixing and its Part III) own other objects, and the Conventions separate the shared words.
- Policy: no pull-request number, process narrative, machine path, `lemma` or `set_option` in the README, the Lean file or the unit; every section has a locator by file and declaration name or by printed number and page; the pull request changes only this package's folder.
- Padding: the Lean file has one definition and one theorem; C03 is the only remark.
- Filed text: 17 sections compared; departures: none (3.10(a) and the curves of 4.13 are carried as corrected by F07 and F03 of the first design review, which I checked against that review; the addition filed at §12 for PolyaUrnsAndExchangeableSequences §1.2 is carried as its §1.6 with its status; the needs lines follow the filed citations to the ids of the suppliers' designs).

Source independence: 12 passages compared with 3 sources (8 of OAI26TSF, Theorem 1.1 of Cha06, 3 statements of OAI26lib), none shared beyond a section title of 7 words; largest share OAI26lib, 17 of 34 locators; contents compared with OAI26lib (a folder of files, no table of contents) and with OAI26TSF §13.2: independent, the comparisons with §§13.2.6–13.2.9 falling in several layers each.

Research link: The headlines are the formal form of Theorem 13.5 of OpenAI (2026), an input of that collection's proofs on zeros and ranks of elliptic L-functions and finiteness of Tate–Shafarevich groups; 4.13 is a Lindeberg replacement with conditional moments in the form of Chatterjee (2006). Rests on the README and on OAI26TSF and Cha06, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): the tests of published and of personal mathematics are met by it, the headlines being carried by github.com/openai/math (Main.lean `solver`, Second.lean `Fields.output`, Launch/Step.lean `pay`, read), unrefereed. Field: mathematics. No cited author matches the pull request's author. Fit: far above the pins, through six planned roadmaps.

## Not verifiable

- ExtractionOfGaussianFlagsPartV as a roadmap: it has no text (R01).
- The other 52 files of OAI26lib named in the locators: not in the sources cache; I fetched three and read four. The statuses "proved in the collection's Lean development" are carried as filed; nothing was built.
- The T2 routes: their steps are the library's and rest on sections of the supplier family that exist only as designs; I checked sizes, signs and the hypotheses each step passes on, not the steps.
- The heads of the packages of ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV and of the HyperfiniteLengthCategories family: I read their accepted designs on the board, not their latest heads.
- Elaboration: I ran no Lean. The supplier's file opens `MeasureTheory` at file level, so the added theorem's unqualified `Measure` and `Integrable` resolve after its namespace ends; I did not elaborate it.
- The section check cannot resolve citations of roadmaps that are neither on main nor in an open roadmap pull request, so its "0 findings" says nothing about the eight board-only suppliers.

## Source issues

- none

## For the human reviewers

- Sequencing: ExtractionOfGaussianFlagsPartV (board issue 42167) has only a filed text and a triage; this roadmap cites 17 of its sections 52 times and stands in the merge order without it. Whether to hold this package until Part V is packaged is yours.
- VerticalFluxReductionPartII and VerticalFluxReductionPartIII, named as consumers in the README, likewise exist on the board only as filed targets.
- Licence: OAI26TSF and OAI26lib are recorded as Apache-2.0 on the authors' repository, machine-written and unrefereed; I did not open the LICENSE file. The Lean statement of 2.5(f) is the real-number form of the library's `Notch.pay` (Launch/Step.lean), with other names and binders.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ca55bcbb25eab8fac3bd292767cf39f770974168", "job": "RT-ExtractionOfGaussianFlagsPartVI~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
