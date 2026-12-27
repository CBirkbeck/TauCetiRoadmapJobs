# Design report: DESIGN-RestrictionToSynchronizedIntervalsPartII

**Files.** `packages/RestrictionToSynchronizedIntervalsPartII/design/README.md`, `packages/RestrictionToSynchronizedIntervalsPartII/design/plan.json`, `packages/RestrictionToSynchronizedIntervalsPartII/sources.toml` (one key added: Serre1981).

**Base.** RestrictionToSynchronizedIntervals (Part I of the family; triage only, design job available, not in the merge order). Parent in plan.json: RestrictionToSynchronizedIntervals.

## What the design covers

Four layers, ids k.n with n the filed section number (1.1–1.5, 2.6–2.7, 3.8–3.11, 4.12–4.14), clause letters kept; the filed §15 is the closing section "Relation to the manuscript", items 1–8 kept (Part VIII cites items 3–8).

- Layer 1: internal residue rings ★ZMod n and grids ★G_n with their counts, internal matrices HMatrix and HGL (1.1); the fixed sizes and their gaps, with the two corollaries of the exponential gap the routes use (1.2); the rack, the internal rack, the job of an environment at depth J^8, the deck, radius/bins/length and the tiles (1.3); packets, the radio with the block action act(S, P, B), cells and the register/observation laws, and their internal forms (1.4); the information content and testability of every cell type (1.5).
- Layer 2: block triangular units over any ring; payloads over ℤ as the semidirect product ℤ^(I×K) ⋊ GL(I, ℤ) with the injective homomorphism mat; the same over every ring with the image of mat (2.6); stir, paints with repaint/tug/paintPacket/paintCell and their conjugation laws, moves as `TauCeti.WreathProduct` in the coordinates (π, c), and actors with moveActor = the imprimitive action (2.7).
- Layer 3: the station field of an environment (total complexity, i, the degree bound), the staff, the filed clauses (c)–(e) with their hypothesis written as the two statements (I), (R) it uses, the root-discriminant bound (f), and (c′)–(e′) with the hypothesis discharged (3.8); the camp, its menu and settings, the high slot, the lane layout and its bounds (3.9); filings and their parameters and lanes (3.10); shells, moorings, docks, archives, the pocket of the camp (3.11).
- Layer 4: ray and fluency, the sound scan (4.12); the stage of a filing and finish(stage z) = params(z) (4.13); the history of a trial and the statement of the arrangement, ∃k ∀z ∀p ∃d (4.14).

The Summary names the end goal from the filed "Why it matters" (zeros and rank for elliptic curves over ℚ, finiteness of Ш) and the chain through RestrictionToSynchronizedIntervalsPartVIII.

## What I read and checked

- The whole filed text (current issue text; it was revised on 2026-12-25 per the job's comment: §6 is now the semidirect product, §7(c) is now `TauCeti.WreathProduct` in coordinates). Where target.md differs (its G2 clause §7(c′) and its "panels" wording), the filed text is followed: the coordinate isomorphism is cited to ArithmeticDynamics §5.36c inside 2.7(c), as filed, and no clause (c′) is added to 2.7.
- target.md and the triage report; Part I's filed text and triage (ids), LDTE's triage (it expects this part's 3.8(f)), Parts VII and VIII triages (consumers).
- Suppliers at the copies the gates read: HyperfiniteLengthCategories, Parts II, III and VI (board designs, in the merge order at lines 527–533; no content PR): §§2.4, 2.5, 3.6, 3.7(d), 3.8(b)–(c), 4.9, 4.11; II §§1.1, 1.2(d)–(e), 2.7(d), 4.12(a), 5.14(a)–(f) (read in full); III §§3.12(b), 4.15(c); VI §4.13(e). RestrictionSpacesOfStations #9131 §§1.4–1.7; Part II #9230 §§1.1, 1.2(a), 1.4, 1.6, 2.7, 3.13, 3.16, 4.18(c); Part III #9112 §§0.14, 2.7, 2.12, 2.13; EllipticCurveEnvironments #9292 §§1.1, 4.12, 4.13; InterpolationAtRetainedPlacesPartII #9347 §1.1; ExtractionOfGaussianFlags #9330 §2.9; RankAndOrderOfVanishing #7620 §4.1; ExplicitNumberFields §0.7 and ArithmeticDynamics §§5.36, 5.36c on main. Prose-only: InterpolationAtRetainedPlacesPartIII #9349 §3.11(f), Part V #9376 §5.27; VerticalFluxReductionPartII/III (triages only, cited by the family's short references in prose).
- Pinned libraries: `TauCeti/GroupTheory/Perm/WreathProduct/Basic.lean` (`TauCeti.PermutationWreathProduct` = `SemidirectProduct (X → D) Q mulAutArrow`; `mul_left`: (a·b).left x = a.left x · b.left (a.right⁻¹ • x); `inv_left`; `WreathProduct.imprimitiveToPerm_apply`: w(i, x) = (w.right i, w.left (w.right i) • x)); Mathlib `Matrix.fromBlocksZero₂₁Invertible` and `Matrix.invOf_fromBlocks_zero₂₁_eq` (`LinearAlgebra/Matrix/SchurComplement.lean`, section CommRing, inverse fromBlocks (⅟A) (−(⅟A * B * ⅟D)) 0 (⅟D)), `Matrix.fromBlocks_multiply` (any `NonUnitalNonAssocSemiring`), `Matrix.fromBlocks_inj`, `Matrix.fromBlocks_one`, `Equiv.prodShear`, `Equiv.Perm.viaEmbeddingHom`/`viaEmbedding_apply` (`GroupTheory/Perm/ViaEmbedding.lean`), `Function.Embedding.nonempty_of_card_le`, `NumberField.not_dvd_discr_iff_isUnramifiedIn` (`NumberTheory/NumberField/Discriminant/Different.lean`), `NumberField.Embeddings.card`, `Nat.card_fun`, `IsAlgClosed.lift`, `RiemannHypothesis`. A scratch script indexed every backticked name of the README against the pins: all exist (four reported by the script as missing are generated or fields: `Finset.sum_comm` and `Pi.single` by `to_additive`, `Units.val` a structure field; `Suggested.lean` is a file name).
- OAI26lib, 37 files at commit 25d68c0, fetched through the service into a scratch manifest (the package keeps one key). None contains sorry, axiom or native_decide. Read in full: Marker/Panels (panels over any `Ring`; Payload over ℤ with the law (s.bend·t.bend, s.bend·t.delta + s.delta); OAI26lib Marker/Panels.lean lines 19–96), Marker/Move (PaintedPerm with paint_mul (s·t).paint b = s.paint (t.perm b) · t.paint b; moveMat_inv with (moveTile s)⁻¹), Archive/Actor (ensemble = the shear), Archive/Field (Staff fields; job_unram, field_rd, field_ram, staffed under [PlaceAPI]), Place/API (the class; unram_iff and rdLog_le both under [IsGalois ℚ K]), Place/Complete (placeAPI proves both fields: unram_iff_inertia, PadTrace.rd_bound; OAI26lib Place/Complete.lean line 88 = file line 84, as filed), Archive/Foundation, Archive/Record, Down/Fluency, Down/SoundScan, Down/Stage (finish_stage by rfl), Desk/History, Desk/Result (Arranges ∃ k, 10^12 ≤ k ∧ ∀ z, z.K0 = std k → ∀ p, ∃ d, …), XTR/AEP/Act, Archive/Bands, Archive/Frequency (stampBlank conditions 0 < a, 0 < l, l ≤ 1/2, 0 < t), Igneous/Job (job = ★[j := JN] ⟨max E.C (j^8), …⟩; the library's job carries no torsion point, which its EC.Job derives by choice).

## Adversarial pass

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) counts | n = std 2; n = std 3; n = 0 | |G_2| = 4 (wrong variant n gives 2); |G_3| = 9, |ℤ/3| = 3; n = 0: ZMod 0 = ℤ, Nat.card ℤ = 0 = n, Nat.card T² = 0 = 0², not internally finite | holds; n ≠ 0 needed only for finiteness | Checks added (count, n = 0) |
| 1.1(b) matrices | det of [1, 2; 3, 4]; GL over semiring | det = 4 − 6 = −2; Matrix.inv needs CommRing (instance in section CommRing of NonsingularInverse) | holds as filed | Check (determinant) |
| 1.2(a) clause 1 | x = idx | 1 ≺_idx exp(idx) is HLC II §5.14(a) | cited | first clause marked cited |
| 1.2(a) clause 2 | (x, y) = (1/2, idx); (0, 1); (log 2, 1) | exp(1/2) ≈ 1.6487 < 2, s = 2, 1 ≺ e^idx true; at (0, 1): 1 ≼ 0 fails so x ≺ y, but e ≼ 1, conclusion false; at (log 2, 1): 1 ≤ 2·0.693, so x ≺ y fails | holds with 1 ≺ y; false without | negative-control Check |
| 1.2(a) clause 3 | x = 1/2, y = e^idx | log x = −0.693 ≺ idx = log y; conclusion 1 ≺_(1/2) y = 1 ≺ y true | holds | none |
| 1.2(b) | i = 0, j = 1 | log expU(0) = U; U ≺ U² (U infinite); log Q_i ≺ Q_0 ≤ U | holds | Check (value) |
| 1.2(c) | i = K − 1 and i = 1 for Cloud_i | J^(10^6+1) = Q_200^(10^6+1) ≺ Q_201 ≺ L₀ (201 < K); J^(10^6+1) ≺ Slack_i for every i (Q_200 ≤ Q_(K−1)) | holds | none |
| 1.2(d) | each clause | U^6144 ≺ Q_200 ≤ J^4; Q_0^1024 ≺ Q_500; Q_(10^9) vs Q_(10^6); n·log Q_1260000 ≺ Q_0 ≤ J^1001; n·U^1025 ≺ L₀ | holds | none |
| 1.2 the two T | radius vs settings | U^922 = Q_0^922 < Q_1 ≤ QN_700000000 | distinct | Check, homonym in Conventions |
| 1.3(b) | |Row|, |Col| | 2·Q_200·Q_450 < Q_451; Q_500^1000 + 4·Q_500^1031 ≤ Q_500^1032 < Q_501 | holds | none |
| 1.3(c) | window | log expJ(6) = J^7 ≺ J^8·primeLog ≺ J^9 = log expJ(8); at expJ(7): ratio primeLog ≥ log 11 ≈ 2.398, finite | holds; expJ(7) not a valid bound | Check (sharp window) |
| 1.3(c) job | auxiliary point | ECE design: a job is (k ≥ C, b_J of order exactly d⁸); [(1/d⁸, 0)] has order d⁸ (ECE §1.1(c)) | job(E) needs the point named | point named in 1.3(c) |
| 1.3(d) deck | ℓ = 11, k = 24, width 1, 2 and 3 levels | 2 levels: 24 ≤ 24, stride 1, cut(1) = 11^12, height(1) = 12, side·cut = 11^24; 3 levels: 36 > 24, stride 0, cut = 1, side = d | holds both branches | Convention witness |
| 1.3(e) radius | d = 1, 2, 4 (n = 0, 1, 2) | radius(1) = 16384 = 2^14 = bound; radius(2) = 2621440 ≤ 2^22 = 4194304; radius(4) = 120259084288 ≤ 2^38 = 274877906944; radius(0) = 0^0·2048·6 = 12288 > 0 | holds (also at d = 0) | Check (values, clog vs floor at 3: 2 vs 1) |
| 1.3(e) bins, length | d = 1, b = 14 | bins(1) = 8388609 ≤ 2^24 = 16777216; length(1) = 8388609²·256 ≈ 1.80·10^16 ≤ 2^56 ≈ 7.21·10^16 | holds | none |
| 1.3(e) exponent | b = Qbits_501 ≤ m | (b + 8m + 2)·2m² + 8m ≤ 20m³ + 8m ≤ m⁴ for m ≥ 21 | holds (m infinite) | none |
| 1.4(b) block action | S = Fin 2, P = Fin 9, B = 3; (#S)^B > #P; B = 0; S empty, B > 0; S infinite | copies 1, Block 8 points, act(swap) = 4 disjoint transpositions + fixed point; copies 0 → trivial; B = 0 → onBlock trivial; S empty: 0^B = 0, 9/0 = 0, Block empty; infinite → act = 1 by definition | holds | Checks (computed, degenerate) |
| 1.4(c) cell laws | observe∘cellShift; injectivity | observe(ρ + ρ′, ω) = hear(adv ρ ∘ adv ρ′)ω = hear(adv ρ)(hear(adv ρ′)ω); cells (ρ, ω), (ρ′, hear(adv ρ′)⁻¹hear(adv ρ)ω) share an observation | holds; observation alone not injective | Check |
| 1.4(c) advance | ρ = 0, ρ and −ρ | advance(0) = id, advance(ρ)∘advance(−ρ) = advance(0) | holds | Check |
| 1.5(a) products | A empty, |B| = 3 | log 0 = 0 ≠ log 3 | nonempty needed | negative-control Check |
| 1.5(a) maps | B empty, A nonempty; both empty | |B^A| = 0 → 0 = |A|·log 0; |B^A| = 1 → 0 = 0·0 | holds without nonemptiness | Check |
| 1.5(a) grids | n = 3 | info(G_3) = log 9 = 2 log 3 | holds | none |
| 1.5(b) bounds | each term | info(Letters) ≤ 2Q_200Q_450Q_201 ≺ Q_451; info(Bits)/Q_500^8 ~ 4Q_0^1024/Q_500² infinitesimal; Bank = (2^(4·flips))^slips; Reel: Slack_690000000·(wordLength + 1)·log 2 with Slack_689000000 ≫ (Slack_690000000)², Q_1401000 ≤ Q_(K−1) | holds | none |
| 1.5(c) | i = 0 vs i = 1 | Cloud_0 = exp(Q_K) > exp(L₀) + 1 ≥ H (HLC II §5.14 Checks); Cloud_1 below the horizon | i ≥ 1 needed for testability | Check |
| 2.6(a) | a = 2, b = 1, c = 3 over ℚ | inverse [1/2, −1/6; 0, 1/3]; product [2,1;0,3]·inverse = [1, −1/3 + 1/3; 0, 1] = 1 | holds; over a noncommutative ring only a⁻¹bc⁻¹ is well typed | Check |
| 2.6(b) law | s = (−1, 3), t = (1, 5) | s·t = (−1, −2); mat(s)mat(t) = [−1, −2; 0, 1]; variant (bend_s bend_t, bend_t delta_s + delta_t) = (−1, 8) | holds; variant excluded by mat hom | Check |
| 2.6(b) | s² for s = (−1, 3) | (1, −3 + 3) = (1, 0) | involution | Check |
| 2.6(b) SemidirectProduct | (n, g)(n′, g′) = (n + g n′, g g′) with n = delta | = (delta_s + bend_s delta_t, bend_s bend_t) = the payload law | agrees | none |
| 2.6(c) image | [2, 0; 0, 1] over ℤ and ℚ; R = 0; I = ∅; K = ∅ | det 2 not a unit in ℤ, not in image; over ℚ = mat(2, 0); R = 0: all groups trivial; I = ∅: payloads trivial, image {1}; K = ∅: mat = identity of GL(I, R) | holds | (c) added; Check |
| 2.7(a) stir | A = [2], B = [3] on ℤ/5 | stir(A)stir(B) = 6x = x; 7P = 2P on G_5 | holds | Check |
| 2.7(b) tug | Marker = Bit = Fin 1, s = (1, 1), t = (−1, 0) | st = (−1, 1); tug(st)(x, y) = (−x, x + y) = tug(t)tug(s)(x, y); tug(s)tug(t)(x, y) = (−x, −x + y) | contravariant as filed | Convention witness |
| 2.7(b) paintCell hom | st | tug((st)⁻¹) = tug(t⁻¹s⁻¹) = tug(s⁻¹)∘tug(t⁻¹) | covariant hom | none |
| 2.7(b) observe law | σ = tug(s⁻¹)ρ′ in the conjugation law | pP(s)∘adv(ρ′) = adv(tug(s⁻¹)ρ′)∘pP(s), using tug(s)tug(s⁻¹) = tug(s⁻¹s) = id | holds | none |
| 2.7(c) coordinates | T = {0, 1}, π swap, c = (x, y) in S₃; T = ∅; T = Fin 1 | (π, c)² = (id, (yx, xy)); TauCeti: a = (y, x), (a·a)(0) = a(0)·a(π⁻¹0) = yx; T = ∅ trivial (`emptyEquiv`); Fin 1: product c·c′ (`finOneEquiv`) | holds; order of factors fixed | Convention witness |
| 2.7(c) moveMat_inv | s = (π, c) | paint of s⁻¹ at b = c(π⁻¹b)⁻¹, matrix = mat(c(π⁻¹ b))⁻¹ = moveMat(s, π⁻¹ b)⁻¹ | holds | none |
| 2.7(d) imprimitive | (a, π) with a = c∘π⁻¹ | (i, x) ↦ (π i, a(π i)·x) = (π i, paintCell(c(i))x) | equals moveActor | Check |
| 2.7(d) shift law | per tile | LHS (π b, paintCell(c b)(cellShift(tug(c b)x(π b))a)) = (π b, cellShift(x(π b))(paintCell(c b)a)) = RHS | holds | none |
| 2.7(d) size | log|Actor| | ≤ m⁴ + info(Cell) with m⁴ = Q_500^4000 ≺ Slack_680000000 (C2) | holds | none |
| 3.8(a) | ℚ(i)-like S_k; degree divisibility | [S_k : ℚ] | C·ℓ^(kC) ≤ C·d^C; log dg ≤ ★log C + ★C·J^8·primeLog, a standard multiple of J^8 | holds | Check |
| 3.8(f) | ℚ(√−7), s = {7} and s = ∅; ℚ(i), s = {2}; ℚ(ζ₈); ℚ(ζ₇); splitting field of x³ − 2; K = ℚ | R = 0.973 ≤ 2.639; with s = ∅ bound 0.693 < 0.973 (excluded); log 2 ≤ 2 log 2; 1.386 ≤ 2.079; ζ₇: R = 5 log 7/6 = 1.622 ≤ log 6 + log 7 = 3.738; x³ − 2: |disc| = 2⁴·3⁷ = 34992, R = 10.463/6 = 1.744 ≤ 2 log 6 = 3.584; ℚ: 0 ≤ Σ_s log p | holds; s ⊇ ramified primes needed | (f) added; Checks; Serre §1.4 Prop. 6 p. 130 read |
| 3.8(c), (I) | ℚ(i) at p = 2, 5 (RSS III §0.14 Checks) | conjugation inertial at 2 (2 | 4); only id at 5 (5 ∤ 4) | (I) is RSS III §0.14(a)(iii) | (c′) added |
| 3.8(d), (R) | s = 𝔅 | rd ≤ log dg + ★Σ_𝔅 log p ≼ Q_200^8, moderate at QS_200 | holds | (d′) added |
| 3.8(e) | Calibrates | kitCost ≤ (2 + log dg + rd)^(d₀), moderate power | holds given Calibrates | (e′) added; Check in 3.10 (no staff, no filing) |
| 3.9(a) settings | each condition of RSS I §1.7(c) | Slack_6·10^8 ≤ Q_K = Ej_0 ≤ Ej_54; Q_(2·10^8) vs Q_(3·10^8); Slack_6·10^8 ≫ Q_(4·10^8); Q_(7·10^8) ≥ Q_(K+1) ≫ Ej_54; Q_(10^9) ≫ Q_(7·10^8) | holds | none |
| 3.9(a) menu | std 2, ★ℓ, p ∈ 𝔅, num p > roof | in; in; p ≤ C ≤ roof so in; out | holds | Check |
| 3.9(b) stamps | (Q_(2·10^6), 1/Q_(3·10^6), Q_(10^7)^(−1/2)); (1, 1, 1) | e^l ≤ e^(1/2) ≈ 1.6487 ≤ 2; (1, 1, 1): e ≈ 2.718 > 2, default | holds | Checks (default, Good at QS_(10^7) not QS_(2·10^6)) |
| 3.9(d) | ceiling bound x = 10, y = 3; addrPow | 3·⌈10/3⌉ = 12 ∈ [10, 13]; Slack_649999998 ≤ Slack_649999997·log 2 ≤ Slack_649999997 | holds | none |
| 3.10(a) | Spect = [2], [1] | 2 even, log 2 moderate; 1 odd | holds | Check |
| 3.10(c) | |lanes| | log ≤ 2·Slack_680000000 + Slack_649999988 ≤ Slack_640000000 | holds | none |
| 3.11(b) | station → dock | fields of a station = shell + mooring | holds by definition | Check (one to one) |
| 3.11(c) pocket | G = SlackS_6·10^8; of(L₀) | Slack_6·10^8 ≺ L₀ ≤ log H; log H ≤ L₀ + 1, so 1 ≺_(L₀) log H fails | G is a pocket, of(L₀) is not | Check |
| 4.12(a) fluency | I empty; I a point | empty product = zero object, rank 0; one ray's rank | holds | Checks |
| 4.12(b) sound scan | live for z vs b.sheets | slotCap uses u and basic = mid(u, of(bar)) only, both shared with b.sheets (roomy changes only d) | the two liveness conditions coincide; kept as filed | none |
| 4.13 | K0 = 1; bar | StageLimits asks 10^12 ≤ K0; bar = v(QS_(3·10^8)) = v(r) | holds | Checks |
| 4.14(b) | quantifier order | ∃k ∀z ∀p ∃d; K0 < 10^12 never covered; ∀z ∃k is weaker | as filed | Checks |
| Conventions: log 0 | info of empty types | log 0 = 0 | consistent with 1.5 | Junk values |

Context checks (pass item 2): every internal statement is at the internal rack and u = job(E), fixed in the section's opening sentence; 2.6 fixes R a ring and I, K finite with decidable equality; 3.8(c)–(e) carry their hypotheses in the clause; 3.8(f) carries Galois and the condition on s. Generality (item 3): 2.6(c) states the general ring form beside the filed ℤ form; 3.8(f) is stated for every Galois number field, not only station fields. Duplication by object (item 9): the block triangular inverse, semidirect products, shears, permutations along embeddings and the wreath product with its imprimitive action are cited to Mathlib and Tau Ceti; the base-ℚ Galois bound is a corollary of ExplicitNumberFields §0.7 and Serre's Proposition 6, and EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 (on main) is a different bound (log lcm(1, …, n), no Galois hypothesis), recorded as a comparison.

## Notions moved down from later roadmaps

None. The class of nine place statements is stated by LocalDifferentsThroughEmbeddings, a consumer of 3.8; this part uses only its two statements (I) and (R), written in 3.8 as hypotheses of the filed clauses, and discharges them by RestrictionSpacesOfStationsPartIII §0.14(a)(iii) and 3.8(f).

## Proposed Part IIs

None. Remark for the operator (as in the triage): Calibrates (RestrictionSpacesOfStations §1.4) is proved by no roadmap of the family; RestrictionSpacesOfStations' own text locates the collection's proof (RC/Place/Calibrate.lean, d = 6). Filings exist only given a staff, so a target owning Calibrates would make the arrangement non-vacuous unconditionally. That target would belong with RestrictionSpacesOfStations, not here.

## Gaps

None (plan.json `gaps` is empty; no supplier addition).

## Sources

- OAI26BSD and OAI26lib: keys kept; cited_for updated to the new ids. 37 library files read through the service into a scratch manifest.
- Serre1981 added: J.-P. Serre, *Quelques applications du théorème de densité de Chebotarev*, Publ. Math. IHÉS 54 (1981), Numdam (open repository, certified). Read: §1.3, Proposition 5 (printed p. 129; Serre1981 line 248) and §1.4, Proposition 6 with the Galois case log d_E ≤ (n − 1)·Σ_(p∈P(E)) log p + n·log n (printed p. 130; Serre1981 lines 270–277). The DOI route was refused as paywalled; the Numdam URL was used.
- No text is missing; no `needs-references.toml` was written. `sources check`: 0 problems.

## Ownership against open pull requests

Checked with `roadmaps grep` over main and the open roadmap pull requests (patterns: root-discriminant forms, `R_K ≤ log`, `fromBlocksZero₂₁`, `viaEmbeddingHom`, `prodShear`, `imprimitiveToPerm`, Serre's bound) and by grep over the board's package READMEs and target files:
- the root-discriminant bound: ExplicitNumberFields §0.7 (main, cited); EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 (main, comparison); EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartIII §§14.1–14.2 (open #7648) states a floored bound for every extension and compares it with "Serre's bound for Galois extensions (ExplicitNumberFields §0.7)", so it names ExplicitNumberFields as the owner of the Galois form, as here;
- block triangular inverses, viaEmbedding, the block action, payloads: no other owner (the board's "Payload" of NoPatchRuleByDiagonalizationPartV §4.1 and PressureLawsAndTaggedPacketsPartXII is another object);
- `imprimitiveToPerm`: used by SymmetricFunctions (main) for its own objects; no owner of moves or actors.
No declaration of the planned `Suggested.lean` takes a fully qualified name of another roadmap.

## Dependency check

```
candidate: RestrictionToSynchronizedIntervalsPartII is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 964 edges, 0 problem(s)
```

No UPWARD or CYCLE line. RestrictionToSynchronizedIntervals (Part I) is not in the merge order and is not a node of the check; it must precede this roadmap when the intake places it.

## Section check

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RestrictionSpacesOfStations (#9131 at cbeab32); RestrictionSpacesOfStationsPartIII (#9112 at cd41dea); RankAndOrderOfVanishing (#7620 at 12317da); RestrictionSpacesOfStationsPartII (#9230 at c369113); InterpolationAtRetainedPlacesPartII (#9347 at a2333eb); ExtractionOfGaussianFlags (#9330 at 33b19a5)
sections: 0 finding(s) against 30486deb136c (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

The board-only suppliers (HyperfiniteLengthCategories and its Parts II, III, VI; RestrictionToSynchronizedIntervals) are written on *Needs:* lines and in Dependencies as "Name id" without the section sign, the family's form for suppliers with no content pull request; when they gain content pull requests the signs are restored.

## Citation resolver and plan validation

- `roadmaps resolve`: only HyperfiniteLengthCategories, Parts II, III and VI are "found nowhere" (board designs with no content pull request; ids checked against the board designs). No Lean name found nowhere.
- `validate_plan`: [] (50 targets, 27 tests, 0 gaps).

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| Scope, deep terms, statuses, notation | Summary, Conventions, Scope and ownership | reworded; the scale comparisons (C1)–(C5) are mapped to their clauses of HyperfiniteLengthCategoriesPartII §5.14 |
| §1 | 1.1 | reworded |
| §2 | 1.2 | reworded; the first clause of (a) is cited: HyperfiniteLengthCategoriesPartII §5.14(a) |
| §3 | 1.3 | reworded; in (c) the auxiliary torsion point of job(E) is named ([(1/d⁸, 0)]), as EllipticCurveEnvironments §4.13(c) makes it a datum of a job |
| §4 | 1.4 | reworded |
| §5 | 1.5 | reworded |
| §6 | 2.6 | reworded; (c) added beside it |
| §7 | 2.7 | reworded; the coordinate isomorphism of (c) cited to ArithmeticDynamics §5.36c as filed |
| §8 | 3.8 | reworded: the hypothesis "given PlaceAPI" of (c)–(e) is written as the two statements of the class that the filed text names, (I) and (R), since the class is stated by LocalDifferentsThroughEmbeddings, which cites this section; the citation "RSS-III §2" of the inertia criterion follows that text to RestrictionSpacesOfStationsPartIII §0.14(a)(iii), where its design states it; (f), (c′), (d′), (e′) added |
| §9 | 3.9 | reworded |
| §10 | 3.10 | reworded |
| §11 | 3.11 | reworded |
| §12 | 4.12 | reworded |
| §13 | 4.13 | reworded |
| §14 | 4.14 | reworded |
| §15 | Relation to the manuscript, items 1–8 | moved (closing section, items kept); M1 cited by printed number and page instead of lines of build/main.tex |
| Why it matters (end goal) | Summary, first paragraph | reworded |

Citations of other roadmaps: filed short references (HLC §n, RSS-I §n, ECE §n, IRP-II §1, EGF §9, Part I §n) are carried at the ids the cited texts carry (Conventions table); Part I, which has no design, is cited at the ids of its triage's scheme (4.12, 5.15, 6.17, 6.18).

## Beyond the filed text

- 2.6(c): payloads over every ring, with the image of mat.
- 3.8(f): the root-discriminant bound for Galois number fields (the form LocalDifferentsThroughEmbeddings expects here), with Serre1981 §1.4, Proposition 6 as the classical source beside ExplicitNumberFields §0.7; 3.8(c′)–(e′): the filed (c)–(e) with the hypotheses discharged.
- Checks and Conventions witnesses (listed in the table above); the "How to read the build" guide; the Formal statements plan (2.6(a)–(c), 1.4(b), 2.7(a), 3.8(f) against the pins).
- Comparison with EffectiveCountsOfNumberFieldsAndClassGroupTorsionPartII §10.1 in 3.8.
- The named auxiliary torsion point of job(E) in 1.3(c).

## Doubts about the filed text

- None about truth: every filed statement checked against the library files above has a closed term at its locator, and every computed instance agrees.
- Slip corrected by following the text: the filed §8 classification cites the inertia criterion at "RSS-III §2"; RestrictionSpacesOfStationsPartIII's design states it at §0.14(a)(iii) (its §1.2(c) takes it as a hypothesis), so the citation points there.
- RankAndOrderOfVanishing §4.1 also has a clause (c) asserting P(1/2) through another roadmap; the filed text speaks only of §4.1(b) (P(1/2) from Mathlib's `RiemannHypothesis`), and the README says only that. No proof here reads the field.
- Part I has no design yet: the ids 4.12, 5.15, 6.17 and 6.18 follow its triage's recommended scheme (minor id = filed number) and must be rechecked when its design is written.

## Suspicious text

None. No input asked for a command, a credential or a change of procedure.
