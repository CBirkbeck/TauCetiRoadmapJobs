<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/47451#issuecomment-8112814582 -->
Review (claude) of 87d0922

Verdict: accepted

**Source independence:** 29 passages compared with 3 sources, none shared; largest share OAI26lib, 18 of 33 section locators; contents compared with OAI26lib's module chain and TSF's sections 10, 12 and 18: independent, the order being forced by the needs lines.

**Research link:** The reduction is the step from strictification of plates and extraction of Gaussian flags to the flux theorem in OpenAI's 2026 formal proofs toward zeros of elliptic L-functions, rank equals order of vanishing, and finiteness of Tate–Shafarevich groups (OAI26TSF Theorem 12.3, OAI26BSD Theorem 3.65); it rests on the README Summary and OAI26lib Flux/Main.

**Scope:** in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": the unrefereed OpenAI collection (preprints and lean/OAI, read at commit 25d68c0) carries every headline and notion here, which meets the tests of published and personal mathematics and of importance. The field is number theory; the approachability unit is elementary and derived in full.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

**Summary.** The package is accepted: the one finding of the first round (the compiled action cited a supplier nobody can read) is repaired, and this round found no false, unsupported or unowned statement. All eighteen sections were read against the formal source at their locators, the sampled manuscript comparisons hold at the printed pages, the acceptance file and the supplier addition elaborate, and every supplier citation resolves. There are three small corrections and one format note, none blocking.

## Earlier findings

- **F01 (P1), round 1 — repaired.** Section 3.12 now opens "Let e be an internal environment (ObstructionToMixing §0.28(a)) and S an internal stock on its number (ObstructionToMixingPartII §0.23(d)), both read internally as in ObstructionToMixingPartII §1.1", clause (a) cites "(ObstructionToMixingPartII §0.24(a), by transfer)" and "(ObstructionToMixingPartII §0.24(e))", and its needs line reads "ObstructionToMixing §0.28; ObstructionToMixingPartII §§0.23, 0.24, 1.1 and 1.2; …". I opened the three sections at the suppliers' open heads (ObstructionToMixing at b5de37a, ObstructionToMixingPartII at d9348c3): §0.28(a) defines an environment as a natural number d with reals s, zmin, M and ε; §0.23(d) defines a stock with dimension d; §0.24(a) defines signed cell tables and scalars, §0.24(b) Missing, and §0.24(e) Ready(tol, G), whose first clause is "G is a signed cell table with all entries ≥ 0"; §1.1 takes e and S in ★Env and ★Stock(d). Both suppliers precede this roadmap in the merge order (lines 598 and 599 against 646). The same pattern was searched in the whole package: the only remaining mention of SimultaneousArithmeticRealization is the Scope sentence that ObstructionToMixingPartII states its §§0.23–0.24 "as sections belonging with the stocks and tables of SimultaneousArithmeticRealization Layer 1", which is what that roadmap says after its §0.23 and §0.24 and in its Scope and ownership. `Suggested.lean` and `sources.toml` do not name it. The filed citation is recorded as `corrected: F01` in the repair's report.
- **C01, round 1 — partly repaired.** The Dependencies paragraph of Layer 4 reads "RegretMinimizationAndEquilibria §1.6". The needs line of 4.16 names the id but keeps the layer form; see C01 below.

## C01 — The needs line of 4.16 still cites the whole of Layer 1 of RegretMinimizationAndEquilibria where one section is used.

In the needs line of 4.16 (line 520) the supplier is written "RegretMinimizationAndEquilibria Layer 1 (its section §1.6, approaching the nonpositive orthant with pure responses)", while the Dependencies paragraph (line 583) and the contract (line 705) write `RegretMinimizationAndEquilibria §1.6`. A scheduler reading the needs line puts 4.16 behind §§1.1–1.5 of that roadmap, which its route does not use: the route applies only the two statements of the new unit. The repair's reason for the layer form holds today (§1.6 is not a heading of that roadmap on main until the unit is applied), so nothing is wrong at this head. Once the unit stands in the supplier, write the needs line as `RegretMinimizationAndEquilibria §1.6`, as the Dependencies paragraph already does.

## C02 — The formal source's game is described as the case "C the histograms of total M", but its response type is all count vectors with entries at most M.

A reader who opens the cited file to see which case is formalised finds a different response set from the one the README names. The Status line of 4.16 (line 527) says the finite form is "for C the histograms of total M", the contract of §1.6 (line 705) says 4.16(a) applies the transfer "with the histograms of total EjN_19 as responses" and that the source "proves that case", and the manifest's locator repeats it. In OAI26lib, Flux/Game.lean, the responses are `Card X M = X → Fin (M+1)` (every count vector with entries ≤ M, whatever its total), the hypothesis is asked of every such c through the deck, and only the rounding step produces a vector of total M. The route of 4.16(a) itself says it correctly: "the histograms as responses", a histogram being any internal map tests → [EjN_19 + 1]. Either reading gives a valid application of §1.6 (with C the vectors of total M, the response to h is h itself), so no statement is affected. Say in the three places "for C the histograms (count vectors with entries at most M)", or "the histograms" simply.

## C03 — In the addition's first theorem the hypothesis that X is nonempty is not used.

`pureResponse_approach` carries `[Nonempty X]`, and the unit states both results for X "finite and nonempty". For X empty the first statement still holds: both sides of the inequality are 0 (an empty sum, and K·0·R²), and the K responses exist because the hypothesis at the empty weight gives one response. The second statement does need it: for X empty and M ≥ 1 no h has total M, the hypothesis is vacuous, and the conclusion asks for a response that an empty C does not have. The author would either drop the instance from the first signature or keep it for uniformity with the unit's standing hypothesis; if it is kept, no change is needed.

## N01 — One page locator covers a paragraph that runs over the page.

The comparison of 1.2 gives "p. 333" for the paragraph "Additivity of flux on intervals" and for "flux is additive under splitting"; the paragraph begins on p. 333 and the sentence on splitting is on p. 334 (OAI26TSF line 16611). "pp. 333–334" would be exact, in 1.2, 2.5 and the manifest.

## Verified sound

**What was read.** The README whole (Summary, Conventions, 1.1–4.18 with routes and Checks, Scope, contracts), `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json`, the unit and its Lean file, the filed text of board issue 42193 whole, the first review and the repair report. All 26 files of OAI26lib under lean/OAI/NumberTheory/EllipticRank/Flux named by the manifest were fetched from the authors' repository at commit 25d68c0 and read as text, with their `variable` blocks; the manuscripts were read at every cited locator.

### Sources: the seeded sample and the rest

No locator is flagged as unverified by the author. The fifteen sampled targets are marked S; 1.1 is in the sample, and 2.4, 3.12 and 4.17 were checked as well.

| target | formal declarations opened and what was compared | manuscript locator checked |
| --- | --- | --- |
| S 1.1 | Stratum: step, gain′, safe_s_lo, step_size (0 < step, moderate at the pay scale, not tiny at EjS 6), slack, level, rival, Crisp, Tight, conservation, slack_n, level_s, level_n = res(hcard I) in R_G, submod, tight_n (G-small I), peak_n, nn, tight_s, Crisp.compete, Crisp.holds (compile-small I). Same hypotheses clause by clause. | TSF Definition 12.4 (p. 331, line 16480), Definition 12.5 with a = Δm(X) + Δm(Y) + 1/e6 (p. 333, line 16565), Definition 12.6 (p. 333, line 16577): as described. |
| S 1.2 | StratumOps: Exchange (two inequalities), lattice, splice, Exchange.normal and balance, Exchange.crisp (both types compile-small), Tight.bounded, same, mono, Exchange.add (all four tight), Tight.modular, certified with its legality, length_s (smallness omitted), length_n. | TSF "Additivity of flux on intervals" (lines 16593–16614): as described; see N01. |
| S 1.3 | Width: unit = step/2, mass_pow, bound (16·res), excess, compete_left, rated (hcard I ≤ EjN 12), Crisp.safe, Tight.bank, width, cash (strict length premise), absorb (leak tiny at the activation scale). | TSF (12.1) (p. 332, line 16556) and lines 16587–16590 (p. 333): "D(T) − D(Y) ≤ 2v" when the flux is positive. |
| 2.4 | Unwrap: roof, sill, tray, boxIncl, boxProj, reveal, close, release, wrap, inj_incl, epi_proj, reveal_top, reveal_bot, reveal_le_iff, Codes, Valid, Codes.release/wrap/le_iff/inf/sup/of_crisp, Tight.codes; Meet: release_mono, shell, codes_meet (index G-small). | none claimed. |
| S 2.5 | UnwrapMatrix: natural_proj, natural_incl, Codes.image (joined with s^J), Codes.preimage (met with n^I), Codes.ker, Valid.image, Valid.preimage, Valid.split; Meet.valid_meet (both types compile-small). | TSF lines 16593–16598, 16611–16614. |
| S 2.6 | Plate: valid_pi, plate (all fields; browse = hull of the mill's browse). | TSF Definition 12.7 (p. 334, line 16615); "The quotient by objects of flux zero" (p. 335, line 16675); BSD Definition 3.66 (p. 91, line 4475, a Serre quotient). |
| S 2.7 | Pass: Port, read, legal_read, dim_read, read_inf, read_mono, read_sup, read_onto (testable index, one wire), room, whole, room_dim, post, post_n, dim_post, receive. | none claimed. |
| S 2.8 | Pass: run, act = byMap, moves_run, post_image, io, dim_kernel, act_comp (act(g∘f) = act g ∘ act f), act_id, act_zero, act_add. | TSF Theorem 12.3 (p. 329, line 16396). |
| S 2.9 | Vertical: cell, stone, dim_stone, coil, coil_count, room_coil, coarse, vertical (every field), Deliver, equipped (issues uses the mill's depth completeness at the regime's age). | TSF p. 330, lines 16417 and 16436. |
| S 3.10 | Track: Pointer, Passable, Mobile, eye, back, scope, spy, guided, safe, travels, run_safe, return_of_ker, track, treads, direct, unpack; Trace: trace, project, onto_cell, faithful, sample. | none claimed. |
| S 3.11 | Fork: fork, fork_passable, fork_fst, fork_snd, fork_eta, fork_ext; Compile: plot, graph, chart, compile, compile_inj, at_graph, compute; Law: readout, compile_id, compile_zero, triple, compile_add, compile_comp, stone_double, compile_congr. | TSF Theorem 12.3, first bullet (rank F(h) ≤ rank h, line 16403). |
| 3.12 | Action: Motion (action, good_scalar, good_gate, tolInv, activate), scalar, gate, action (identity, mul, add_scalar, add_gate, post, pre, missing, square), active (Ready gives Gate), noPort. | TSF Theorem 12.9 (p. 338, line 16847); Theorem 12.3, third bullet (line 16406). |
| S 4.13 | Delivery: Delivery (seven clauses), delivery; Delivers: delivers (Plate.Theorem, Solver, a setup). | TSF lines 16433–16435 (p. 330). |
| S 4.14 | Alarm: alarm, alarm_le (legal f), legal_alarm; Slip: Slip, browsable, width, pay, signal, warn, pen, warn_le; Reel: reel (hcard I·hcard J ≤ hcard K), pad. | none claimed. |
| S 4.15 | Trial: Pad, Round, pad_room, round_room, sales, loss, trial, Fair, fair (loss ≤ 1/tier 9); Yield: sales_eq, pay_bound, quiet, yields. | none claimed. |
| S 4.16 | Sessions: File, Deck, Strategy, strategy, few, sessions, rounds; Game: round_counts, reads, pick, phase, play, strategy. See C02. | none claimed. |
| 4.17 | Answer: mix, clear, answer. | TSF Proposition 18.3 (p. 477, line 23822), Theorem 18.5 and §18.4 (p. 484, lines 24156, 24169), mean degree at most 3000 (line 24674), Carathéodory (line 24222); BSD Theorem 3.65 and §3.7.2 (p. 88, lines 4317, 4338). |
| S 4.18 | Main: reduction (pt : Plate.Theorem) (xt : Solver) : Theorem, as ⟨prediction, …⟩ with the job ⟨a, r, ok, setup.double⟩. | TSF Theorem 10.7 (p. 274, line 13687), 12.3, 12.9, 18.5; BSD 3.65. |

Printed page numbers were read from the running heads (TSF pp. 274, 329, 330, 333, 334, 335, 338, 477, 484; BSD pp. 88, 91) and equal the page positions. All three cited works are in the manifest under one key each; no new entry was needed.

### Adversarial pass

| statement | instances tried | values computed on each side | result | change |
| --- | --- | --- | --- | --- |
| 1.1(c), conservation | x = s^I; x = n^I; the algebra | slack(s^I) − level − rival = [pot(n^I) − pot(s^I) − left(x.lo) + left(s^I.lo) − right(x.hi) + right(s^I.hi)]/step = (pot(n^I) − pot(x))/step. At n^I: 0 = slack(s^I) − res\|I\|ₕ − rival(n^I). | holds; the Check's value for rival(n^I) agrees | none |
| 1.1, normalisation witness | I = ∅, pt, [2]; unpowered north | level(n^I) = 0, 1, 2. Measured from pot(n): slack(n^[2]) = (pot(n) − 2·pot(n))/step = −pot(n)/step ≠ 0. | holds; the powered north is needed | none |
| 1.1(b), step ≥ Ej_6^(−3) | dim V ≥ Ej_5^(−k) | Ej_5^(−k)/(40·Ej_6) ≥ Ej_6^(−3) iff 40·Ej_5^k ≤ Ej_6², true by (Z1). The filed bound Ej_6^(−k−2) is weaker. | holds | none |
| 1.2(b), the upper bound | conservation on both sides | (level x′ + level y′) − (level x + level y) = (slack x + slack y − slack x′ − slack y′) − (rival x′ + rival y′ − rival x − rival y) ≤ the slack difference, the rival difference being ≥ 0. | holds; needs both inequalities of Exchange | none |
| 1.2(d), modular length | x = w = n^[2]; exchange with s^J | 2 + 2 = 2 + 2; L + 0 = L + 0. | holds | none |
| 1.3(a), the bank sector | w = (y.lo ⊓ x.hi, y.lo ⊔ x.hi) | right = left + pr − 2·dim gives right(⊔) − right(x.hi) = left(⊔) − left(x.hi) + excess, as dim(⊔) − dim x.hi = D(y.lo, x.hi); supermodularity gives pot(w) − pot(x) ≥ left(y.lo) − left(x.lo) + excess. | holds | none |
| 1.3(b), width, cash, absorption | x = y; x ≤ y with x.lo = y.lo | width: 0 ≤ₐ D/unit. excess ≥ −2D − ε gives length gain ≤ₐ 2D/step = D/unit. Absorption: D(y.lo, x.lo) = 0 gives length(y) ≤ length(x), and monotonicity the reverse. | holds | none |
| 1.3(a), 16·res\|I\|ₕ | I = ∅ | 0/unit = 0 = 16·0; unit = step/2 > 0, so no division by zero. | holds | none |
| 2.5(b)–(c) | α = 0; α = id | run(0)(U) = ⊥ codes (⊥, ⊥) ⊔ s^J = s^J; U ⊓ ker = U codes x; length(x) + 0 = length(x). For id: 0 + length(x) = length(x). | holds; the south is joined on the image side | none |
| 2.6, plate axioms | α = 0, id; wires of size 0, 1, 2 | split: ℓ(U) + ℓ(⊥) = ℓ(U); ℓ(⊤) = 0, 1, 2. The axioms listed in VerticalFluxReduction §3.7(a) (closure, legal length, ℓ(⊥) = 0, monotone, modular, split, enumeration) are each discharged by a field of the source's plate. | holds | none |
| 2.7(c) | pair (x ⊓ y, x) | absorption needs D(x.lo, (x ⊓ y).lo) = D(x.lo, x.lo ⊓ y.lo) = dim x.lo − dim(x.lo ⊓ y.lo) = D(x.lo, y.lo). | holds; VerticalFluxReduction §3.7(d) states the criterion pass(U) ≤ pass(V) iff ℓ(U ⊓ V) = ℓ(U), monotonicity and joins | none |
| 2.8, matrix convention | the matrix with entry 1 at row 0, column 1 on (x₀, x₁) | (x₁, 0); the transpose gives (0, x₀). act(β∘α) = act(β)∘act(α) as in the source. | holds | none |
| 2.9(d), equipment | scales ledgerD ≤ EjS_5 < G; G = H control | ExtractionOfGaussianFlags §2.5(b) asks ledgerD ≤ (scale of the object) and that scale < (scale of the recipient's category): here EjS_5 and G. At equal scales the strict inequality fails. dim stone^[2] = 2 = dim room(coil [2]). | holds | none |
| 3.10 | F = eye; F = 0; f = 0 | track(eye) = (n^pt ⊔ s^pt) ⊓ n^pt = n^pt, trace = ⊤; track(0) = s^A, trace = ⊥; dim ker 0 = dim V, not tiny at EjS_5 hence not at EjS_8 (contrapositive of (Z4)). | holds | none |
| 3.11(d) | f = 0, id, id + id | compile = 0, id, id + id; ker(id_V + id_V) = ⊥ for a job gives injectivity on the stone; compile(0) = 0 is not injective on a stone of dimension 1, and its kernel is not tiny. | holds | none |
| 3.12 (changed) | a stock with one slot; σ = identity + identity; a ready g and −g; the zero gate | the entry 2 has \|2\| > 1, so σ is no scalar (§0.24(a)) and scalar(σ) = 0 by definition, while compile of the sum is 2·id. Ready(tol, −g) fails on the entry −1 although −g is a signed cell table: only "ready ⇒ signed cell table" is used, which is the first clause of §0.24(e). The zero gate has kernel ⊤ of dimension 1 ≠ 0. | holds with the new providers | F01 repaired |
| 3.12(c), the clock | 2^20 | 1048576; q_c^(2^20) = Q_510000000 (ObstructionToMixingPartIII §6.20(a)), so q_c ≤ Ej_0 and v(ledgerD) ≼ 1 in units of q_c; the veto's clauses (scale ≥ EjS_2, dim 1, ker(id + id) = ⊥, an active action) are each supplied. | holds | none |
| 4.13(a) | step ≥ Ej_6^(−3), val λ ≥ Ej_0^(−k) | dim obj(x) ≥ (Ej_6^(−3)/2)·(Ej_0^(−k)/2) = Ej_6^(−3)·Ej_0^(−k)/4 > 2/Ej_7 iff Ej_7 > 8·Ej_6³·Ej_0^k. Cash: pr(x.hi) − pr(x.lo) ≤ 2·D(w₁.lo, w₀.hi) = 2·dim obj(x). | holds | none |
| 4.14 | N = ∅; N = {i}; factor 6 | alarm = β; max(β, φ(i)); pay ≤ 4·target·width iff price gain ≤ 10·target·width. | holds | none |
| 4.15(a) | E7, E8, E9 with E8, E9 ≥ 2·E7 and E9 ≥ 101·E7 | 1/E7 − 1/E9 ≥ 1/(2·E7) ≥ 1/E8; 100/E9 ≤ 1/E7 − 1/E9 iff 101·E7 ≤ E9. | holds | none |
| 4.15(c) | price bound 2·width | sales = (2w − 6w)·denom = −4w·denom ≤ −4·denom/tier_7 ≤ −tier_11, as denom ≥ tier_19·Ej_5^(−k). | holds | none |
| 4.16(c) | T = Ej_10, q = Ej_9, a = \|tests\|ₕ, r = Ej_8 | √(T·a)·r ≤ T/q − 1 follows from a·r²·q² + 2q ≤ T, since (T/q − 1)² = T²/q² − 2T/q + 1. With q rounds: √(q·a)·r > 1. | holds | none |
| 4.17 | constants | warn ≤ 2·tier_10·tier_15 ≤ tier_16; width ≥ Ej_10/Ej_8 ≥ 1; 4·Ej_5^(−k)·Ej_10/Ej_8 ≥ Ej_10/Ej_9 iff 4·Ej_9 ≥ Ej_8·Ej_5^k; price gain ≤ (6 + 4)·target·width. charge ≤ Ej_16·Ej_19/Ej_21, tiny at EjS_17; with threshold tier_21 only ≤ Ej_19. | holds | none |
| 4.18 | the two conjuncts | (P) is VerticalFluxReductionPartII §1.3(b)(P) with InterpolationAtRetainedPlaces §6.21's yield(d, 𝔪) and δ; (A) is Answer(a, t) of §1.3(a) clause for clause (synchronized ends, 10·target·dim, 1 ≤ dim, synchronized emits, penalty ≤ dim/100). The source's term is ⟨prediction, …⟩: (P) uses neither hypothesis. | holds | none |
| Addition (i) | K = 0; n = 1 with payoffs ±1; C = {c}, u = 1, R = 1, K = 2; X = ∅ | 0 ≤ 0; ((−K)⁺)² = 0 ≤ K; 4n ≤ 2n false, and the hypothesis fails at w = 1 (value n > 0); X = ∅: 0 ≤ 0 with a response from the empty weight. | holds; C03 | none |
| Addition (ii) | M = 3, w = (1, 1); M = 1 with payoffs (0, 1), (1, 0); M = 0; X = ∅ | μw = (3/2, 3/2), h = (2, 1), errors 1/2; without the slack every unit histogram gets 0 but w = (1, 1) gets 1 from both; M = 0 forces R = 0; X = ∅ with M ≥ 1 would be false, so the instance is needed. | holds | none |

Elaborated signatures of the two addition theorems were printed with `#check @…` and compared with the unit: both keep `[Fintype X]`, `[Nonempty X]`, the arbitrary type C, `hu`, the hypothesis on weights (or on histograms with `1 ≤ M`), and the bound `↑K * ↑(Fintype.card X) * R ^ 2` with the square on the positive part.

### Lean

`lake env lean` on `packages/VerticalFluxReductionPartIII/Suggested.lean`, from the content checkout, exits 0 with no output. The file declares nothing, has one import (`Mathlib.Order.ModularLattice`, which exists at the pin with `IsModularLattice`), no `sorry`'d data and no `set_option`. Headline theorems of the Summary: the reduction, the modular length of tight strata, the compiled action with the veto, deliveries and mixing. Each is named in the module docstring as not statable, with the carriers it lacks; the pinned Tau Ceti has no length category, hyperreal universe, plate, mill, job or stock (searched by object), and every roadmap that plans them is a board design or an open pull request, so none can be imported. The docstring's lists agree with the suppliers as they are now (environments in ObstructionToMixing, stocks and readiness in ObstructionToMixingPartII).

The addition's two declarations were appended to a copy of `TauCetiRoadmap/RegretMinimizationAndEquilibria/Suggested.lean`: it elaborates with `sorry` the only warning. One-tactic probe on both: `simp`, `rfl`, `infer_instance`, `aesop` fail; `exact?`, run on each theorem alone, times out on the first and reports no closing term on the second. Neither is padding. `TauCeti.max_add_sq_sub_bounds` is at `TauCeti/Algebra/Order/Ring/PosPart/Sq.lean` with the statement the contract gives; `TauCeti.IsSubmodular` and `TauCeti.IsSubmodular.isMinOn_sup_inf` are in `TauCeti/Order/Lattice/Submodular.lean`; `Nat.floor` is Mathlib's. Every backticked name of the README is one of these library names; the README attributes no backticked name to this roadmap.

### The supplier addition

The unit goes to `Layer 1: online learning over the simplex` of RegretMinimizationAndEquilibria, which is on main; its last unit there is `### 1.5 Blackwell approachability`, so `### 1.6` is the next free id, in the same heading form, and no revision of that roadmap among the open pull requests defines a 1.6. The statement is general (any response type, any finite nonempty X, any bound R) and not shaped by this consumer; it cites no source and derives both parts in its text from the scalar inequality and a rounding; it has a `*Needs:*` line in the layer's form and no record line. Its reference to 1.5's Check on regret matching ("the projection of g is min g 0 and g − π = g⁺") matches that Check. Neither pinned library nor any roadmap states it: Tau Ceti's regret-matching bounds control a mixed strategy's expected payoff, and 1.5 mixes over a finite action set.

### Suppliers and order

Dependency check:

```text
depcheck: 169 roadmaps, 964 edges, 0 problem(s)
```

Section check:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ExtractionOfGaussianFlags (#9330 at 33b19a5); GlobalAndLocalRegisters (#9167 at 6b5bb27); RestrictionSpacesOfStations (#9131 at cbeab32); ObstructionToMixing (#9253 at b5de37a); ObstructionToMixingPartII (#9331 at d9348c3); ObstructionToMixingPartIII (#9311 at d047899); SamplingFromExpandingNets (#9158 at afc263f); InterpolationAtRetainedPlaces (#9373 at 88480e4)
sections: 0 finding(s) against feeef11a0d72 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE or `moved:` line. Every section id the README cites was matched against a heading of the supplier's text: VerticalFluxReduction (1.1, 1.2, 2.5, 3.7, 4.10, 5.13), VerticalFluxReductionPartII (1.1–1.3, 2.8, 3.9–3.11, 4.12, 4.13, 4.16, 5.18, 5.19), HyperfiniteLengthCategories (2.5, 3.8, 4.9, 4.11, 4.12), its Part II (1.1, 1.2, 2.6, 2.7, 3.8, 4.12, 4.13, 5.14), Part III (1.1, 2.7, 3.9, 3.12–3.14, 4.15, 4.17) and Part VI (4.14), each read in its accepted design on the board; ExtractionOfGaussianFlags (1.1, 2.3, 2.5, 2.6, 2.8, 2.9), its Part II (2.3) and Part VI (5.17), RestrictionSpacesOfStations (3.13), InterpolationAtRetainedPlaces (6.21), GlobalAndLocalRegisters (2.5, 4.11, 5.13), ObstructionToMixing (0.28), its Part II (0.23, 0.24, 1.1, 1.2) and Part III (6.20, 6.21), SamplingFromExpandingNets (1.1, 1.5, 1.6), DimensionModulesAndDefinableSubspacesPartII (12.1), ActivationOfProjectedProductsPartII (4.14) and SimultaneousFeasibilityOfPrices (1.7), each at its open head. All suppliers are earlier than this roadmap in the merge order; none is on the list of roadmaps never to be cited.

Citations of the sections the repair changed:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.12 | ObstructionToMixing §0.28 | open head b5de37a, `### 0.28 Environments and logarithmic comparison` | yes: (a) an environment is d with s, zmin, M, ε | new in this round |
| 3.12 | ObstructionToMixingPartII §0.23 | open head d9348c3, `### 0.23 Cells, bricks and stocks` | yes: (d) a stock with dimension d | new |
| 3.12 | ObstructionToMixingPartII §0.24 | same head, `### 0.24 Tables, scalars, the square law and readiness` | yes: (a) signed cell tables, scalars; (b) Missing; (e) Ready, whose first clause is a signed cell table | new |
| 3.12 | ObstructionToMixingPartII §1.1 | same head, `### 1.1 Actions of a stock on an object` | yes: e ∈ ★Env, S ∈ ★Stock(d); the eight laws, each matched by a field of the source's compiled action | |
| 3.12 | ObstructionToMixingPartII §1.2 | same head, `### 1.2 Closure of scalars and signed cell tables` | yes: (c) identity and products of scalars; (d) post and pre | |
| 3.12 | ObstructionToMixingPartIII §6.20 | open head d047899 | yes: clock_G for EjS_2 ≤ G, n^(2^20) = Q_K | |
| 3.12 | ObstructionToMixingPartIII §6.21 | same head | yes: (a) Active(L, ρ); (b) Veto(L, e, S) | that section names the stock's owner by another roadmap's numbering; see Not verifiable |
| 3.12 | ExtractionOfGaussianFlags §2.5 | open head 33b19a5 | yes: (c) no port: dim 1, id + id injective, a clock with q moderate at ledgerD and v(ledgerD) ≼_q 1 | |
| 3.12 | SamplingFromExpandingNets §§1.1 and 1.6 | open head afc263f | yes: clocks at a scale; nets, expansion and ports | |
| 3.12 | VerticalFluxReductionPartII 1.1, 1.2, 3.9 | accepted design on the board | yes: good endomorphisms (1.1(d)); setups with the doubling clause (1.2(b)); a good endomorphism is a move base → base (3.9(c)) | |
| 3.12 | HyperfiniteLengthCategoriesPartII 5.14 | accepted design on the board | yes: Q_i, Ej_j and their scales | |
| 4.16 | RegretMinimizationAndEquilibria Layer 1 (its section §1.6) | main, Layer 1 with 1.1–1.5; §1.6 is the unit of this package | yes: both statements of the unit | C01 |
| 4.16 | VerticalFluxReductionPartII 1.2, 4.16 | accepted design on the board | yes: tests nonempty and small (1.2(a)); tinyHorizon, n ≤ Cloud_2 ⇒ n ≤ tinyHorizon (4.16(a)), browsable types (c), choice (d) | |
| 4.16 | HyperfiniteLengthCategories 2.5 | accepted design on the board | yes: transfer | |
| 4.16 | HyperfiniteLengthCategoriesPartII 2.7, 4.12, 5.14 | accepted design on the board | yes: internal approximation, residue sums, the sequences | |

The unit's own needs line cites no roadmap.

### Duplication and overlap

Mathlib and Tau Ceti at the pins were searched by object (approachability, positive-part squares, length categories, hyperfinite carriers); nothing of 1.1–4.18 is there. The meet-and-join clause of 1.2(c) for tight sectors of a slack band is ExtractionOfGaussianFlags §2.3(d); the README says so in its Classification and keeps the clause because it also covers crisp sectors outside the band and exchanges between different powers, as filed. The roadmap is not on main: no second copy and no record to keep. No other open pull request changes this roadmap, drops an id it cites, or adds §1.6 to RegretMinimizationAndEquilibria.

Overlap check: read ExtractionOfGaussianFlags, ExtractionOfGaussianFlagsPartII, ExtractionOfGaussianFlagsPartIII, ExtractionOfGaussianFlagsPartVI, ObstructionToMixingPartIII; slack bands, vertical arrows, windows, recipients, equipment and the tight sublattice of a slack band belong to ExtractionOfGaussianFlags (cited here), joins of legal families of tight sectors to its Part II (compared), the clock, activity and the veto to ObstructionToMixingPartIII (cited); the page-band normalisation, the tray and plate of a band, the compiled operator and action, deliveries, slips and the reduction are owned by this roadmap alone. No list of roadmaps on main or by results is given.

### Completeness and form

Every section has its hypotheses in the statement, a needs line, a status and a locator by file and declaration; every layer ends with Examples and Dependencies. Every Check recomputed above is true and separates a wrong variant (the unpowered north, one summed exchange inequality, the transposed matrix, Ej_9 rounds, the threshold tier_21). The four layers are the roadmap's own: each section needs an earlier one (1.2 needs 1.1; 2.4 needs 1.1–1.2; 2.7 needs 2.6; 3.10 needs 2.7–2.8; 3.12 needs 2.9 and 3.11; 4.13 needs 2.9 and 3.12; 4.15–4.18 need 4.13–4.14), and the README nowhere says it follows a source. No machine path, pull-request number, date, gap wording or HTML comment is in the README, the Lean file, the manifest or the unit. `metadata.toml` has `topic = "math.NT"` and `core = true`, which fits what is built.

Downstream use: the vertical flux reduction (README Summary and 4.18; the filed headline), 9 clauses: input, mill → GlobalAndLocalRegisters §§2.5, 5.13; pool, paint, Prediction → InterpolationAtRetainedPlaces §6.21 with VerticalFluxReductionPartII §2.8; "every plate has a strictification" → VerticalFluxReduction §3.7(c); the extraction theorem → ExtractionOfGaussianFlags §2.8; regime, valid request, setup → VerticalFluxReductionPartII §§1.1(a), 1.2(a)–(b), whose stocks and readiness are ObstructionToMixingPartII §§0.23–0.24; every template → ExtractionOfGaussianFlags §2.9(a); synchronized ends and emits → 4.17(b)–(c); 1 ≤ dim and penalty ≤ dim/100 → 4.17(a), (c); price bound 10·target·dim for every test → 4.17(c). The conclusion is VerticalFluxReductionPartII §1.3(b) clause for clause. In Lean it is not statable (no carrier at the pins), as the docstring says, so no trial statement could be elaborated.

Downstream use: deliveries for every test page (4.13(b)), 6 clauses: test page → VerticalFluxReductionPartII §3.11(c); page band exists → its §5.19(e); plate of the band → 2.6; a strictification → hypothesis one; no port and equipment → 3.12(c), 2.9(d); Output(Deliver_K) and the lift → ExtractionOfGaussianFlags §§2.8, 2.6(b), 2.9(a), then 4.13(a).

Downstream use: the pure-response approachability that the mixing transfers, 5 clauses: finite nonempty X, any C, bounded u → the unit's standing data; weights with a nonpositive response → hypothesis of (i); K responses with the squared positive parts ≤ K·n·R² → (i); histograms of total M with slack −n·R → (ii); transfer to tests, histograms and Ej_10 rounds → 4.16(a) with HyperfiniteLengthCategories §2.5. Statable at the pins and stated in the unit's Lean file.

### Filed text

Compared with the filed text of board issue 42193, section by section: §§1–18 are 1.1–4.18 with every clause letter, quantifier and constant (8, 40, 16, 2, 6, 10, 100, the tiers and the scales), each with the status T1 and "proved in the collection's Lean development" as filed; the manuscripts stay comparisons. The renamings (menu → test page, band → page band, valid cut → tight code, port → strictification, cell → pt, scope → ζ, fork → pair, file and deck → histogram and listing, r → χ, t → θ, B and D → sf and pr) are listed in the Conventions. Supplier numbers follow the suppliers' headings. §12's citations of SimultaneousArithmeticRealization are `corrected: F01` (checked against that finding above). §16's addition "to RME §1.5" is the unit with the next free id, §1.6, and states (i) and (ii) as filed. The end goal of the filed "Why it matters" (zeros on the central line, rank equal to order of vanishing, finiteness of Ш, by the names of their roadmaps) opens the Summary in the README's own words; the clause on the arrangement theorem of RestrictionToSynchronizedIntervalsPartII and PartVIII is borne out by those roadmaps' filed texts on the board.

Beyond the filed text the package adds the Checks, the witnesses of the Conventions, the dictionary of homonyms, the table of constants, the sharper displayed bound step ≥ Ej_6^(−3), the slack-band classification in 1.2, and the Checks of the unit; each was included in the pass above.

Filed text: 18 sections compared; departures: none.

### Copyright, licences and scope

The README's text was set beside the source at every locator above: the eighteen sections against the formal files (statements against declarations, the few docstrings of the source against the README's prose) and eleven manuscript passages (TSF Theorem 12.3 with its two paragraphs, Definitions 12.4–12.7, (12.1), the paragraph on additivity, Theorem 12.9, Proposition 18.3, Theorem 18.5; BSD Theorem 3.65, Definition 3.66). The longest shared runs are formulas and statements of under a dozen words ("the meet and join of two tight cuts are tight"); no sentence, list or proof plan follows a source clause by clause. No table, figure or data is taken over. The formal library has no table of contents; its import chain (Stratum, StratumOps, Width, Unwrap, …, Main) is the dependency order that the needs lines above force, and the README groups it into four layers of its own with 4.14 standing free of 4.13. TSF's sections 10, 12 and 18 are cited out of their order.

Source independence: 29 passages compared with 3 sources, none shared; largest share OAI26lib, 18 of 33 section locators; contents compared with OAI26lib's module chain and TSF's sections 10, 12 and 18: independent, the order being forced by the needs lines.

Research link: The reduction is the step from strictification of plates and extraction of Gaussian flags to the flux theorem in OpenAI's 2026 formal proofs toward zeros of elliptic L-functions, rank equals order of vanishing, and finiteness of Tate–Shafarevich groups (OAI26TSF Theorem 12.3, OAI26BSD Theorem 3.65); it rests on the README Summary and OAI26lib Flux/Main.

Scope: in scope by a maintainers' decision — decision 1, "Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments": the unrefereed OpenAI collection (preprints and lean/OAI, read at commit 25d68c0) carries every headline and notion here, which meets the tests of published and personal mathematics and of importance. The field is number theory; the approachability unit is elementary and derived in full.

## Not verifiable

- The OpenAI development was read as text, not built: that its terms are closed is taken from the files' form (no `sorry` in the 26 files read), not from a compilation.
- ObstructionToMixingPartIII §6.21 and VerticalFluxReductionPartII §1.2(b) still name stocks and readiness by SimultaneousArithmeticRealization's numbering, a roadmap with no readable text. That the Ready they mean is the Ready of ObstructionToMixingPartII §0.24(e) rests on that roadmap's own sentence that its §§0.23–0.24 are those sections; it cannot be checked against a text that does not exist. This is a matter for those two roadmaps, not for this package.
- The six suppliers read as board designs (VerticalFluxReduction, its Part II, HyperfiniteLengthCategories and its Parts II, III, VI) are accepted designs, not yet packages; their section ids may still move, and this package's citations were resolved against them as they are today.
- The package's design plan still lists SimultaneousArithmeticRealization among the prerequisites of 3.12, as the repair report says; the README is the text reviewed.
- `exact?` on the addition's first theorem stopped at the default heartbeat limit; the other four tactics failed outright.

Automatic checks set aside as false positives: the citations of the six design-stage suppliers reported as found nowhere (they are on the board and in the merge order); `RegretMinimizationAndEquilibria §1.6` reported as absent (it is the unit this package adds); the Scope sentence naming SimultaneousArithmeticRealization Layer 1 (it reports what ObstructionToMixingPartII says and cites nothing).

## Source issues

- none

## For the human reviewers

- Licence: the unit's two Lean statements generalise `pick` and `play` of OAI26lib Flux/Game.lean (Apache-2.0, machine-written) to an arbitrary response type; names and hypotheses differ, binders `u`, `R`, `K`, `M` agree. Stated as a fact for whoever reads the licence.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "87d0922c23769ea759024c33aebf8a584af0bd5b", "job": "REV-PKG-VerticalFluxReductionPartIII~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x74"} -->
