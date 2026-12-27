<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47398#issuecomment-8111775752 -->
Review (claude) of f27ff92

Verdict: accepted

**Source independence:** 28 passages compared with 3 sources (16 section statements with their declarations, 7 manuscript comparisons, 5 further passages: the Conventions on leakage and on links, the routes of 1.2(d), 3.9(c) and 5.16), none shared; largest share OAI26lib, 16 of 23 locator groups; contents compared with the file structure of OAI26lib's EllipticRank folder: independent.

**Research link:** the README's Summary places the guard theorem and radix synchronization in the formal proofs (OpenAI, 2026, OAI26lib) of the location of zeros and the rank formula for elliptic curves over ℚ and of finiteness of Tate–Shafarevich groups, through RestrictionToSynchronizedIntervalsPartVIII; this rests on the README and on the declarations `play`, `Attuned.radix` and `probe_eq`, which I read.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance and fit: the four headlines and every central notion are declarations of openai/math (lean/OAI/NumberTheory/EllipticRank, commit 25d68c0), unrefereed. The field is mathematics: a calculus of internal length categories serving arithmetic of elliptic curves and abelian varieties.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted. Both findings of the previous round are repaired in `packages/RestrictionToSynchronizedIntervalsPartIV/design/plan.json`, and a fresh reading of all fifteen sampled sections against the formal library, the suppliers and the filed text found no statement that is false, unsupported or changed from what was filed. There are no findings, one small correction and one format note, neither blocking.

## C01 — Plus slots are used for station parameters, while the supplier defines them for plain plates

A reader who follows the citation in 1.1(a) (line 91) or 3.9(d) (line 345) finds a notion with a different carrier. Both clauses begin "For station parameters" and cite RestrictionSpacesOfStationsPartII §5.19(a), which, at the head of its open pull request, opens "For plain plates z, a slot s is a *plus slot* if s.t ≤ loft, 1/s.a ≤ bar² and s.b ≤ slotCap". Nothing false follows: loft and slotCap are built from the scales of the parameters (RestrictionSpacesOfStationsPartII §1.1) and bar is a setting (RestrictionSpacesOfStations §1.7(c)), and the library states the condition on the parameters alone (OAI26lib, ER/Dense/Echo.lean, `Live.offstage` and `Extra.ports`, with `z : Params`; ER/Dense/Bench.lean, `Params.Extra.inner`).

One clause in 1.1(a) would close the gap, for example "the plus-slot condition of RestrictionSpacesOfStationsPartII §5.19(a) involves the station parameters only, and is read for them here".

## N01 — Two renamed objects are missing from the dictionary of library names

The Conventions (line 82) list the library's name for each object this roadmap renames, but not for the node type and the mesh points of 3.9: Nodes(N) is the library's `Bench.Row` and tick is `Bench.step` (OAI26lib, ER/Dense/Bench.lean), as the Locator of 3.9 shows. Adding "Nodes(N) Row, tick step" to that sentence would complete it.

## Earlier findings, one by one

Both findings of round 2 concerned the plan only.

| Earlier finding | Repaired passage | Outcome |
| --- | --- | --- |
| F01 (P2): plan target 3.7(d) lacked the four width hypotheses | Plan target 3.7 now reads "(d) for widths x, x', y and y', x <~_G x', y <~_G y' give MM(s, x, y, A) <= MM(s, x', y', A), and x ~_G x', y ~_G y' give equality", with the hypothesis entry "x, y widths for (c) and (e); x, x', y, y' widths for (d)". This is the README's 3.7(d) (line 285) and OAI26lib ER/Rebase/MM.lean `MM_width_le`, `MM_width`, which take `hx hx' hy hy' : z.Width _` (OAI26lib MM.lean lines 75–89). | Repaired |
| F02 (P2): plan target 4.11 called every factor of the guard index nonempty | Plan target 4.11 now reads "Ports, paddles and Nodes(N) are nonempty, and [k] is nonempty when k > 0". OAI26lib ER/Dense/Rig.lean has exactly three `Nonempty` instances (Rig.lean lines 28–31), and `play` takes its element of `HFin k` from `rig.pos` (lines 93–94). | Repaired |

The repair also restored two hypotheses of the same kind: the plus slot in the second sentence of plan target 1.1(a) (`matinee` and `session` take `hs : z.Extra s`, Echo.lean lines 31–35), and the scale v(g) in the conclusion of plan target 3.8(a) (`log_close`, `inv_close` conclude `=ₐ[g.v]`, Peer.lean lines 18–29). I compared every other plan statement and hypothesis list with its README section (1.2, 1.3, 2.4, 2.4(a′), 2.4(c′), 2.5, 2.6, 3.8(a′), 3.9, 3.10, 4.12, 4.13, 4.14, 5.15, 5.16) and found no further hypothesis lost in the condensation. The README is unchanged since round 2.

## Verified sound

### Sources: the sampled targets

All fifteen sampled targets, and 2.4's primed clauses, were read in full against OAI26lib at commit 25d68c0 (lean/OAI/NumberTheory/EllipticRank). No locator is flagged by the author as unverified.

| Targets | File and declarations opened | Hypotheses checked against the README |
| --- | --- | --- |
| 1.1 | Dense/Echo.lean: `Live.offstage`, `Extra.ports` (on `Params`); `matinee`, `session` (marquee, `Extra s`); `jingle`, `voice`, `legal_jingle`, `legal_voice`; `listen` | `listen` asks `Pages`, a plus slot and the cues, not fullness: as 1.1(c). |
| 1.2 | Echo.lean: `Hear`, `listen_br` (Full, Live), `Hear.low` (PlusPage, plus slot, width x ≤ ports), `Hear.shift` (no PlusPage), `noise`, `Hear.step` (Live, width x) | Each clause (a)–(d) carries exactly these. |
| 1.3 | Echo.lean: `Hear.ev` (target ⌊x⌋₊ + 1, `nat_step`), `Hear.ver` (`OK A`, `d.Mod (ht A)`, width μ_s + ht A) | As stated. |
| 2.4 | Dense/Ribbon.lean: `Calm` … `CalmReel.wind` (all 24 names of the Locator) | `half₁` is a(i mod 2^j + 2^j) − a(i mod 2^j); `split` asks `Beat (j+1)`; `unpack` uses `Function.invFun`; `CalmReel.wind` asks x + logSize i + 1/n + 1/n ≤ y. |
| 2.5 | Dense/Harp.lean: `scansion` (Live, `G.Mod n`), `phrase` (`G.Mod (samples k)`, `Beat (j+1)`, gate stable, calm, `d.Mod x`), `toll` (difference in ℝˢ), `toll_mod` (j ≤ k), `toll_step` | As stated. |
| 2.6 | Harp.lean: `stable_ok` (`Polar.Ready G k`, Fit, Live, Full, Hear, gates for j < k; `OkB`, `d.Mod (htB A)`), `stable_br` (`CheapB`) | As stated; both under `Pages` and `PlusPage`. |
| 3.7 | Rebase/MM.lean: `mem_MM`, `mem_ev_ker` (any plates); `MM_zero`, `ht_MM_zero`, `ev_view`, `MM_width_le`, `MM_width`, `MM_slot` (Pages, Live) | Widths as in (c)–(e); t ≤ s, μ_s =ₐ μ_t at v(G), CheapB in (e). |
| 3.8 | Rebase/Peer.lean: `log_close`, `inv_close`, `Peer`, `Peer.ell`, `.mu`, `.nu`, `.self`, `.meet`, `Plates.MM_peer` | `Peer` has the six fields of 3.8(b); `MM_peer` is for plates plain or not. |
| 3.9 | Dense/Bench.lean: `Axis` = HFin(n² + 1), `Row`, `step`, `round` (0 < n, 0 ≤ x ≤ n), `shape`, `chair`, `shaped`, `log`, `inside` (1 ≺ n at v(G), `s.Mod G`, res μ ≠ 0), `Params.Extra.inner` | As stated. |
| 3.10 | Bench.lean: `inner_res`, `Tuned`, `tune` | Branch clause of `Tuned` is under `Live s →`. |
| 4.11 | Dense/Rig.lean: `Selector`, `Guards`, three `Nonempty` instances, `Rig` (pos, dial, fit, big), `branchChoice`, `pick`, `select`, `alarm` (under `Pages`), `Attuned` | Tags 0–3 as in 4.11(c). |
| 4.12 | Rig.lean: `play` (rig, height zero, every guard) | As stated. |
| 4.13 | Rig.lean: `spread_mass` (Pages only), `Full.strut` (no page), `Attuned.radix` (eight fields of `RadixSync`) | As stated. |
| 4.14 | Dense/Sleeve.lean: `cuff`, `Load`, `closeUp`, `issueCols`, `tube`, `cuff_width`, `close_bij`, `tube_surj`, `packed`, `reach_ht`, `pocket`, `probe_eq`, `spread_bot`, `probe_zero` | `G.Small Quota` and `Pages`; no `PlusPage`. |
| 5.15 | Dense/Trim.lean: `log_nmod`, `polar`, `runner` (`g.Pocket`, g ≤ G), `depth_bound`, `windup`, `notch_span` (0 < W), `guardTrim` (four moderate counts) | As stated. |
| 5.16 | ScaleOracle.lean: `step`, `slow` (private), `log_horizon`, `log2_horizon`, `log3_horizon`, `slack_precision`, `low_slack` (0 < j), `cloud_thin` | As stated. |

The manuscript comparisons: OAI26TSF Theorem 17.15 is on printed p. 467 (OAI26TSF line 23332), Definition 17.16 and Theorem 17.17 on p. 472 (lines 23569, 23584), Definition 18.1 on p. 476 (line 23792), Definition 18.9 on p. 489 (line 24496), and the proof of Theorem 18.10 says that B0 is infinite on p. 490 (line 24530). OAI26BSD Definition 3.62 is on p. 85 (line 4166), with the formula |AU| − |U ∩ AU| of item 6.

### Adversarial pass

Standard numbers below test the displayed arithmetic only; the station's parameters are infinite.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 1.1(a) live ⊂ plus; port margin | bands (1, 2) and (1/bar, 2/bar), thickness 1; loft = 3, 1/2 | First: 1/a = 1 ≤ slotCap. Second: 1/a = bar > slotCap (1 ≺ bar at v(d)), bar ≤ bar², b = 2/bar ≤ slotCap, b ≤ 2a. Margin loft² + 2 − (loft + 1) = 7 and 3/4. | Strict inclusion; margin > 0 | none |
| 1.1(b)–(c) jingle, listening | i = 0; U = ⊥ | base⁰ = 1, so jingle(0) = vx(1, ports, 1); with U = ⊥ both sides of f(R_ports) ≤ R_(μ_s) are ⊥. | Low digit first | none |
| 1.2(d) step law | lines S ≠ P in a plane | D(S ⊔ P, P) = 2 − 1 = 1 = D(S, P) = 1 − 0; mirror dim V − dim(U ⊓ V) gives 0 and 1. HyperfiniteLengthCategoriesPartIII §2.8(b): D(U ⊔ V, W) = D(U, V ⊔ W) + D(V, W) at V = W = P gives D(U, P) + 0. | Identity used holds for D, fails for its mirror | none |
| 1.3(a) | x = 0, 5/2; leakages (0, 1, 0, 1), n = 3 | ⌊x⌋ + 1 = 1, 3. Mean value: 3·(s_i − s_(i+1)) ≤ s_0 − s_3 = −1 holds at i = 0 and i = 2 (−3 ≤ −1), fails at i = 1 (3 > −1); the step law makes the left side ≥ 0, so s_3 ≤ 0. | Sign of RestrictionToSynchronizedIntervalsPartIII §1.7(a) at F = −spill is right | none |
| 1.3(b) | ht A = 1/2 | Pass(μ, μ, A) asks μ + 1/2 ≲ μ, false; Pass(μ, μ + 1/2, A) asks μ + 1/2 ≲ μ + 1/2. | Enlarged width needed | none |
| 2.4 bits, split | f(σ) = 5; a beating at 2, j = 1, labels 6 and 5; a(i) = i | Bits of 5 at j = 0..3: 5 mod 2 = 1 ≥ 1, 5 mod 4 = 1 < 2, 5 mod 8 = 5 ≥ 4, 5 mod 16 = 5 < 8, so 1, 0, 1, 0. At 6: a(0) + (a(2) − a(0)) = a(2) = a(6). At 5: a(1) = a(5). For a(i) = i: 0 + 2 = 2 ≠ 6. | Beat at j + 1 needed | none |
| 2.4(a′) centrality | 2 × 2 matrices; zero ring | E₁₂E₂₁ = E₁₁ ≠ E₂₂ = E₂₁E₁₂; values 0, 1 commute with both. Zero ring: both sides 0. | No commutativity needed | none |
| 2.4(c′) | Γ empty; f(σ) = f(τ) = 0 | Γ empty: read_f(a) = A for every a, but a(0) is no value of A. Equal labels: a(f σ) = a(f τ) while A_σ ≠ A_τ. | Both hypotheses needed | none |
| 2.5(c) allowances | k = 3; k = j = 0; i = 0 | x + 3/4, x + 1/2, x + 1/4, x. At k = j = 0: al(x, 0, 1) = x − 1, step asks 2/n ≤ 1; truncated subtraction would ask 2/n ≤ 0. | Difference in ℝˢ, as `toll` | none |
| 2.5(a), (b) | i = 0, 1; bit ≡ 1, bit ≡ 0; k = 1 | scalar 0 and id; map = child at 1, resp. at 0; samples(1) = 8. | Fork members in the order (a, b, z) of RestrictionToSynchronizedIntervalsPartIII §3.12 | none |
| 2.6 | k = 2; ℚ(i), A = vert(scalar(1/2)) | Allowances h, h + 1/3, h + 2/3. price(scalar(1/2)) = (log 2)/n (RestrictionSpacesOfStationsPartIII §1.1, Checks); 2·A = vert(1), height 0 ≤ (log 2)/n + 1/n. | (b) reaches A, (a) does not | none |
| 3.7(b) | A = 0; y = μ_s | Equation 0 = ev(s, y)(view a₂): v(x) × kernel zone; height 0 + height(kernel zone); at y = μ_s the kernel is ⊥, zone den, height 0. | Kernel in the second factor | none |
| 3.7(d) | x = x′, y = y′; all four equal to H | Differences 0: masks equal. H is not moderate at d, so not a width, although H ≈_G H. | Width hypotheses are not implied; README and plan now both state them | none (repaired) |
| 3.8(a), (a′) | x = ε, y = 2ε tiny; route with 1/x ≤ sᶜ | log y − log x = log 2; 1/x − 1/y = 1/(2ε). Route: \|x − y\| ≤ s^(−c−1) ≤ s^(−c)/2 ≤ x/2 as s ≥ 2, so 1/y ≤ 2sᶜ ≤ s^(c+1). | Moderate reciprocal needed; route sound | none |
| 3.8(b) meet | bands (1, 2), (1 + ε, 2); bands (1, 1 + ε), (1 + 2ε, 1 + 3ε) | Meet (1 + ε, 2), 2 ≤ 2(1 + ε). Second pair: max a = 1 + 2ε > 1 + ε = min b; μ = log(1 + ε) tiny. | 1 ≼ μ_s at v(G) needed | none |
| 3.9(a), (c) | N = 10: x = 0.37, x = 10; bands (1.05, 2.1), (1, 1.95); band (1, 1 + 1/(2N)) | ⌊3.7⌋ = 3, ⌈3.7⌉ = 4; ⌊100⌋ = 100 = N². (1.1, 2.1): 2.1 ≤ 2.2; (1.0, 2.1): 2.1 > 2.0. (1.0, 1.9) ⊂ (1, 1.95). Last band shorter than the spacing 1/N; μ ≤ 1/(2N) tiny. | Inward rounding; residue 0 excluded | none |
| 3.10 | res μ_s = 0; res μ_t < res μ_s | dim X(s) = unit·0 = 0, so ⊥ = ⊤. Surjection of dimension unit·res μ_s onto unit·res μ_t has kernel of dimension unit·(res μ_s − res μ_t) > 0. | Equal residues needed | none |
| 4.11 | depth 2, k = 3, N = 1, ports 11; k = 0 | 4·24·3·8·121 = 278 784; at k = 0 the product is 0. | Count right; [k] empty at k = 0 | none (repaired) |
| 4.12 | U = ⊥, V(1); the dial at k = 0 | Both kept by every endomorphism, zones of height 0, every reach ⊥ resp. ⊤. logUnit(n)·W ≥ 2 > 2⁰. | Extreme cuts attuned; k ≥ 1 | none |
| 4.13 | U = ⊥, V(1) | mass 0 = dim ⊥; dim Z = res W·unit, mass = unit·res 1 = unit. | Dimension clause of RadixSync | none |
| 4.14 | loft 3, μ_s = log 2; f = 0; U = ⊥ | ports = ⌈9⌉ + 2 = 11, cuff = 11 − 0.6931 = 10.3069. emitCols at f = 0 is (u, v) ↦ ev(s, c.y)v (RestrictionSpacesOfStationsPartIII §2.8: ev(s, y)v − Σ br(s, c_i)(ev(s, x)u_i)); kernel (V(c.x)^Quota × ker ev) × ⊥, of height 0 + height(kernel zone) + 0 by RestrictionSpacesOfStations §5.19(a) for products and powers. | Sign and probe at zero agree | none |
| 5.15(b) | \|L\| = 3, dg = 2; dg = 4; n = 10, E = 3 | depth ⌊log₂ 6⌋ = 2, 1.386 ≤ 1.792. 4 ≤ 2², 4 > 2¹. ⌊10/0.6931⌋ = 14, 42 ≤ 64, log 60 = 4.094 ≤ 6·0.6931 = 4.159; at k = 5, 3.466 < 4.094. | Bounds right | none |
| 5.16 | y = 10, x = 5e¹⁰; j = 0; Cloud_1 against precision | log x = 11.61 ∈ [5, 20]. Slack_0 = Q_K, log Slack_0 = Qbits_K·log 2 against log precision = l/log log l: ratio ≥ log log l/C, infinite. log Cloud_1 = 2^⌊Qbits_K/idx⌋ against log precision ≤ C·Qbits_K. | j > 0 needed; thin only against the ceiling | none |

### Suppliers and pinned declarations

Each cited section was opened where the roadmap is now: RestrictionSpacesOfStations, its Parts II and III, InterpolationAtRetainedPlacesPartII and PartIII and ExtractionOfGaussianFlags at the heads of their open pull requests; HyperfiniteLengthCategories and its Parts II, III and V and VerticalFluxReduction as board designs (`packages/<Name>/design/README.md`); RestrictionToSynchronizedIntervals and its Part III as accepted board designs on the board's main branch. What I confirmed, by the section that carries it:

- RestrictionToSynchronizedIntervalsPartIII: §1.7(a) (some i < n with n·(F(i + 1) − F(i)) ≤ F(n) − F(0)) and §1.7(d); §2.11 (b_k = 100(k + 1), w_k, shots, steps, readiness); §3.12 (forks (a, b, z), samples(k) = 4k + 4, the descent); §3.13(a); §4.15(a)–(b), (d); §5.16 (marquee with roomy, the table clause, spread); §5.17(a)–(c) (cursor(1) = base, the two Pass rules, link, enter∘vx); §5.18(a)–(d) (reach, parcel, full cuts with length and splice, ports = ⌈loft²⌉ + 2, rows, cues, notches, the dial with logUnit(n)·W ≤ 2^k).
- RestrictionToSynchronizedIntervals §4.12(a): pocket scales, 1 ≺ log H at v(G).
- RestrictionSpacesOfStations: §1.5 (Galois, Gal nonempty), §1.6 (slots, Mod_g, 0 < ℓ < 1), §1.7(c), §3.13(b), §5.19(a) (products and Π) and (c).
- RestrictionSpacesOfStationsPartII: §1.1(b)–(c), §1.2(b)–(c), §1.3(a), §1.4, §2.7, §3.8 clauses (2), (4), (5), (9), §3.9 clauses (1), (3)–(9), (13), §3.13 (MM with ev(s, y)v = br(s, A)(ev(s, x)u)), §3.16(a), §5.19(a).
- RestrictionSpacesOfStationsPartIII: §1.1(a)–(b) and its Check on ℚ(i), §1.3(a), (c), §1.4(a)–(b), §1.5(b), (d), §2.7, §2.8, §2.9(a)–(c), (e), §2.10 (Sync (1)–(6), RadixSync).
- HyperfiniteLengthCategories §§2.5, 3.6, 4.9, 4.11; PartII §1.1(a) (the four relations at s_g), §1.2(d), §2.6(b), §2.7(d), §5.14(a), (c), (d) (Qbits_i = 2^(idx^(i+1)), L = exp(c·log Q_K), Slackbits_i = ⌊Qbits_K/idx^i⌋, Slack_0 = Q_K, Cloud_i = exp(Slack_i)); PartIII §§2.5, 2.8(a)–(b), 3.9(a)–(d), 3.12(b), 3.13(a), 3.14(b), 4.16(d); PartV §1.1(c) (precision, ceiling, low, thin).
- VerticalFluxReduction §1.1(a)–(b); InterpolationAtRetainedPlacesPartII §1.9; InterpolationAtRetainedPlacesPartIII §1.1 (and §5.25(c), the Guard of the table of homonyms); ExtractionOfGaussianFlags §1.1(a).

The concordance of short references in the Conventions maps onto the suppliers' heading ids as they stand. No gap, no "must provide" contract, no planned addition (the plan's `gaps` is empty).

Mathlib at the pin 9a422c5: `Function.invFun` and `Function.leftInverse_invFun` (Mathlib/Logic/Function/Basic.lean); `Nat.floor_le`, `Nat.lt_floor_add_one`, `Nat.le_ceil`, `Nat.ceil_lt_add_one` (Mathlib/Algebra/Order/Floor/Semiring.lean); `Real.log_nonneg`, `Real.log_le_sub_one_of_pos`, `Real.log_le_self` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean); `NumberField.Embeddings.card` (Mathlib/NumberTheory/NumberField/InfinitePlace/Embeddings.lean); `IsGalois.card_aut_eq_finrank` (Mathlib/FieldTheory/Galois/Basic.lean); `Nat.pow_log_le_self` (Mathlib/Data/Nat/Log.lean); `Fintype.equivFin` (Mathlib/Data/Fintype/EquivFin.lean). Lean core at the pinned toolchain v4.37.0-rc1: `Nat.mod_mod`, `Nat.mod_mod_of_dvd`, `Nat.testBit_eq_decide_div_mod_eq`. All exist with the hypotheses the README uses.

### Duplication and ownership

Searches of main and of the open roadmap pull requests for attuned cuts, the guard menu, slot meshes and the evaluation leakage return nothing; "radix-synchronised" occurs only in RestrictionSpacesOfStationsPartIII §2.10, which defines it and is cited; the "peers" of two unrelated open roadmaps are other objects. Neither pinned library has internal types, plates, slots or cuts. This is not a second copy of a roadmap on main; no open pull request changes it or drops an id it cites.

Overlap check: read RestrictionSpacesOfStationsPartIII, InterpolationAtRetainedPlacesPartIV, RestrictionSpacesOfStationsPartII, InterpolationAtRetainedPlacesPartIII, InterpolationAtRetainedPlacesPartV (the lists for main and for results are empty); MM, plus slots and the pages are owned by RestrictionSpacesOfStationsPartII, Sync, RadixSync, quotes, carts and costCart by RestrictionSpacesOfStationsPartIII, integer tables by InterpolationAtRetainedPlacesPartIII, and this roadmap cites each; nothing else shared.

### Supplier order

The dependency check:

```text
candidate: RestrictionToSynchronizedIntervalsPartIV is not in the merge order yet; checked as if placed after InterpolationAtRetainedPlacesPartIII (the intake inserts it when its design is accepted)
depcheck: 169 roadmaps, 961 edges, 0 problem(s)
```

Against the merge order of the board's main branch, which lists RestrictionToSynchronizedIntervals and its Part III, the roadmap is placed after RestrictionToSynchronizedIntervalsPartIII, again with 0 problems. No UPWARD or CYCLE line.

The section check reports no CYCLE, HELD, NO-NEEDS or UNSECTIONED line and 73 lines of the form `UNRESOLVED: … <Roadmap> §<id>: no roadmap has that name`, all for seven suppliers that are board designs:

| Supplier | Lines | README line: sections |
| --- | --- | --- |
| HyperfiniteLengthCategories | 10 | 102: §4.9, §4.11; 154, 200, 322, 353, 532: §2.5; 418: §3.6, §4.9, §4.11 |
| HyperfiniteLengthCategoriesPartII | 15 | 102, 322, 557: §1.1; 154, 229, 322, 353, 378, 532, 557: §1.2; 296, 353: §2.6; 532: §2.7; 532, 557: §5.14 |
| HyperfiniteLengthCategoriesPartIII | 16 | 102: §4.16; 132: §2.8, §3.9, §3.14; 154: §3.9; 251, 378: §3.9, §3.13, §3.14; 296: §2.5, §3.9, §3.13; 492: §3.12, §3.13 |
| HyperfiniteLengthCategoriesPartV | 1 | 557: §1.1 |
| VerticalFluxReduction | 1 | 229: §1.1 |
| RestrictionToSynchronizedIntervals | 1 | 532: §4.12 |
| RestrictionToSynchronizedIntervalsPartIII | 29 | 102: §5.16, §5.18; 132: §5.16–5.18; 154: §1.7, §5.18; 229: §1.3, §3.12, §3.13, §4.15, §5.16, §5.17; 251: §3.12, §5.17; 378, 437: §5.18; 418: §4.15, §5.18; 460: §5.16, §5.18; 492: §5.16–5.18; 532: §1.7, §2.11, §3.12, §4.15, §5.18 |

Its closing lines (pull-request numbers written without the number sign): "sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (pull request 9330 at 33b19a5); InterpolationAtRetainedPlacesPartII (9347 at a2333eb); RestrictionSpacesOfStations (9131 at cbeab32); RestrictionSpacesOfStationsPartII (9230 at c369113); RestrictionSpacesOfStationsPartIII (9112 at cd41dea); InterpolationAtRetainedPlacesPartIII (9349 at b7018da)" and "sections: 73 finding(s) against 888ab322be77 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)". Every one of the 73 cited sections exists in its board design and states what is used (the list above); see Not verifiable.

Every section has a `*Needs:*` line that holds prerequisites only, written with full roadmap names and signs; every layer's Dependencies repeats them section by section; there is no forward need (4.14's Check names 3.7(b) as a comparison only).

### Headlines, the Lean file and downstream use

The four headlines of the Summary are 1.3, 2.6, 4.12 with 4.13(c), and 4.14(d). There is no `Suggested.lean` at the design stage; the Conventions (line 83) plan a file that states no theorem and names the four as not statable for want of internal types, length categories, plates, slots, marquees and cuts, which neither pinned library has. That reason holds at the pins. Elaboration: not available (this lane does not elaborate), so no one-tactic probe was run; there is no sorried declaration to probe.

The statements taken for the downstream-use check are those RestrictionToSynchronizedIntervalsPartVIII is named as using in the Downstream consumers and in the filed text.

Downstream use: the guard theorem (4.12), 7 clauses: plain plates with Pages and PlusPage → RestrictionSpacesOfStationsPartII §§2.7, 3.16, 5.19; marquee, reaches, full → RestrictionToSynchronizedIntervalsPartIII §§5.16, 5.18; ribbon fitting k → 2.4; rig → 4.11(b); guard maps → 4.11(c) with 1.1(b), 3.9(b); height of the zone of U → RestrictionSpacesOfStationsPartII §1.4; attuned → 4.11(d) with 3.10(b).

Downstream use: radix synchronization (4.13(c)) with the mass (4.13(a)), 5 clauses: zone of spread U → RestrictionToSynchronizedIntervalsPartIII §5.16(c); attuned → 4.11(d); grid action g and W → the marquee, RestrictionToSynchronizedIntervalsPartIII §5.16; RadixSync and mass → RestrictionSpacesOfStationsPartIII §2.10; strut → RestrictionSpacesOfStationsPartIII §2.7.

Downstream use: the probe law (4.14(d)), 6 clauses: Quota G-small, client, cart → RestrictionSpacesOfStationsPartIII §2.9; tube and its source → 4.14 with RestrictionToSynchronizedIntervalsPartIII §§5.17(b), 5.18; U^Ports → ExtractionOfGaussianFlags §1.1(a); full, height zero → hypotheses of 4.14(d); costCart → RestrictionSpacesOfStationsPartIII §2.9(c); probe at zero → 4.14(d), second sentence.

### Fidelity to the filed text

Compared with the filed text, board issue 42330, §1–§17, section by section, in the README and in the plan.

| Filed section | In the design | Result |
| --- | --- | --- |
| §1 | 1.1 | reworded; (a) names the carrier of each sentence (C01) |
| §2 | 1.2 | reworded; noise is called spill, same formula |
| §3 | 1.3 | reworded |
| §4 | 2.4 | reworded; (a′), (c′) added beside (a), (c) |
| §5 | 2.5 | reworded; the difference k − j of the allowance is said to be that of ℝˢ, as round 1 asked and as `toll` has it |
| §6 | 2.6 | reworded |
| §7 | 3.7 | reworded; the plan's (d) now has the filed widths |
| §8 | 3.8 | reworded; (a′) added beside (a) |
| §9 | 3.9 | reworded; n, Row, step are N, Nodes, tick |
| §10 | 3.10 | reworded |
| §11 | 4.11 | reworded; the plan's nonemptiness is as filed |
| §12 | 4.12 | reworded |
| §13 | 4.13 | reworded |
| §14 | 4.14 | reworded; Src(c) for the source |
| §15 | 5.15 | reworded; W of the notch span is E |
| §16 | 5.16 | reworded; L is Λ |
| §17 | What the manuscripts state | reworded; items (1)–(7) kept, item (3) in the wording round 1 asked for |

Statuses are as filed (T1, proved in the collection's Lean development, at the named declarations), and the citations of the family follow the suppliers' ids through the concordance. The end goal of the filed "Why it matters" opens the Summary.

Filed text: 17 sections compared; departures: none

### Copyright and scope

Wording: the seven manuscript comparisons were put beside OAI26TSF and OAI26BSD at their locators; the longest runs shared are terms of five words or fewer ("moderate list of disjoint stations" in item 4, OAI26TSF line 23601). The library's docstrings are short labels and none is reproduced as a sentence. Arrangement: the library's files are cut differently from the sections (Echo.lean gives 1.1–1.3, Rig.lean 4.11–4.13; Layer 3 joins Rebase/MM, Rebase/Peer and Dense/Bench; Layer 5 joins Dense/Trim and ScaleOracle), and the order from Layer 1 to Layer 4 is forced by the needs of 2.6 (1.3, 2.4, 2.5), 3.10 (1.1, 1.2, 3.9), 4.11 (3.10) and 4.12 (2.6, 3.10). No table, figure or data is taken over.

Source independence: 28 passages compared with 3 sources (16 section statements with their declarations, 7 manuscript comparisons, 5 further passages: the Conventions on leakage and on links, the routes of 1.2(d), 3.9(c) and 5.16), none shared; largest share OAI26lib, 16 of 23 locator groups; contents compared with the file structure of OAI26lib's EllipticRank folder: independent.

Research link: the README's Summary places the guard theorem and radix synchronization in the formal proofs (OpenAI, 2026, OAI26lib) of the location of zeros and the rank formula for elliptic curves over ℚ and of finiteness of Tate–Shafarevich groups, through RestrictionToSynchronizedIntervalsPartVIII; this rests on the README and on the declarations `play`, `Attuned.radix` and `probe_eq`, which I read.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments", meets the tests of published mathematics, personal mathematics and importance and fit: the four headlines and every central notion are declarations of openai/math (lean/OAI/NumberTheory/EllipticRank, commit 25d68c0), unrefereed. The field is mathematics: a calculus of internal length categories serving arithmetic of elliptic curves and abelian varieties.

## Not verifiable

- Elaboration: this lane does not elaborate, and the design has no Lean file.
- OAI26lib was read as text at commit 25d68c0; nothing was built, so that its proofs compile is taken from the filed status, not checked here.
- RestrictionToSynchronizedIntervalsPartVIII has only a filed text on the board; its use of 4.11–5.16 was read there, not in a design.

Automatic checks set aside as false positives: the 73 UNRESOLVED lines of the section check, for HyperfiniteLengthCategories (10), its Parts II (15), III (16) and V (1), VerticalFluxReduction (1), RestrictionToSynchronizedIntervals (1) and RestrictionToSynchronizedIntervalsPartIII (29). These roadmaps are board designs, in the merge order, that are neither on main nor in an open roadmap pull request, the two places the check reads; each cited section was opened in its design and found to state what is used.

## Source issues

- none

## For the human reviewers

- Licence: `packages/RestrictionToSynchronizedIntervalsPartIV/sources.toml` records openai/math as Apache-2.0 at commit 25d68c0; I did not read the licence text. The design copies no Lean declaration.
- Licence: the target names proposed in `design/plan.json` (for example `Marquee.play`, `Marquee.Attuned.radix`, `Params.guardTrim`) coincide with declaration names of openai/math, lean/OAI/NumberTheory/EllipticRank/Dense; relevant when a Lean file is written.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f27ff929093f99de537989e266d6c88349880d9f", "job": "REV-DESIGN-RestrictionToSynchronizedIntervalsPartIV~3", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x71"} -->
