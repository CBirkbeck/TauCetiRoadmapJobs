<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43875#issuecomment-7992083588 -->
Review (claude) of d74d615

Verdict: accepted

**Source independence:** 12 passages compared with 2 sources (the manuscript at Lemmas 3.121, 3.122, 3.138, 3.6.14 and Definitions 3.139–3.140; the docstrings of Shares, Reserve, Sharing, Tokens, Vocabulary, Perturb and Correction), none shared beyond a five-word formula phrase and three quoted section titles; largest share OAI26lib, 11 of 17 locators; contents compared with OAI26lib (the files of its folder Sharp/Gate): the eleven sections lie over seven files in their import order, which the needs lines force except between Layers 1 and 2, and the sections and layers are those of the filed text; compared with the manuscript's 3.6.5–3.6.16: independent.

**Research link:** Layers 3 and 4 are the formal counterparts of the token lemma (Lemma 3.121) and the perturbation lemma (Lemma 3.138) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed preprint), prerequisites of its gate step; rests on the README's comparison paragraphs and OAI26RHE 3.6.5, 3.6.14, read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: all four headlines are declarations of github.com/openai/math (Sharp/Gate, read; no `sorry`), sourced only by that repository and an unrefereed preprint. Field: mathematics (number theory). No source author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no finding. All eleven sections were recomputed (every inequality of the routes and every Check), compared declaration by declaration with the seven modules of the formal library they restate and with the manuscript at its printed pages, and compared clause by clause with the filed text; nothing false, weakened or unsourced was found, and `Suggested.lean` elaborates with `sorry` as its only warning and no statement that one tactic closes. There are six small corrections and two format notes, none blocking. The one matter a human must settle before the port is the order: the four suppliers PressureLawsAndTaggedPacketsPartV–PartVIII are still designs on the board, under revision, and neither check of the merge order reads the sixty-odd edges to them (C01 and the last section).

## C01 — The sections of Parts V–VIII that this roadmap cites can be opened in no roadmap yet, and the citations carry no section sign

A reader of a needs line such as that of 1.2 (line 74) takes `PressureLawsAndTaggedPacketsPartV 2.4` or `PressureLawsAndTaggedPacketsPartVIII 3.8` for a section of a roadmap. None of the four is on main, in an open roadmap pull request or in the merge order: each is a design on the board, reviewed with changes requested. I read the four designs at the heads of their board pull requests. Every id cited here exists there under the expected title (Part V 2.3, 2.4, 4.8; Part VI 1.3, 1.6, 2.7, 3.11, 3.12, 3.13; Part VII 2.5, 3.8, 3.10, 4.11; Part VIII 1.1, 2.3, 2.5, 3.6, 3.7, 3.8) and states what is used (the table under "Verified sound"). So the citations are right as expectations, and nothing in this text can be made more exact today.

What is owed at the port: once the four parts are roadmaps, write these citations with the sign (`PressureLawsAndTaggedPacketsPartV §2.4`, `PressureLawsAndTaggedPacketsPartVI §§3.11 and 3.12`) on the needs lines and in the Dependencies paragraphs, and resolve them again, since a design under revision may still renumber. Until then the dependency check and the section check are silent about these edges, so a clean output of either says nothing about them.

## C02 — Modes, addresses and response tables are used over any field, while the cited section of Part V states them for a number field

The Conventions (line 25) and 3.9(b) (line 254) take modes, admissible values, active embeddings, addresses and response tables from PressureLawsAndTaggedPacketsPartV 4.8(b)–(c) and use them for a field K of characteristic 0 in Layers 1–3. In Part V's design, 4.8(b) opens "A mode of a number field K", its Conventions fix K as a number field, and 4.8(c) starts from a design over a number field. The formal library defines them over any field (Sharp/Zoom.lean, `Zoom (K : Type) [Field K]`; Sharp/Layout.lean, `Address (K : Type) [Field K]`), and Part VI's design says so where it takes them (its 3.11: "its definitions taken for any field K"). This README restates the definitions of a mode in full, so no statement is in doubt; but it does not say that it reads Part V's section more generally than Part V writes it. One clause in the Conventions would do: "the definitions of PressureLawsAndTaggedPacketsPartV 4.8(b), and addresses and response tables of its 4.8(c), are taken for any field K, with O_K the integral closure of ℤ in K".

## C03 — Allocations are defined, and their laws stated, for every real triple, while the formal library and the filed text have them for shares; the Locator line does not say so

In 2.4(a), 2.4(d), 2.6(b) and 2.6(e) (lines 116–124, 171, 174) and in `Allocation`, `Allocation.center`, `Allocation.window`, `Allocation.shape_gap` and `Allocation.payment`, s is any triple of reals. In the library, `Token.Allocation (k : ℕ) (s : Share)` takes a share (Gate/Shares.lean), and so do `Allocation.center`, `window`, `gap` and `pay`; the filed text (§4, board issue 40990) introduces allocations after "A share is s ∈ ℝ³ with …". I checked that the wider statements are true and that the routes written prove them: each law uses only the three clauses of an allocation, a positive n_j forcing s_j·k > 0 through n_j ≤ 50·s_j·k (for a negative s_j the clause forces n_j = 0). The filed statements are the case of a share, which 2.4(a) says is the case the recursion uses, so nothing filed is lost. A reader who opens the Locator of 2.4 or 2.6 finds the narrower statement, though. Say there that the library states allocations and these laws for shares, and that the form for every triple is this roadmap's, by the same route.

## C04 — Two headlines of the Summary state a track conclusion without the supply it is conditional on

The token-lemma bullet (line 11) says the outputs "carry m tokens … whenever each x_i(u) carries one token near z + log u". The track clause of Sound (3.7(a), line 210) also asks On(T, 0, w.e v): the bit v must lie on the track at order 0. The lane bullet (line 12) says "the first carries m tokens" outright, where the track clause of Upshot (4.10(b), line 291) is conditional on Supply(soft, a, b, g, μ, X, T, log r_o − log L). I found no instance on which the shortened sentences fail (at m = 1 the output is a slot input and the baseline is not used), so this is a matter of the opening agreeing with its sections. Add "and v lies on the track at order 0" to the first, and "given a supply of the track (4.10(a))" to the second.

## C05 — The Check that the focus mode is needed in 1.2(d) is true only on a nonempty Ω

The third Check of 1.2 (line 80) says that for K = ℚ in the wide mode "(−2)^(−1)·1 = −1/2 … has no width". A width asks its conditions of every value of the signal, so on an empty Ω every signal has every width (Part VI's design records this in a Check of its 3.11), and −1/2 has width 0 there. Write "on a nonempty Ω"; the Check then separates the two modes as intended: the value −1/2 is not in ℤ, and in focus(σ) it is admissible with absolute value 1/2 ≤ e^0.

## C06 — The consumers in Part X are named without the sections the filed text gives

The filed text (Scope paragraph and §11, board issue 40990) places each use in a section of Part X: the reserve and the response table in its §11, the lane transaction in its §8(b), the clauses of the upshot at its §5(f), the supply of valid layouts at its §10(f). "Downstream consumers" (line 346) and the comparison paragraph of 4.11 (line 324) name PressureLawsAndTaggedPacketsPartX and describe the use, with no section. Part X's design has these as its 4.11, 2.8, 1.5 and 3.10. Once Part X is a roadmap, the four pointers would carry those ids, as filed.

## N01 — A step of the route of 2.6(d) has an idle middle term

In "k^(1/4) ≥ e^(2.5t) ≥ 10^(−5)·e^(2t) ≥ 10^35·C·e^t" (line 177) the middle comparison is true and does no work; the chain is e^(2.5t) ≥ e^t·e^t ≥ e^t·10^40·C. Would read more directly as "k^(1/4) ≥ e^(2.5t) ≥ e^t·t ≥ 10^40·C·e^t".

## N02 — "The integral transaction" is this README's name for Part VII 4.11(c)

Part VII's design titles its 4.11(c) "The integral prefix code". The Conventions, 4.11 and the contract (lines 21, 322, 404) call it the integral transaction, as the filed text does. A clause in the contract ("called the integral prefix code there") would let a reader find it.

## Verified sound

**Elaboration.** `lake env lean` on `packages/PressureLawsAndTaggedPacketsPartIX/Suggested.lean`, run from the content checkout: six warnings `declaration uses 'sorry'` (lines 73, 79, 87, 97, 122, 130), nothing else. No `set_option`, no sorry'd data, no `example`, no `lemma`; one import, `Mathlib.Analysis.SpecialFunctions.Log.Basic`. The elaborated types of the 15 declarations were set beside the README: every binder is in its own signature and each statement is the README's (2.4(a)–(b), the fourth and fifth laws of 2.4(d), 2.5(a), 2.6(a)–(b), 2.6(e)).

**One-tactic probe, all six theorems.** On a copy, each `sorry` replaced by `first | rfl | simp | simp [the nine definitions] | infer_instance | norm_num | exact?`: none closes (`exists_allocation`, `Allocation.center`, `Allocation.window`, `exists_centerNet`, `Allocation.shape_gap`, `Allocation.payment`). No padding.

**Headline theorems.** From the Summary: correction of a sign 1.3(b), payment 2.6(e), token lemma 3.8, lane 4.11(d). Payment is stated (`Allocation.payment`). The other three, and 2.5(c) and 3.9, are named in the module docstring with the missing carriers (games with Win and Get, stages, modes, widths, fuel, tracks, folios, designs, layouts). I confirmed that neither pinned library has them (a search of the pinned Tau Ceti for triform, tokError and a net of centres finds only unrelated files) and that the open pull request of PressureLawsAndTaggedPackets cannot be imported. No stand-in is used.

**Library names at the pin** (`#check`): `Real.log_le_sub_one_of_pos`, `Real.add_one_le_exp`, `Nat.floor`, `Nat.floor_le`, `Nat.lt_floor_add_one`, `NumberField.RingOfIntegers` (defined for any field), `Module.finrank`, `Filter.atTop`, `Finset.card`, `Real.sqrt`: all exist as described. Every backticked name the README gives as its own (15) is declared in `Suggested.lean`.

**Sources, all eleven sampled targets.** OAI26lib, read in the cached modules at commit 25d68c0 (none has `sorry`, `admit` or `axiom`):

- 1.1–1.3, Gate/Correction.lean: `Game.triform` (width a + b + c + 2Cg), `Game.triform_diff` (a.total − s + 4Cg), `Game.read6` (a + 10Cg, zero to zero), `Allows`, `Watch.Reads.fix`, `Game.correct_one` (Get(10^13·p), width cost − 10^12·p), `Width.half`, `Game.correct_folio` (Get(2p)), `Correct`, `Game.correct` (CharZero, Live, Fuel in focus σ, 32 ≤ p, Sign v). Statements and hypotheses agree.
- 2.4, Gate/Shares.lean: all 14 declarations of the Locator exist; statements agree, for shares (C03).
- 2.5, Gate/Sharing.lean: `Token.centers`, `Token.Through`, `Token.share`; agree, the game not assumed live.
- 2.6, Gate/Reserve.lean: all 19 declarations; `Token.allowance` in Gate/Tokens.lean; `Encoder.tokError` in Sharp/Layout.lean. Agree (the README's need is `Token.needed`).
- 3.7–3.8, Gate/Tokens.lean: `Slot`, `Sound` (three clauses as in 3.7(a)), `Sound.leaf`, `Sound.zero`, `Sound.join`, `allow`, `Game.grow_sign`, `Bit`, `signed`, `back`, `sign`, `forward_back`, `signed_like`, `back_like`, `scale`, `cost_forward`, `cost_back`, `Game.grow`. Agree.
- 3.9, Gate/Vocabulary.lean: `Watch.push`, `Game.product`, `product.sees`, `product.glue`, the Live instance, `Token.Request`, `Request.width`, `Token.Vocabulary`, `Token.vocabulary`, `Token.responses`. Agree.
- 4.10–4.11, Gate/Perturb.lean: `Lane.Supply`, `Upshot`, `Front`, `Input`, `Input.message`, `Input.sensor`, `Input.bit`, `Boost`, `frontWidth`, `Sized`, `targetWidth`, `front`, `boost`, `assemble`, `combine`, `perturb` (Win(0.9·(finrank ℚ K·L·e^(−g))), hypotheses 32 ≤ A, A ≤ g, Scale, validity at f.B). Agree. The consumers named in "Downstream consumers" use them: Test/Transmission.lean (`reserve`, `responses`), Test/Perturbation.lean (`Lane.perturb`, `targetWidth`), Test/Homing.lean (the three clauses of `Upshot`).

OAI26RHE, printed pages read from the running heads: 3.6.5, Definition 3.120 and Lemma 3.121 on p. 250 (OAI26RHE lines 12771–12780); Lemma 3.122 on p. 251 (line 12806); the proof of the token lemma on p. 254 (line 12980); 3.6.8 on p. 257 (line 13123); Lemma 3.138 on p. 276 (line 14097); 3.6.14 on pp. 278–280 (line 14181), Definition 3.139 on p. 278 (line 14213), Definition 3.140 on p. 279 (line 14235); 3.6.15 on p. 280 (line 14304); 3.6.16 on p. 282 (line 14374). The four comparison paragraphs describe what those pages say (two arities and the bit identity; Single and Global, Exact and High; Far and Top with their error bounds on pp. 279–280; the bridge datum). The author flagged no locator as unverified. Both works are in the manifest.

**Adversarial table** (values computed by me; 199,636 random and edge allocations for the rows marked ◆).

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(a) | g = 32, C ≥ 1 | selectors at 34, e^(−34) ≤ 0.01; S = Σa + 34C; d of width S + 3 ≤ Σa + 64C iff 30C ≥ 3 | holds | none |
| 1.1(b) | g = 32 | three outputs of Σa − β + 68C; sum Σa − β + 68C + 2 ≤ Σa − β + 128C iff 60C ≥ 2 | holds | none |
| 1.1(c) and its Check | g = 32; x = 0 | a + C·39·6 = a + 234C ≤ a + 320C; a + 192C < a + 234C | holds | none |
| 1.2(c) | ρ = 32, C = 1 | reads at 10^14ρ give α_j − β + 10^15Cρ; batch 3 ≤ e^(9·10^13ρ − 1); final Σα − β + (3·10^26 + 6·10^14)Cρ + 6C ≤ c − 10^29Cρ + … ≤ c − 10^12ρ | holds | none |
| 1.2(d), (e) | K = ℚ; ρ = 32 | abs(−1/2) = 1/2 ≤ e^0, −1/2 ∈ ℤ[1/2] ∖ ℤ; pages ≤ e^(10^12ρ) ≤ e^(10^13ρ − 2ρ); sum of e^(10^12ρ) signals of width c − 10^12ρ has width c | holds | C05 (empty Ω) |
| 1.2 Checks | constant children; s = (1/2, 1/2, 0) | α = 0, β ≥ max(0, 10^29Cρ − c) pays; Spare fails at j = 2 whatever c | true | none |
| 1.3(b) | ρ = 32 | folio at 33; pair of two Get(64) into Get(63); chain needs 33 ≤ 63; result Get(32) | holds | none |
| 1.3 Check | positive x, x² = 1 | product slice minus three select terms = −2·slice; factor 1/2 gives minus the slice; the slice of 1 is 0 | pins the sign | none |
| 2.4(b) `exists_allocation` ◆ | k from 2 to 10^6, shares incl. (0.95, 0.05, 0), (1/2, 1/2, 0) | ρ′ ∈ {1, 2, 3} and all four clauses in every instance; (k − 2)/50 ≥ k/100 iff k ≥ 4 | holds, 0 failures | none |
| 2.4(a) Checks | k = 0, 1, 2 | k = 1: n_j ≤ 0.99 forces n = 0, total 0 ≠ 1; (1/2, 1/2, 0), k = 2: only (1, 1, 0); (1, 0, 1) passes without the clause n_j ≤ 50 s_j k | true | none |
| 2.4(d) first three | negative s_j; s_j ≤ e^(−precision) | n_j ≥ 1 gives s_j k ≥ 1/50 > 0; 50k·e^(−100t)k^(−100) ≤ 50e^(−3200) < 1 | holds for every triple | C03 |
| 2.4(d) `Allocation.center` ◆ | worst a = log k ± (2 + 10^5/k) | max of abs(a + log s_j − log n_j)/(2 + 10^5/n_j) = 0.9975; step 10^5/k + 200/n_j ≤ 10^5/n_j iff n_j/k ≤ 0.998 | holds | none |
| 2.4(d) `Allocation.window` ◆ | t = 32 | e^(−95t)k^(−98) ≤ 10^(−5); (1.001 + 0.001)·n_j/k ≤ 0.9623 at worst; 1.002·0.99 = 0.99198 | holds | none |
| 2.5(a) `exists_centerNet` | t = 32, k = 1 | h = 100002, δ = 10^(−3)e^(−160), log #S = 179.11 ≤ 640; in general 2000hk·e^(5t) + 1 ≤ 4·10^9·k·e^(5t) ≤ e^(20t)k^20 | holds | none |
| 2.5(c) | n = 1; step at k | cost 0 at n = 1; e^(−10t)k^(−10) ≤ e^(−t)/(2k²) ≤ e^(−t)/(k(k + 1)); #S ≤ e^(20(t + log k)) ≤ e^(90(t + log k)) | holds | none |
| 2.6(b) `Allocation.shape_gap` ◆ | all sampled allocations; (34, 33, 33) | least slack 0.2915 (k = 2, (1, 1, 0)); 91.34 ≤ 94.99; 1.003·√0.99 = 0.99797 | holds | none |
| 2.6(c) | k = 0, 1; A = t = 1000 | thin, k = 1: e^(−t)/2 − t − At²/10 ≥ 1 − At² as 900t² ≥ t + 1; not thin 500000 ≥ 100001; k = 0: −t − At²/10 ≤ −t | holds | none |
| 2.6(d) | thin and not; log k above and below 10t; j = 1 and ⌊0.99k⌋, k up to 10^12 | not thin needs A ≥ 10^35·C; thin, large k: 440k^(1/4) ≤ 1000k^(1/4), k^(1/4) ≥ e^(2.5t) ≥ 10^40·C·e^t; thin, small k: 1.1·10^32·Ct ≤ 10^(−4)At, log 0.99 = −0.01005; need ≤ bonus(j) in every instance | holds | N01 |
| 2.6(e) `Allocation.payment` | α_j = speed·shape(n_j), β = need | cost(n_j) = α_j − bonus(n_j) ≤ α_j − β; Σα − β + overhead ≤ speed(shape(k) − √k/1000) − need + overhead ≤ cost(k) | holds | none |
| 2.6(f) and reserve Check | C = 1 | abs(a) ≤ 100002 < 10^6; 10^40 = e^(92.1); reserve 10^40·C fails at a = 100002 | holds | none |
| 3.7(b), (c) | t = 32; count 0 | 1.001e^(−5t) ≤ e^(−4t); abs(a − b) ≤ 0.001·radius gives 1.001·radius, the hypothesis of the window law; a child of count 0 is v with On | holds | none |
| 3.8(a), (b) | k = 1; bits 0, 1; back′ = (y + 1)/2 | leaf u = e^a ∈ [1/A, A] by 2.6(f); 1 − 2v ∈ {1, −1}; back(1) = 0, back(−1) = 1; back′ exchanges them; allowance + 1 = 100001 ≤ 500000 | holds | none |
| 3.9(a) | empty family; one factor; push twice | no watches, liveness vacuous; push(push(w, f), f′).e(x) = w.e(x ∘ f′ ∘ f) | holds | none |
| 3.9(d), (e) | index set = finite subsets of K | F₀ fixed from the scope sees(s′) before restricting; no address when Arch K is empty | holds | none |
| 4.10 Checks | L = 1; L = 2, g = 32 | z_l + Bg; v_d + 64C and v_d + 2e^(−32) | true | none |
| 4.11(a) | C_f = 10^6 + 1, W = 0 | β = 16000017, B_f = 16000017000; bound with β below bound with 1000β as g + log L ≥ 0 | holds | N02 |
| 4.11(b), (c) | one token, one slot | error c_u·noise bounded by allowance(A, t, thin_τ), c_u·(goal − centre) by allowance(A, t, true); r + Σc_τ(y_τ − β_τ) = Σc_τ y_τ | holds | none |
| 4.11(d) | n_K = L = 1 | e^(−1) + 1/2 = 0.868 ≤ 0.9 | holds | none |
| 4.11 Check multipliers | m = 1, L = 2 | tint = (1, ϖ), n = 0 for both lanes; ϖ on lane 0 would need ϖ^(n+1) = 1 | true | none |
| Summary, four headlines | each against its section | payment: Σ cost(n_j) + overhead ≤ cost(k) follows (bonus(0) ≥ 0, at least one positive child); token and lane bullets omit a supply | true, two clauses short | C04 |

**Supplier citations** (every item of every needs line; "design" is the design of that part at the head of its board pull request, see C01).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV 2.4 | design, 2.4 "Watches and games" | yes | (a) watches, games, Win, Get, integer signals; (b) live; (c) chaining with c + 1 ≤ a, pairs, batches n ≤ e^(a−b), finite families |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 2.7 | design, 2.7 "Knives and the selector kernel" | yes | knives, select, Cuts for all large N |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.11 | design, 3.11 "Widths and digits" | yes | Width and Bound for any field; (a): products, sums a + 1, #s ≤ e^(b−a), constants, integer signals |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.12 | design, 3.12 "Fuel; one cut and the binary selector" | yes | Fuel with 10^6 + D ≤ C; (c) output of width a + b + Cg |
| 1.1 | PressureLawsAndTaggedPacketsPartVI 3.13 | design, 3.13 "Cut words" | yes | (b): width a + C(g + |u| + 1)|u| |
| 1.1 | PressureLawsAndTaggedPacketsPartVIII 1.1 | design, 1.1 "Triforms" | yes | (a) interior triples, corner knife, tri; (b) difference formula; (d) −2·slice on signs; (f) at a watch |
| 1.2 | PressureLawsAndTaggedPacketsPartV 2.4 | design, 2.4 "Watches and games" | yes | (a) watches, games, Win, Get, integer signals; (b) live; (c) chaining with c + 1 ≤ a, pairs, batches n ≤ e^(a−b), finite families |
| 1.2 | PressureLawsAndTaggedPacketsPartV 4.8 | design, 4.8 "The three premises" | yes, for a number field | (b) modes; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts, validity (C02) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.11 | design, 3.11 "Widths and digits" | yes | Width and Bound for any field; (a): products, sums a + 1, #s ≤ e^(b−a), constants, integer signals |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.12 | design, 3.12 "Fuel; one cut and the binary selector" | yes | Fuel with 10^6 + D ≤ C; (c) output of width a + b + Cg |
| 1.2 | PressureLawsAndTaggedPacketsPartVI 3.13 | design, 3.13 "Cut words" | yes | (b): width a + C(g + |u| + 1)|u| |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 2.3 | design, 2.3 "Resolutions and preparation" | yes | (a): a resolution is a real ρ ≥ 32 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 2.5 | design, 2.5 "Triangles and tiles" | yes | (a) signals integer of size 10^25·ρ, cut words of length 6; (c) reads of a sound tile |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.6 | design, 3.6 "Simplices" | yes | (a): output word of length 2 |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.7 | design, 3.7 "Patches" | yes | (a): shares, children, Spare, patches, value, Replaces, Funded |
| 1.2 | PressureLawsAndTaggedPacketsPartVIII 3.8 | design, 3.8 "Folios and the reference folio of a sign" | yes | (a) at most e^(10^12·ρ) pages, Eval, signs; (b) laws of Eval; (c) Get(ρ + 1, a sound folio) in characteristic 0 |
| 1.3 | PressureLawsAndTaggedPacketsPartV 2.4 | design, 2.4 "Watches and games" | yes | (a) watches, games, Win, Get, integer signals; (b) live; (c) chaining with c + 1 ≤ a, pairs, batches n ≤ e^(a−b), finite families |
| 1.3 | PressureLawsAndTaggedPacketsPartV 4.8 | design, 4.8 "The three premises" | yes, for a number field | (b) modes; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts, validity (C02) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 1.6 | design, 1.6 "Hues and tracks" | yes | Like, tracks, On, Window; laws (a) and (b) |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 3.11 | design, 3.11 "Widths and digits" | yes | Width and Bound for any field; (a): products, sums a + 1, #s ≤ e^(b−a), constants, integer signals |
| 1.3 | PressureLawsAndTaggedPacketsPartVI 3.12 | design, 3.12 "Fuel; one cut and the binary selector" | yes | Fuel with 10^6 + D ≤ C; (c) output of width a + b + Cg |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII 3.7 | design, 3.7 "Patches" | yes | (a): shares, children, Spare, patches, value, Replaces, Funded |
| 1.3 | PressureLawsAndTaggedPacketsPartVIII 3.8 | design, 3.8 "Folios and the reference folio of a sign" | yes | (a) at most e^(10^12·ρ) pages, Eval, signs; (b) laws of Eval; (c) Get(ρ + 1, a sound folio) in characteristic 0 |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII 1.1 | design, 1.1 "Triforms" | yes | (a) interior triples, corner knife, tri; (b) difference formula; (d) −2·slice on signs; (f) at a watch |
| 2.4 | PressureLawsAndTaggedPacketsPartVIII 3.7 | design, 3.7 "Patches" | yes | (a): shares, children, Spare, patches, value, Replaces, Funded |
| 2.5 | PressureLawsAndTaggedPacketsPartV 2.4 | design, 2.4 "Watches and games" | yes | (a) watches, games, Win, Get, integer signals; (b) live; (c) chaining with c + 1 ≤ a, pairs, batches n ≤ e^(a−b), finite families |
| 2.6 | PressureLawsAndTaggedPacketsPartV 4.8 | design, 4.8 "The three premises" | yes, for a number field | (b) modes; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts, validity (C02) |
| 3.7 | PressureLawsAndTaggedPacketsPartV 2.3 | design, 2.3 "Tripods, normals and stages" | yes | (e): ports, All, ideals, points, "lies on", hues |
| 3.7 | PressureLawsAndTaggedPacketsPartV 2.4 | design, 2.4 "Watches and games" | yes | (a) watches, games, Win, Get, integer signals; (b) live; (c) chaining with c + 1 ≤ a, pairs, batches n ≤ e^(a−b), finite families |
| 3.7 | PressureLawsAndTaggedPacketsPartV 4.8 | design, 4.8 "The three premises" | yes, for a number field | (b) modes; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts, validity (C02) |
| 3.7 | PressureLawsAndTaggedPacketsPartVI 1.6 | design, 1.6 "Hues and tracks" | yes | Like, tracks, On, Window; laws (a) and (b) |
| 3.7 | PressureLawsAndTaggedPacketsPartVI 3.11 | design, 3.11 "Widths and digits" | yes | Width and Bound for any field; (a): products, sums a + 1, #s ≤ e^(b−a), constants, integer signals |
| 3.7 | PressureLawsAndTaggedPacketsPartVIII 3.7 | design, 3.7 "Patches" | yes | (a): shares, children, Spare, patches, value, Replaces, Funded |
| 3.8 | PressureLawsAndTaggedPacketsPartV 2.4 | design, 2.4 "Watches and games" | yes | (a) watches, games, Win, Get, integer signals; (b) live; (c) chaining with c + 1 ≤ a, pairs, batches n ≤ e^(a−b), finite families |
| 3.8 | PressureLawsAndTaggedPacketsPartV 4.8 | design, 4.8 "The three premises" | yes, for a number field | (b) modes; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts, validity (C02) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 1.3 | design, 1.3 "Rates, slabs and markers" | yes | (d): the slice of 1 vanishes at every point |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 1.6 | design, 1.6 "Hues and tracks" | yes | Like, tracks, On, Window; laws (a) and (b) |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 3.11 | design, 3.11 "Widths and digits" | yes | Width and Bound for any field; (a): products, sums a + 1, #s ≤ e^(b−a), constants, integer signals |
| 3.8 | PressureLawsAndTaggedPacketsPartVI 3.12 | design, 3.12 "Fuel; one cut and the binary selector" | yes | Fuel with 10^6 + D ≤ C; (c) output of width a + b + Cg |
| 3.8 | PressureLawsAndTaggedPacketsPartVIII 3.8 | design, 3.8 "Folios and the reference folio of a sign" | yes | (a) at most e^(10^12·ρ) pages, Eval, signs; (b) laws of Eval; (c) Get(ρ + 1, a sound folio) in characteristic 0 |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.3 | design, 2.3 "Tripods, normals and stages" | yes | (e): ports, All, ideals, points, "lies on", hues |
| 3.9 | PressureLawsAndTaggedPacketsPartV 2.4 | design, 2.4 "Watches and games" | yes | (a) watches, games, Win, Get, integer signals; (b) live; (c) chaining with c + 1 ≤ a, pairs, batches n ≤ e^(a−b), finite families |
| 3.9 | PressureLawsAndTaggedPacketsPartV 4.8 | design, 4.8 "The three premises" | yes, for a number field | (b) modes; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts, validity (C02) |
| 3.9 | PressureLawsAndTaggedPacketsPartVI 3.11 | design, 3.11 "Widths and digits" | yes | Width and Bound for any field; (a): products, sums a + 1, #s ≤ e^(b−a), constants, integer signals |
| 3.9 | PressureLawsAndTaggedPacketsPartVI 3.12 | design, 3.12 "Fuel; one cut and the binary selector" | yes | Fuel with 10^6 + D ≤ C; (c) output of width a + b + Cg |
| 4.10 | PressureLawsAndTaggedPackets §2.10 | open roadmap pull request, 2.10 "Designs, gates and engines" | yes | M, I, b_i, w_i, prec_i, center_i, goal_i, pad, v |
| 4.10 | PressureLawsAndTaggedPacketsPartV 2.3 | design, 2.3 "Tripods, normals and stages" | yes | (e): ports, All, ideals, points, "lies on", hues |
| 4.10 | PressureLawsAndTaggedPacketsPartV 2.4 | design, 2.4 "Watches and games" | yes | (a) watches, games, Win, Get, integer signals; (b) live; (c) chaining with c + 1 ≤ a, pairs, batches n ≤ e^(a−b), finite families |
| 4.10 | PressureLawsAndTaggedPacketsPartV 4.8 | design, 4.8 "The three premises" | yes, for a number field | (b) modes; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts, validity (C02) |
| 4.10 | PressureLawsAndTaggedPacketsPartVI 1.6 | design, 1.6 "Hues and tracks" | yes | Like, tracks, On, Window; laws (a) and (b) |
| 4.10 | PressureLawsAndTaggedPacketsPartVI 3.11 | design, 3.11 "Widths and digits" | yes | Width and Bound for any field; (a): products, sums a + 1, #s ≤ e^(b−a), constants, integer signals |
| 4.10 | PressureLawsAndTaggedPacketsPartVII 2.5 | design, 2.5 "Layers on a stage and pure outputs" | yes | (b): Pure(L, p, y) |
| 4.11 | PressureLawsAndTaggedPackets §2.9 | open roadmap pull request, 2.9 "Upgrades, free reads and seed gates" | yes | Scale(m, L, a) and Cube(w) as used |
| 4.11 | PressureLawsAndTaggedPackets §2.10 | open roadmap pull request, 2.10 "Designs, gates and engines" | yes | M, I, b_i, w_i, prec_i, center_i, goal_i, pad, v |
| 4.11 | PressureLawsAndTaggedPacketsPartV 2.4 | design, 2.4 "Watches and games" | yes | (a) watches, games, Win, Get, integer signals; (b) live; (c) chaining with c + 1 ≤ a, pairs, batches n ≤ e^(a−b), finite families |
| 4.11 | PressureLawsAndTaggedPacketsPartV 4.8 | design, 4.8 "The three premises" | yes, for a number field | (b) modes; (c) Supplies, tokError, tint, addresses, response tables, admissible noise, Feed, layouts, validity (C02) |
| 4.11 | PressureLawsAndTaggedPacketsPartVI 1.6 | design, 1.6 "Hues and tracks" | yes | Like, tracks, On, Window; laws (a) and (b) |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 2.5 | design, 2.5 "Layers on a stage and pure outputs" | yes | (b): Pure(L, p, y) |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 3.8 | design, 3.8 "The prefix relation" | yes | (a): Prefix(m, g, ϖ, tint, x, p, y) |
| 4.11 | PressureLawsAndTaggedPacketsPartVII 4.11 | design, 4.11 "Integral signals and prefix fuel" | yes | (b) B = 1000·β(C, W), β = 16C + W + 1 from its 3.10; (c) bound exp(Lw + β·L·(g + log L)) at Get(g + 1); (d) tint |

**Dependency check.** Output: `depcheck: 88 roadmaps, 367 edges, 0 problem(s)`. No UPWARD or CYCLE line. **Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd)` (the number is written out in words here) and `sections: 0 finding(s) against 3a94d36d9778 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`. Neither reads the edges to Parts V–VIII (C01). The needs of the eleven sections are acyclic: 1.1 → 1.2 → 1.3; 2.4 → 2.5, 2.6; 3.7 → 3.8 → 3.9; 4.10 → 4.11; each Dependencies paragraph agrees with its needs lines.

**Duplication and ownership.** By object, over main and the open roadmap pull requests: no roadmap states a token lemma, a triform, a response table, a width potential or a perturbation gate; the pinned Mathlib and Tau Ceti have none. `additions.json` is empty and no statement is missing from a supplier. No id is dropped or shared with an open pull request.

Overlap check: read PressureLawsAndTaggedPackets, ArithmeticTensorProductFormulaPartIV, ArithmeticTensorProductFormulaPartVI, ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartVIII (scope sections; the lists of roadmaps on main and by results are empty); nothing shared: designs, Scale and Cube are owned by PressureLawsAndTaggedPackets §§2.9–2.10 and cited here; the other four mention no token, triform, folio or vocabulary.

Downstream use: token lemma 3.8(b), 9 clauses: characteristic 0 → Conventions; live game → Part V 2.4(b); Fuel(focus σ, C) → Part VI 3.12 with the mode of Part V 4.8(b) (C02); reserve(C) ≤ A ≤ t → 2.6(a); 1 ≤ m ≤ L ≤ 2m → 2.4(c); bit → Conventions; widths of slot errors, allowance → Part VI 3.11 and 2.6(a); width of output errors, tokError → Part V 4.8(c); Sound(t, w, v, x, m, log L, y) → 3.7(a).

Downstream use: lane theorem 4.11(d), 9 clauses: number field, live game → Part V 2.4(b); input of a design → 4.10(c) and PressureLawsAndTaggedPackets §2.10; Scale → PressureLawsAndTaggedPackets §2.9; valid layout → Part V 4.8(c); prefix fuel and B_f → Part VII 4.11(b); 32 ≤ A ≤ g; Vocabulary at every address with t_A ≥ A → 3.9(c); Cube(targetWidth) → PressureLawsAndTaggedPackets §2.9 and 4.10(e); Upshot → 4.10(b) with Pure of Part VII 2.5(b).

Downstream use: response table 3.9(e) (taken by Part X for the gate step), 5 clauses: characteristic 0; Fuel(focus σ, C) for every σ → Part VI 3.12; reserve(C) ≤ A → 2.6(a); 1 ≤ m ≤ L ≤ 2m; response table and Vocabulary → Part V 4.8(c) and 3.9(c). The three statements have carriers at no pin, so no trial statement could be elaborated; the module docstring says which carriers.

**Principles.** No route-specific shortcut beyond what the filed text fixes (the prime 2 and the focus mode are the filed scope, and Scope says what is left out); no re-planned roadmap; supply is one-directional (Part X is named as consumer only); no algorithm; statements in the README's own words.

Source independence: 12 passages compared with 2 sources (the manuscript at Lemmas 3.121, 3.122, 3.138, 3.6.14 and Definitions 3.139–3.140; the docstrings of Shares, Reserve, Sharing, Tokens, Vocabulary, Perturb and Correction), none shared beyond a five-word formula phrase and three quoted section titles; largest share OAI26lib, 11 of 17 locators; contents compared with OAI26lib (the files of its folder Sharp/Gate): the eleven sections lie over seven files in their import order, which the needs lines force except between Layers 1 and 2, and the sections and layers are those of the filed text; compared with the manuscript's 3.6.5–3.6.16: independent.

Research link: Layers 3 and 4 are the formal counterparts of the token lemma (Lemma 3.121) and the perturbation lemma (Lemma 3.138) of OpenAI, The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers (2026, unrefereed preprint), prerequisites of its gate step; rests on the README's comparison paragraphs and OAI26RHE 3.6.5, 3.6.14, read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets the published-mathematics, personal-mathematics and importance tests: all four headlines are declarations of github.com/openai/math (Sharp/Gate, read; no `sorry`), sourced only by that repository and an unrefereed preprint. Field: mathematics (number theory). No source author matches the pull request's author.

Filed text: 11 sections compared; departures: none. Each of §§1–11 of board issue 40990 is carried with its hypotheses, constants, status and route (1.1–1.3, 2.4–2.6, 3.7–3.9, 4.10–4.11); "proved in the collection's Lean development" is kept for §11(d), and I opened `Lane.perturb` and found a closed term. Stated precisely beyond the filed wording: allocations for every triple (C03), with the filed statements as the case of shares. Citations follow the filed parts to the ids of their designs (Part I §8 to PressureLawsAndTaggedPackets §§2.9–2.10; Parts V–VIII §N to k.N); the two pointers corrected at the design stage as slips (the constant condition to Part VI 3.11(a), tint to Part V 4.8(c)) are right: both are where the designs have them. The end goal of the filed "Why it matters" opens the Summary. The filed section pointers into Part X are carried by the roadmap's name only (C06).

## Not verifiable

- Whether the ids of Parts V–VIII will be those cited: the four designs are under revision; I could only read them as they stand (C01).
- The formal library was read as text, not built; "proved in the collection's Lean development" rests on closed terms with no `sorry` in the eight modules read.
- LeanSearch was unavailable for the near-match list; the object search of the pinned libraries was done by hand instead.

Automatic checks set aside as false positives: the two names listed as found nowhere, `Allocation.payment` and `Allocation.shape_gap`, are declarations of this package's `Suggested.lean`.

## Source issues

- none

## For the human reviewers

- Order: the suppliers PressureLawsAndTaggedPacketsPartV–PartVIII are board designs with changes requested, absent from the merge order; the dependency check sees none of the 57 needs items that cite them. This roadmap should be ported after those four.
- Licence: `Suggested.lean` declares `precision`, `radius`, `Center`, `reserve`, `speed`, `bonus` and `cost` with the names, binder names and bodies of `Token.*` in github.com/openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/Gate/Shares.lean and Reserve.lean (Apache-2.0 per the manifest).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "d74d6153e199887070e8b38c68ec64b0904740d6", "job": "REV-PKG-PressureLawsAndTaggedPacketsPartIX", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
