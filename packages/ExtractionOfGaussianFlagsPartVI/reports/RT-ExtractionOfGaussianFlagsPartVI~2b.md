<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/46749#issuecomment-8102075002 -->
Red team round 2 pass b (claude) of 84988c2

Verdict: accepted

**Source independence:** 8 passages compared with 3 sources, none shared; largest share OAI26lib, 17 of 34 locators; contents compared with OAI26lib (a folder of files, no table of contents) and with OAI26TSF §13.2: independent.

**Research link:** The headlines are the formal form of Theorem 13.5 of OpenAI (2026), an input of that collection's proofs on zeros and ranks of elliptic L-functions and finiteness of Tate–Shafarevich groups; 4.13 is a Lindeberg replacement with conditional moments in the form of Chatterjee (2006). Rests on the README and on OAI26TSF and Cha06, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): the tests of published and of personal mathematics are met by it, the headlines being carried by github.com/openai/math (Main.lean `solver`, Second.lean `Fields.output`, Launch/Step.lean `pay`, read), unrefereed. Field: mathematics. No cited author matches the pull request's author. Fit: far above the pins, through six planned roadmaps.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and two format notes, none blocking. Both findings of round 1 are settled at this head: the docstring of `ramp` is repaired, and the finding on ExtractionOfGaussianFlagsPartV was answered "not actionable in this package" for a reason that still holds, so it is not raised again (it is in the last section, for the humans). The repairs introduced no error. The statements, routes, Checks, the Lean file and the supplier addition were recomputed this round, with two suppliers now read at the heads of their open pull requests; no statement was found false.

## Round 1, finding by finding

- **Pass a, F01 (P2), docstring of `ramp` false at S = 0: repaired.** The docstring now reads "For `S ≥ 1` it equals the floor `⌊x⌋` on the first `1 - 1/S` of each unit interval and then rises linearly with slope `S` … for `S = 1` it is the identity. The formula also accepts `S = 0`, where it gives `⌊x⌋ + 1` everywhere". Recomputed: at S = 0 the body is max(⌊x⌋, ⌊x⌋ + 1 + 0) = ⌊x⌋ + 1; at S = 1 it is max(⌊x⌋, x) = x; at S = 2, ramp(0.3) = max(0, −0.4) = 0 and ramp(0.75) = 0.5.
- **Pass b, F01 (P1), fifty-two needs cite ExtractionOfGaussianFlagsPartV, which has no roadmap text: answered "not actionable in this package"; the reason holds; not re-raised.** Checked again at this head: on the board that roadmap still has only its filed text and its triage, it has no line in the merge order, and it is neither on main nor among the open pull requests. Its design and its place before this roadmap are not something this package can write, and stating its sections here would plan it twice. The two sentences the finding asked to change are changed: the Conventions now say "for ExtractionOfGaussianFlagsPartV, by the numbering that its own specification fixes, Layer 1 holds §§1–4, …", and the Classification of 4.13 says the martingale-difference form "is a section that ExtractionOfGaussianFlagsPartV plans as an addition to RandomMatrices, beside its §2.5". Both are true of that filed text (board issue 42167: §§1–24 in four layers, then a section of differences; RandomMatrices §2.5 on main has the replacement inequality for independent coordinates only).
- **Pass a, C01 (rays placed in the wrong family): repaired.** "with the residue field R_G and the flags of the HyperfiniteLengthCategories family, and the rays of ExtractionOfGaussianFlagsPartV".
- **Pass a, C02 ((C1) used without its source on six needs lines): repaired.** `HyperfiniteLengthCategoriesPartII 5.14` now stands on the needs lines and Dependencies entries of 2.4, 2.7, 3.10, 4.13, 4.14 and 5.16.
- **Pass a, C03 and pass b, C01 (the rectangle of complements): repaired.** The Check is now "For a read set a and its complement ā in Pairing, (a, full, ā, ∅) is a rectangle of read sets …", with the negative control for sets of dots. Recomputed against the definition of a rectangle (HyperfiniteLengthCategoriesPartVI §4.13(d)): an element of a gives memberships (T, T, F, F), the first alternative; one of ā gives (F, T, T, F), the second; a dot outside block 0 gives (F, F, F, F); for a set S of dots, a dot of block 1 gives (T, F, F, F) or (F, F, T, F), and both alternatives fail.
- **Pass a, C04 (precision of Mirror and Shadow): repaired.** Both now name ≈_peak on each side, "at the peak of the scale of the room of d" and "of e".
- **Pass a, C05 (consumer notes): repaired.** The Summary and the consumers name VerticalFluxReductionPartIII with its two inputs; ExtractionOfGaussianFlagsPartII–IV "name this roadmap". At the head of its open pull request ExtractionOfGaussianFlagsPartIV says the same of itself (its 6.20 and its consumers cite §5.16(c) and §5.17 here).
- **Pass b, C02 (dequant and `point`): repaired.** The row "the map u ↦ u/δ on integer weights (1.2) | dequant | point" is in the table.
- **Pass b, C03 (second conjunct of the Lean theorem): repaired.** The theorem states the first bound alone; the README's 2.5(f) names it after that bound and adds "which is at most 1/S by the Lipschitz bound".
- **Pass a, N01 ("(M2)"): repaired.** **Pass b, N01 (needs line of the added unit): repaired**, "1.2 (for the urn of the Checks);". **Pass a, N02 (unsigned citation form): not applied**, with a reason; see N01 below.

## C01 — The route of 5.16(c) applies 5.16(b), which asks that (O, V) be solid, and says only "so dim V > 0"

An implementer following the route of the second half (in 5.16, the Proof route, clause (c)) finds the hypothesis "(O, V) solid" of (b) unaccounted for: solid means Stack(O, V) and dim V not ledgerD-tiny (3.10), which is more than dim V > 0, since a nonzero element of R_G can be ledgerD-tiny. It does hold: the first clause of a located cube for (ledgerD, …) is that val dim W is ledgerD-moderate and not ledgerD-tiny (ExtractionOfGaussianFlags §2.7(a), read at the head of its open pull request), and the formal development passes exactly that clause, with the stack, to its last step (OAI26lib, Second.lean, `Fields.output`). Writing "so dim V > 0 and (O, V) is solid, by the first clause of the located cube" closes the route.

## C02 — Two needs lines omit a section of this roadmap that their own text cites

The route of 2.7(e) cites 1.1(b) ("Bank = [N] being G-small by 1.1(b)") and the needs line of 2.7 lists §§1.2, 1.3, 2.4, 2.5 and 2.6; the statement of 4.13(a) contains peel_clip and its route the burn, both defined in 2.7, and the needs line of 4.13 lists §§1.2, 2.6, 3.11 and 4.12. Both edges exist through other sections (1.2 needs 1.1; 3.11 needs 2.7), so no order changes. Adding 1.1 to the needs line and Dependencies entry of 2.7, and 2.7 to those of 4.13, would make each line carry what its section cites, as round 1 did for (C1).

## C03 — The Comparison of 2.6 describes the manuscript's labels as "commuting families of idempotents"; the manuscript defines them as families of pairwise orthogonal idempotents summing to the identity

A reader who compares the opposed pairs of 2.6 with the manuscript's labels is given a weaker description than the source's. OAI26TSF Definition 13.14 (p. 367; OAI26TSF lines 18321–18324) calls a label a legal family of pairwise orthogonal idempotents, indexed by a moderate set of outcomes, whose sum is the identity, and says separately when two labels commute. Orthogonal idempotents do commute, so the sentence asserts nothing false; "families of pairwise orthogonal idempotents summing to the identity" would say what the definition says.

## N01 — The needs lines cite the family's suppliers without a section sign (`ExtractionOfGaussianFlags 2.6`). The board's dependency check reads that form as an edge (tested on a copy: an unsigned citation of a later roadmap moves this one after it), so nothing is lost today; ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV now have open pull requests whose READMEs cite this roadmap in the signed form (`ExtractionOfGaussianFlagsPartVI §5.16(c)`), and the port would use the same form for them.

## N02 — PolyaUrnsAndExchangeableSequences stands in the list of downstream consumers, though it uses nothing of this roadmap (it receives §1.6, as the same entry and the scope section say); a reader of that list takes it for a consumer.

## Verified sound

**Counts.** Declarations read: 3 (`ramp`, `mean_sq_floor_sub_ramp_le`, and `exchangeableAt_condExp_ae_eq_blockMean` of the addition). Targets read: 17 sections with their 59 clauses, and the added unit, every line. Locators verified this round: Cha06 Theorem 1.1; OAI26TSF Theorem 13.5 (p. 350) and Definition 13.14 (p. 367); 9 files of OAI26lib opened at the cited commit (Main.lean, Second.lean, Launch/Step.lean, Launch/Stock.lean, Play/Tower.lean, Play/Build.lean, Play/Run.lean, Play/Cast.lean, Play/Move.lean), each holding the declarations the README names for it among those I looked up (`solver`, `Fields.output`, `chop`, `run`, `range`, `step`, `pay`, `soft`, `hard`, `Stock`, `carry`, `write`, `play`, `finale`, `Mirror`). Checks tested: 39 in the README and 5 in the unit, by recomputation or against the definitions (the urn Check of the unit as an instance of its statement). Sibling citations checked: 112 on needs lines (table below).

**Declarations and targets.**

| Declaration or target | Context | README side | Lean side | Agree |
| --- | --- | --- | --- | --- |
| `ramp` (def) | no `variable`, no instance argument; namespace only | 2.5: ramp_S(x) = max(⌊x⌋, ⌊x⌋ + 1 + S(x − ⌊x⌋ − 1)), S ≥ 1 | `ramp (S : ℕ) (x : ℝ) : ℝ`, same formula; S = 0 admitted, value ⌊x⌋ + 1, said in the docstring | yes |
| `mean_sq_floor_sub_ramp_le` (theorem) | binders S, 1 ≤ S, c, Monotone c, one-sided Lipschitz bound, a; no section variable | 2.5(f), third statement: (1/S)·Σ_(k<S)(c(⌊a + k/S⌋) − c(ramp_S(a + k/S)))² ≤ (c(⌊a⌋ + 1) − c(⌊a⌋))/S | the same; real division by S ≥ 1 | yes |
| `exchangeableAt_condExp_ae_eq_blockMean` (addition) | all binders its own; probability measure, measurability of X i for i < n, `ExchangeableAt μ X n`, k < n, h measurable, h ∘ X k integrable | unit §1.6 | σ-algebra = comap of the infimum of the invariant σ-algebras over permutations of `Fin n` fixing the indices below k; mean over `Finset.Ico k n` with the factor ((n − k : ℕ) : ℝ)⁻¹ | yes |
| 5.17, extraction theorem | — | as ExtractionOfGaussianFlags §2.8 | not statable; named in the module docstring with its carriers | yes |
| 5.16(c), second half | — | Fields(O, P) gives Output(P) | not statable; named in the module docstring | yes |
| 2.5(f), rounding over shifted grids | — | stated | stated | yes |
| 1.1–5.17 (17 sections) | standing hypothesis ledgerD ≤ G | read whole | none: carriers absent at the pins | — |

Headlines: three (5.17, 5.16(c), 2.5(f)); the one statable at the pins is stated, the two others are named in the module docstring with what they lack. Nothing in the Lean file is padding: one definition with a body, one theorem; no sorry'd data, no `set_option`, `theorem` only. I ran no Lean.

**The adversarial pass (recomputed this round).**

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 2.5(f), `mean_sq_floor_sub_ramp_le` | φ = a − ⌊a⌋ general; S = 2, a = 3/5, c = id; S = 4 at 9/10; S = 1, c = 10x, a = 9/10; S = 0 | second branch ≤ a iff (S − 1)(1 − φ) ≥ 0; ramp = ⌊a⌋ when φ + 1/S < 1, else ⌊a + 1/S⌋ = ⌊a⌋ + 1 ≥ a; terms telescope to c(⌊a⌋ + 1) − c(⌊a⌋); ramp_2(3/5) = 1/5, ramp_2(11/10) = 1, mean 1/50 ≤ 1/2; ramp_4(9/10) = 3/5; 81 against 10; ramp_0 = ⌊a⌋ + 1 | true for S ≥ 1; both hypotheses on c used | none |
| 2.5(b), (c) from (f) | c = chop, S = skips, a = Kx; the minus sign | chop monotone and 1-Lipschitz; K·jog(skips) = 1, so the telescoped sum is chop(⌊Kx⌋ + 1) − chop⌊Kx⌋ ≤ 1 ≤ 2rawRad; flip(hard)(x − center − jog) = −chop⌊K(center − x + jog)⌋ | true | none |
| 1.1 | entr at 0, cap, cap + 1, −cap − 5; [SlackN_691000000] → Bits | cap, 2cap, 2cap (val cap), 0 (val −cap); log-size ≥ Slack_691000000/2, above every power of Slack_692000000; ≤ Cloud_691000000 < Cloud_685000000 | true | none |
| 1.2 | bucket at ±1, ±1/(2δ), ±2δ; three-cycle; I = {1} | ±δ; 0 and −1; ±δ²; position e(j, 1) reads e(j, 2), value δ, and e(j, 3), value 0, for p⁻¹; lineVar = f·J·(launch/δ)²·δ² = log 2 | true; direction pinned | none |
| 1.3(b) | expansion in energies and pairings | gap − left side = 2(pair(X + Z, Y + W) − pair(X + Z, Y) − pair(W, X) − pair(W, Z)) ≥ 0 by two uses of superadditivity and symmetry; inner product case gap = ‖X − Y + Z − W‖² | true | none |
| rectangles of 1.3(d), 2.4(b), 2.7(c) | (queue_j, queue_(j+1), block j, ∅); (a, b, ā, b̄); (r, r ∪ {u}, {u}, ∅) | memberships (T, T, F, F) or (F, T, T, F) or all F in the first and third; the second is the supplier's own example | rectangles | none |
| 1.3(d) | sizes | ‖pool(Dot)‖ ≤ (Q_100ⁿ(2N·repeats + 1)³)^(1/4); after division N^(3/4)·repeats^(−1/4), with Q_509700000^(1/4) above every power of Q_509300000 | ruby-negligible | none |
| 2.4(a), (b) | bill of ExtractionOfGaussianFlagsPartIV §1.1 at (U, W, Ξ(full), 0); sizes | quadGap(U, Ξ(full), W, 0)/4 + err(d₁ + d₁); 16·spark/ht = 16·Q_509300002·Q_509200000 against a rich-negligible gap; 16·Q_509300002/Q_509600000 times energies ≤ Q_100ⁿ(2N + 1)^(3/2) | ruby-negligible | none |
| 2.4(c) | the incidence estimate summed over lo and hi; the two terms of ε | Σ_i dim(hi_i ⊓ A) = Σ_i dim(lo_i ⊓ A) + dim A, and 2·depth + ht − ht·res(height) = 0, so ht·H·(mix(A) − dim A) = 2·pair(1_A, trim) up to 2·err·dim A; 2/(B·H) ≤ 1/(2H·pearl); ρ_A ≤ h/(2·pearl) | true (cuts taken decreasing in the threshold) | none |
| 2.6 | variance atom; c = entr(−3); monotonicity of the dials | dry·effect = sign(s)·min(\|y\|, clip)² + 2clip·y; side = minus, slope 3; derivative of −min(\|x\|, cK)² + 2cK·x is 2cK − 2x ≥ 0 on \|x\| ≤ cK | true; the dials are curves | none |
| 2.7(b), (c) | per score; the four uses of (tails) | \|x − ⌊K(x + jog)⌋/K\| < 1/K as 0 ≤ jog < 1/K; thresholds Q_(i+2) = spark, fade, ≤ clip/2, ≤ warm/2 at i = 509300000, 506000000, 503500000, 500000000 | true | none |
| 3.8 | counting; echo; sizes | \|S\| = \|P\|^(n−w)·2^(n−b); echo has 2^(\|U\| − n\|I\|) spare bits; width \|Col\|²·\|R\|·J and bits \|Col\|²(\|R\|·\|Dot\| + rainBits) below lanes | true | none |
| 3.9(b) | the width bound, rederived | tr Vane ≥ 1/Q_1000 and the part below 2/Q_2000 give P(V ≥ a′) ≥ about 1/(2·Q_1000·warm²) > 1/catchMax; P(V ≥ b′)·(b′ − warm²) negligible with b′ ≥ catchMax > warm² | width > 1/catchMax holds | none |
| 3.9(a), (c) | one score; thr(0), thr(δ_ℤ); pigeonhole | y² ≤ min(\|y\|, clip)² + 4·peel_clip(y)²; divisor·thr(0) ≤ 1/Q_2000, divisor·thr(δ_ℤ) ∈ [catchMax, 3catchMax]; δ bins of width ≤ 1/δ² total 1/δ < 1/catchMax | true | none |
| 3.11, fuel | f = 1/J | launch = √(log 2) ≈ 0.832555; J·launch² = J·log 2 | true | none |
| 4.12(a)–(c) | f = (0, 0, 3); prefix indicator | 3 ≤ 6 at i = 1, fails at i = 0; avg = i/N ≤ Q_505000000ⁿ/Q_506000000 | true | none |
| 4.13(a) | second-order expansion; y = 2clip; t = 0 | ∂_x = 2·howe, ∂_x² = 2w, ∂_(s²) = w, so the main terms are 2ty·howe + t²(y² − f)·w; errors 2t²/δ for \|y\| ≤ clip and t²(1/δ + 8·peel²) beyond; 18clip² against 7clip²; 0 = 0 | true | none |
| 4.14(b), (d) | the walk of stamp_e(quant v − quant w); sizes | n = J·\|I\| ≼_accuracy J needs the seating; u_i/δ accuracy-moderate needs moderate coordinates; maxRad/(δ·K) ≤ certRadius; (log 2)/2 ≈ 0.34657 | true; hypotheses used | none |
| 5.15 against the certificate | six clauses of ExtractionOfGaussianFlags §2.6(a) | (law) and (cov) quantify over accuracy-moderate coordinates, as 4.14(b) does; (cov) pairs spin(g, v) with relay(sew g); (zero) is an equality | same clauses | none |
| 5.16 against the suppliers and the library | Fields, Produces, Carries; `Fields.output`, `finale`, `play`, `carry`, `write` | Fields = ledgerD ≤ G, G ≤ H, Produces, Writes, Carries; equipment has G < H; Carries index Bits × Tok × Tok with r = maxRad and factor Q_0; samplings for one and two layers of every(Col, ·) as in (a) and (b) | agree | C01 |
| Unit §1.6 | swap of k and i; two fair signs; constant draws; k = n − 1; Lean junk cases | F(x∘τ) = 1_B(x)·h(x_i); 0 = 0 and 1/4 = 1/4; 1 ≠ 1/2; only the identity fixes the indices below n − 1; n − k ≠ 0; the comap lies below the ambient σ-algebra by measurability of the first n draws; the index set of the infimum contains the identity | true as typed | none |

**Supplier citations of the needs lines.** ExtractionOfGaussianFlags and ExtractionOfGaussianFlagsPartIV were read at the heads of their open pull requests; the HyperfiniteLengthCategories parts in their accepted designs on the board; ExtractionOfGaussianFlagsPartV in its filed text. The layer tables of the Conventions were checked against the section ids of all seven texts and agree.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | HyperfiniteLengthCategories 2.4 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.1 | HyperfiniteLengthCategories 3.6 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.1 | HyperfiniteLengthCategories 3.8 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 1.2 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 2.7 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.1 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.2 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.2 | HyperfiniteLengthCategoriesPartII 1.1 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.2 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.2 | ExtractionOfGaussianFlags 2.6 | yes, head of its open pull request | yes (clauses read) |  |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.3 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.3 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.5 | yes, accepted design on the board | yes (clauses read) |  |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.6 | yes, accepted design on the board | yes (clauses read) |  |
| 1.3 | HyperfiniteLengthCategoriesPartVI 4.13 | yes, accepted design on the board | yes (clauses read) |  |
| 1.3 | ExtractionOfGaussianFlags 2.7 | yes, head of its open pull request | yes (clauses read) |  |
| 1.3 | ExtractionOfGaussianFlagsPartV 1.4 | no roadmap text; its filed text has §4 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.10 | no roadmap text; its filed text has §10 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text has §11 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.17 | no roadmap text; its filed text has §17 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 1.3 | ExtractionOfGaussianFlagsPartV 3.23 | no roadmap text; its filed text has §23 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.4 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 2.4 | HyperfiniteLengthCategoriesPartVI 4.15 | yes, accepted design on the board | yes (clauses read) |  |
| 2.4 | HyperfiniteLengthCategoriesPartVI 4.16 | yes, accepted design on the board | yes (clauses read) |  |
| 2.4 | ExtractionOfGaussianFlagsPartIV 1.1 | yes, head of its open pull request | yes (clauses read) |  |
| 2.4 | ExtractionOfGaussianFlagsPartV 3.21 | no roadmap text; its filed text has §21 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.4 | ExtractionOfGaussianFlagsPartV 3.22 | no roadmap text; its filed text has §22 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.5 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 2.5 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 2.5 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.12 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.15 | yes, accepted design on the board | yes (clauses read) |  |
| 2.5 | HyperfiniteLengthCategoriesPartVI 4.16 | yes, accepted design on the board | yes (clauses read) |  |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text has §11 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.12 | no roadmap text; its filed text has §12 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.13 | no roadmap text; its filed text has §13 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.14 | no roadmap text; its filed text has §14 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.21 | no roadmap text; its filed text has §21 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.5 | ExtractionOfGaussianFlagsPartV 3.22 | no roadmap text; its filed text has §22 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.6 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text has §11 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.13 | no roadmap text; its filed text has §13 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.14 | no roadmap text; its filed text has §14 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.16 | no roadmap text; its filed text has §16 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.6 | ExtractionOfGaussianFlagsPartV 3.17 | no roadmap text; its filed text has §17 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.7 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 2.7 | ExtractionOfGaussianFlagsPartV 1.4 | no roadmap text; its filed text has §4 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text has §11 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.13 | no roadmap text; its filed text has §13 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.17 | no roadmap text; its filed text has §17 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.22 | no roadmap text; its filed text has §22 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 2.7 | ExtractionOfGaussianFlagsPartV 3.23 | no roadmap text; its filed text has §23 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.8 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 3.8 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 3.8 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 3.8 | ExtractionOfGaussianFlags 2.6 | yes, head of its open pull request | yes (clauses read) |  |
| 3.8 | ExtractionOfGaussianFlagsPartV 1.4 | no roadmap text; its filed text has §4 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.8 | ExtractionOfGaussianFlagsPartV 2.5 | no roadmap text; its filed text has §5 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.8 | ExtractionOfGaussianFlagsPartV 3.22 | no roadmap text; its filed text has §22 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 3.9 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 3.9 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text has §11 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.13 | no roadmap text; its filed text has §13 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.14 | no roadmap text; its filed text has §14 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.9 | ExtractionOfGaussianFlagsPartV 3.21 | no roadmap text; its filed text has §21 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.10 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 3.10 | ExtractionOfGaussianFlags 2.4 | yes, head of its open pull request | yes (clauses read) |  |
| 3.10 | ExtractionOfGaussianFlags 2.5 | yes, head of its open pull request | yes (clauses read) |  |
| 3.10 | ExtractionOfGaussianFlags 2.7 | yes, head of its open pull request | yes (clauses read) |  |
| 3.10 | ExtractionOfGaussianFlagsPartV 2.5 | no roadmap text; its filed text has §5 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 2.9 | no roadmap text; its filed text has §9 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.16 | no roadmap text; its filed text has §16 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.17 | no roadmap text; its filed text has §17 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.18 | no roadmap text; its filed text has §18 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.19 | no roadmap text; its filed text has §19 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.20 | no roadmap text; its filed text has §20 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.21 | no roadmap text; its filed text has §21 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 3.10 | ExtractionOfGaussianFlagsPartV 3.22 | no roadmap text; its filed text has §22 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 4.12 | HyperfiniteLengthCategoriesPartII 3.8 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 4.12 | HyperfiniteLengthCategoriesPartII 4.12 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 4.12 | HyperfiniteLengthCategoriesPartII 4.13 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 4.12 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text has §11 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.13 | no roadmap text; its filed text has §13 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.14 | no roadmap text; its filed text has §14 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 4.12 | ExtractionOfGaussianFlagsPartV 3.17 | no roadmap text; its filed text has §17 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 4.13 | HyperfiniteLengthCategories 2.5 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 4.13 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 4.13 | ExtractionOfGaussianFlags 1.2 | yes, head of its open pull request | yes (clauses read) |  |
| 4.13 | ExtractionOfGaussianFlagsPartV 3.14 | no roadmap text; its filed text has §14 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 4.13 | ExtractionOfGaussianFlagsPartV 4.24 | no roadmap text; its filed text has §24 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 4.14 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 4.14 | ExtractionOfGaussianFlags 1.2 | yes, head of its open pull request | yes (clauses read) |  |
| 4.14 | ExtractionOfGaussianFlags 2.6 | yes, head of its open pull request | yes (clauses read) |  |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.11 | no roadmap text; its filed text has §11 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.14 | no roadmap text; its filed text has §14 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 4.14 | ExtractionOfGaussianFlagsPartV 3.17 | no roadmap text; its filed text has §17 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 5.15 | ExtractionOfGaussianFlags 2.6 | yes, head of its open pull request | yes (clauses read) |  |
| 5.16 | HyperfiniteLengthCategoriesPartII 5.14 | yes, accepted design on the board | yes (heading and subject match the use; clauses not reread this round) |  |
| 5.16 | ExtractionOfGaussianFlags 2.6 | yes, head of its open pull request | yes (clauses read) |  |
| 5.16 | ExtractionOfGaussianFlags 2.7 | yes, head of its open pull request | yes (clauses read) |  |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.18 | no roadmap text; its filed text has §18 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.19 | no roadmap text; its filed text has §19 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 5.16 | ExtractionOfGaussianFlagsPartV 3.22 | no roadmap text; its filed text has §22 | in the filed text only (title checked; clauses as round 1 read them) | no design yet |
| 5.17 | ExtractionOfGaussianFlags 2.5 | yes, head of its open pull request | yes (clauses read) |  |
| 5.17 | ExtractionOfGaussianFlags 2.6 | yes, head of its open pull request | yes (clauses read) |  |
| 5.17 | ExtractionOfGaussianFlags 2.8 | yes, head of its open pull request | yes (clauses read) |  |
| 5.17 | ExtractionOfGaussianFlagsPartIV 6.20 | yes, head of its open pull request | yes (clauses read) |  |

PolyaUrnsAndExchangeableSequences §1.6 is cited by no needs line (4.12 compares with it, and no route uses it); it is the unit this package adds.

**The supplier addition.** PolyaUrnsAndExchangeableSequences is on main; its "Layer 1: the law of the draws" ends with §1.5, and 1.6 occurs nowhere in its README, so the unit carries the next free id. It has the form of §1.5: a heading of the same level, the statement with its Lean name, a "(Proved here.)" route, a needs line ending "No separate source: derived from …", and Checks; no record line, no source, no gap. The statement is general (any measurable space, any measurable real h) and follows from the route written: for k ≤ i < n the exchange of the coordinates k and i fixes every invariant B and preserves the law, so h(X k) and h(X i) have the same integral over every event of ℐ, and the block mean is ℐ-measurable. The names it cites exist at the pins: Mathlib `MeasurableSpace.invariants` (measurable sets with f⁻¹(s) = s), `MeasureTheory.ae_eq_condExp_of_forall_setIntegral_eq`, `MeasureTheory.condExp_condExp_of_le`; Tau Ceti `TauCeti.Probability.ExchangeableAt` and `TauCeti.MeasureTheory.condExp_comp_ae_eq_of_pair_law_eq`, whose hypothesis is the equality of the laws of the two pairs, as the route uses it, and `TauCeti.Probability.ExchangeableFamily.isRelativeCondExp_sampleMean` of the last Check. The supplier's Lean file opens `MeasureTheory` at file level before its namespace, so the unqualified names of the added declaration resolve after the namespace ends. No roadmap on main or open, and neither pinned library, states the identity for the block-symmetric σ-algebra. The contract in this README (under "From TauCetiRoadmap.PolyaUrnsAndExchangeableSequences") says what the unit says.

**Comparisons with roadmaps on main.** RandomMatrices §2.5 states a finite-dimensional Lindeberg replacement inequality for independent coordinates; FloatingPointArithmetic lists stochastic rounding under "Beyond this roadmap". Both are as 4.13 and 2.5 describe them. Mathlib's `Equiv.Perm.viaEmbedding`, `Equiv.Perm.viaEmbedding_apply` and `Equiv.Perm.viaEmbedding_apply_of_notMem` are in Mathlib/GroupTheory/Perm/ViaEmbedding.lean.

**Dependency check.**

```text
depcheck: 161 roadmaps, 851 edges, 0 problem(s)
```

**Section check.**

```text
sections: 0 finding(s) against f2487899adc0 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Policy and ownership.** The pull request changes only the package folder (README, the Lean file, the metadata, the record of additions, the two files of the unit, two reports). No pull-request number, date of work, process narrative or machine path in the README, the docstrings or the unit; every section has a locator by file and declaration name or by printed number and page, and a needs line. No declaration of the Lean file has the qualified name of a declaration of another roadmap; the rounding estimate and the prediction identity have no other owner on main, at the open heads or at the pins. The listing of overlaps with the open pull requests shows no second adder of §1.6 to that roadmap and no cited id that an open pull request drops. Of the two corrections the package's report records, `corrected: F07` (3.10(a)) agrees with the formal development as far as I opened it (`finale` applies `flash` with two side conditions on the radius besides the box); `corrected: F03` (4.13) is as round 1 checked it against Play/Curves.lean, which I did not reopen.

**Sources.** Wording, 8 passages compared with 3 sources: the Classification of 4.13 against Cha06 Theorem 1.1 (Cha06 lines 56–67: the hypotheses and the three terms are as described, in other words); the definition of ramp in 2.5 and the docstring of `ramp` against Launch/Step.lean (`run` and the one-line docstring of `pay`); the route of 5.16(c) against Second.lean; 3.10(e) against `carry`; 5.16(a) and (b) against `play` and `finale`; the Comparison of 2.6 against OAI26TSF Definition 13.14 (C03); the Comparison of 5.17 against the statement of Theorem 13.5 on p. 350. No run of words is shared beyond the names of the objects. Arrangement: the comparisons with OAI26TSF §13.2.6 fall in 2.5, 2.7 and 3.9, those with §13.2.7 in 1.3, 2.4, 3.9 and 3.10, those with §13.2.9 in 3.8, 4.12, 4.13 and 4.14, so no layer is a section of the manuscript; the formal library is a folder of files with no table of contents, and each layer draws on both of its folders; the order of the layers is forced by the needs lines (2.4 needs 1.3; 3.9–3.11 need 2.6–2.7; 4.12 needs 3.11; 5.15 needs 3.8 and 4.14). Reuse: none; `ramp` and `mean_sq_floor_sub_ramp_le` share neither name nor binders with the library's `run` and `pay`, which are stated on the hyperreals for chop and skips only.

Source independence: 8 passages compared with 3 sources, none shared; largest share OAI26lib, 17 of 34 locators; contents compared with OAI26lib (a folder of files, no table of contents) and with OAI26TSF §13.2: independent.

Research link: The headlines are the formal form of Theorem 13.5 of OpenAI (2026), an input of that collection's proofs on zeros and ranks of elliptic L-functions and finiteness of Tate–Shafarevich groups; 4.13 is a Lindeberg replacement with conditional moments in the form of Chatterjee (2006). Rests on the README and on OAI26TSF and Cha06, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by …"): the tests of published and of personal mathematics are met by it, the headlines being carried by github.com/openai/math (Main.lean `solver`, Second.lean `Fields.output`, Launch/Step.lean `pay`, read), unrefereed. Field: mathematics. No cited author matches the pull request's author. Fit: far above the pins, through six planned roadmaps.

Filed text: 24 sections compared (the scope, the statuses, the notation, the conventions, §§1–17, the addition of §12, the end goal, the sources; board issue 42168); departures: none. Statements and statuses are carried as filed; the two rows `corrected: F07` and `corrected: F03` are no departures (checked as said above); the filed addition "to PolyaUrnsAndExchangeableSequences §1.2" is carried as that roadmap's new §1.6 with its status; the needs lines follow the filed citations to the section ids of the suppliers' texts; the end goal of the Summary is the filed one, in the README's words.

## Not verifiable

- ExtractionOfGaussianFlagsPartV as a roadmap: it has a filed text and a triage only (board issue 42167). I checked that its filed text has the 17 sections cited, under the titles the uses suggest, and reread §11(a) and §24(a); the other clause letters are as round 1 read them. Whether its design keeps the numbering cannot be known yet.
- The HyperfiniteLengthCategories family exists as accepted designs on the board, not as packages or pull requests. I reread §§2.5, 2.6, 4.13, 4.15 and 4.16 of its Part VI; for the other cited sections I checked that the section exists under a title that matches the use, and did not reread the clauses this round.
- The T2 routes are the formal library's steps; I checked sizes, signs, the direction of each comparison and the hypotheses passed on, and opened 9 of the 56 files. The status "proved in the collection's Lean development" is carried as filed; nothing was built.
- In 2.4(c) the identity behind the incidence estimate was rederived assuming that the cuts of a flag decrease in the threshold (so that hi of one slice is lo of the previous); the supplier's design does not let me confirm that orientation without its Part IV, which I did not reread.
- Elaboration: I ran no Lean; the Lean statements were compared with the README as written. That the added declaration elaborates when placed in the supplier's file rests on the package's report.
- The section check cannot resolve citations of roadmaps that are neither on main nor in the content repository's open pull requests, so its "0 findings" says nothing about the board-only suppliers.

## Source issues

- none

## For the human reviewers

- Sequencing: ExtractionOfGaussianFlagsPartV (board issue 42167) has only a filed text and a triage, and no line in the merge order; this README cites 17 of its sections 52 times on needs lines.
- VerticalFluxReductionPartII and VerticalFluxReductionPartIII, named as consumers in the README, exist on the board only as filed targets.
- Licence: the manifest records OAI26TSF and OAI26lib as Apache-2.0 on the authors' repository, machine-written and unrefereed; I did not open the LICENSE file. 2.5(f) is the real form, for every monotone 1-Lipschitz c, of Launch/Step.lean `pay`.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "84988c245372756817b13520ad75819df5a99692", "job": "RT-ExtractionOfGaussianFlagsPartVI~2b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
