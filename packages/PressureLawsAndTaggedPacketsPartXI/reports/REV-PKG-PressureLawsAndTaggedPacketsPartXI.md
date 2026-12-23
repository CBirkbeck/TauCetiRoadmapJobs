<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/43905#issuecomment-7993388706 -->
Review (claude) of e483e5b

Verdict: accepted

**Source independence:** 11 passages compared with 2 sources, none shared; largest share OAI26lib, 17 of 22 source citations; contents compared with OAI26lib (its 32 files under Sharp/Protocols and 7 under Sharp/LP against 15 sections in 6 layers): independent, the order being the one the Needs lines force. The file Sharp/LP/Seed.lean of OAI26lib could not be read.

**Research link:** the sections restate the formal library behind §§3.6.9–3.6.10 of OpenAI's 2026 preprint "The Riemann hypothesis for elliptic curves over Q and their symmetric powers" (Definition 3.127, Lemma 3.130): the calculus beneath its packet estimates at high frequencies. Rests on the README's Summary and on OAI26RHE pp. 261–264 and OAI26lib as read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, read at commit 25d68c0), which carries every headline and notion; the caps forms 5.13(c′), 5.14(e′) follow from its proofs. Field: number theory. No cited author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no statement, Check or route was found false, every supplier citation resolves to a section of PressureLawsAndTaggedPackets that states what is used, and `Suggested.lean` elaborates with `sorry` as its only warning and states both clauses of the programme theorem exactly as the README does. All fifteen sampled sections were compared with the formal library's declarations at the cited files, and the manuscript's four locators with its text. There are five small corrections and one format note, none blocking; the port applies them.

No findings.

## C01 — The paragraph on where the instances of the classes live disagrees with the supplier's own account of the family

A reader who follows the citations into the supplier finds two different maps of the family. In "Scope and ownership" (the paragraph beginning "The classes of PressureLawsAndTaggedPackets are hypotheses here", line 583) the instances are given to PressureLawsAndTaggedPacketsPartIII (the world and tag rules), PartIV (the pressure laws, Harvest, Rebates, Gaussian) and PartV to PartX (the gates), and the Summary gives the coarse input to PartXII. The README of PressureLawsAndTaggedPackets, at the head of its open pull request, says in its Summary and in its own "Scope and ownership" that the world rules, the tag rule, the pressure laws, harvest, rebates and Gaussian coupons are the subject of a planned Part II, and engines, the coarse input and the packet estimates of a planned Part III.

The filed text of this roadmap (board issue 40995, Scope) fixes the twelve-part numbering, so this README is the one that follows its specification, and no statement depends on the sentence. The smallest change is a clause in that paragraph saying that the numbering is that of the family's twelve parts and that the base roadmap's text names the same instances under an earlier plan of three parts; the base's text is brought into line when it is next revised.

## C02 — "Decks of a flow" in 3.8(a) is used without a definition

The sentence of 3.8(a) "In the language of decks of a flow, the flow's counterpart of laws of random variables, combine is the entropy of the independent sum of the decks of (x, X) and (y, Y)" (line 327) identifies combine with an object that neither this README nor PressureLawsAndTaggedPackets defines, so a reader cannot check it or use it; "Scope and ownership" then says that "no deck is used". I opened the library at the declaration the locator names (OAI26lib, SP/Mixing.lean, combine.deck): it states that combine(x, X, y, Y) is the ent of the sum of two decks, each built from the one-desk context of a desk, the start 0 and the signal.

Either define the word in a clause ("a deck being the library's bundle of a context, starts and a signal into A, with a sum on independent contexts") or reduce the sentence to "the library identifies combine with the entropy of a sum of two decks (combine.deck)". The statement of 3.8(a) itself is unaffected: it defines combine as `ent_c(join(X, Y))`.

## C03 — The Needs lines of 5.13 and 5.14 omit sections their statements and routes use

An implementer who schedules from the Needs lines does not see two dependencies. Layer 5 assumes the pressure laws ("Assume Laws", line 480), 5.13(c″) names Laws in its hypothesis, and 5.14 inherits the assumption, but neither Needs line (lines 501 and 537) lists PressureLawsAndTaggedPackets §2.5, where Laws is defined; the Needs lines of 1.2, 1.3, 1.4, 2.5–2.7, 3.8 and 4.11 do list it. The route of 5.14(c) cites 1.2(c) ("the bid's clauses from 1.2(c), 2.6"), and the statement of 5.14(c) is about a merge in the sense of 1.2(b), but §1.2 is not on the Needs line of 5.14.

No order changes (5.14 already needs 3.8, which needs 1.2 and §2.5). Add "PressureLawsAndTaggedPackets §2.5" to both lines and "1.2" to the line of 5.14, and the same in the Dependencies paragraph of Layer 5.

## C04 — The module docstring describes the seed law without the pressure laws

The docstring of `Suggested.lean` lists the hypotheses of the seed law as "the world and tag rules, Gaussian coupons, Harvest and Destruction, for `K` Galois and a seed gate with constant `D ≥ 1`" (lines 33–35). The README states it in a layer that assumes Laws, its Summary names "the pressure laws" among the hypotheses, and the library's theorem carries the class (OAI26lib, SP/Seed.lean, Kite.seed, with the classes WAPI, IsGalois, Laws, Gaussian, Harvest and Destruction). The theorem is not stated in Lean, so nothing formal is wrong; a reader of the docstring alone is given one hypothesis too few. Insert "the pressure laws" in that sentence.

## C05 — The Check "A region with one pair" of 4.12 does not say for which M and C its claim about Hard holds

The Check (line 468) says that for the region with the single pair (0, 0) "Hard(R, M, C, c) holds for every c ≥ 0". With h′ = (0, 0) the clause asks `0 ≤ C g⁴ (e^(−g) + 1/M) + c(g)`, which holds when C ≥ 0 and M > 0 and fails, for c = 0, at M = −1 and C = 1 (the value is `g⁴(e^(−g) − 1) < 0` for g ≥ 1). In the theorem the Check tests, C ≥ 1 and M ≥ e^(t/10), so the intended reading is true; write "for C ≥ 0, M > 0 and every c ≥ 0".

## N01 — The docstring's wording of the swap's expense

The module docstring says the swap has "price at most `ht_x + liquid_y(ticket)` after the refund"; the README's inequality is `r + ρ·income + Σ_i r(S_i) ≤ ht_x + liquid_y(ticket)`. Writing the inequality would let the two be matched.

## Verified sound

**Elaboration.** `lake env lean` on `packages/PressureLawsAndTaggedPacketsPartXI/Suggested.lean`, run from the content checkout: no error, two warnings, both `declaration uses sorry` (`programme_coarse`, `programme_sharp`). No `set_option`, no sorry'd data, no `lemma`, one import (`Mathlib.Analysis.SpecialFunctions.Log.Basic`, which exists at the pin). The file has no `variable` block; the elaborated types of the 10 declarations were compared with 4.12(a)–(b) and carry every hypothesis (C, 1 ≤ C, the eventual t, M, R, X, Θ and their bounds; M, p, g for the sharp clause).

**Padding probe.** Each of the two sorried theorems was tried on a scratch copy with `simp`, `rfl`, `infer_instance`, `trivial` and `simp` with the six predicates unfolded: none closes either (unsolved goals or failure in every case). The eight definitions have real bodies and each is used by a theorem. Nothing is padding.

**Headline theorems.** From the Summary: the swap balance (3.8(c)), the descent of widths (4.11(b)), the scalarised programme (4.12(b)) and the seed law (5.14(e), (e′)). The programme theorem is stated in both clauses. The other three are named in the module docstring as not statable, each with the missing carriers (contexts and flows, setups, desks, tickets, tags, batches, the classes of the supplier's Layer 2). I confirmed that neither the pinned Mathlib nor the pinned Tau Ceti declares a desk, setup, batch, wing or kite in this sense (search by object over both trees: no hit), and the supplier is an open pull request whose module cannot be imported. No headline is forced through a stand-in.

**Backticked names.** The README's own backticked names are `Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft`, `programme_coarse`, `programme_sharp`: all ten are declared. Every other backticked name is a library declaration, opened at the pin: `Real.one_sub_inv_le_log_of_pos` and `Real.log_le_sub_one_of_pos` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean), `Real.add_one_le_exp` (Mathlib/Analysis/Complex/Exponential.lean), `Ideal.pow_right_mono` (Mathlib/RingTheory/Ideal/Operations.lean), `MeasureTheory.measure_biUnion_finset` (Mathlib/MeasureTheory/Measure/Basic.lean), `MeasureTheory.measure_biUnion_finset_le` and `MeasureTheory.measure_mono` (Mathlib/MeasureTheory/OuterMeasure/Basic.lean), `Real.volume_pi_closedBall` (Mathlib/MeasureTheory/Measure/Lebesgue/Basic.lean), `Nat.le_ceil` (Mathlib/Algebra/Order/Floor/Semiring.lean), `csInf_le`, `le_csInf`, `ConvexOn`, `Subalgebra`, `IsGalois`, `NumberField.RingOfIntegers`, `NumberField.discr`, `Real.eulerMascheroniConstant` (Mathlib/NumberTheory/Harmonic/EulerMascheroni.lean), `Chebyshev.tendsto_theta_div_atTop` (Mathlib/NumberTheory/LSeries/WeakPNT.lean, in the namespace Chebyshev), and Tau Ceti `LocallyConstant.exists_mem_subalgebra_eqOn_indicator_of_separatesPoints` (TauCeti/Topology/LocallyConstant/SeparatesPoints.lean). The Mathlib names were also elaborated with `#check` in one scratch file, with no error.

**Sources: the sample.** All fifteen sampled sections were compared with the formal library at commit 25d68c0, each file read through the sources service from the authors' repository.

- 0.15: RC/Flow/Motion.lean, Q_shift (every test, every start), Q_growth and Q_add_le (the side condition is that the read shifted down by its depth lies below t + reveals(s), which holds for starts ≥ 0), ent_comp_le, ent_comp_eq, ent_const, ent_pair_le, ent_prod_fst, ent_prod, Q_triangular, ent_triangular: the four clauses are the library's, at the stated generality.
- 1.1: SP/World.lean (Tag.add and Tag.sub with no finiteness, Tag.mul_const and Tag.map with a finite alphabet, as the README says), SP/PowerTag.lean (ten laws, one_iff, carry under WAPI and Galois), SP/Overlap.lean (Overlap, tag, batch, split_band with the constants 3/2 and 16).
- 1.2: SP/Desk.lean, SP/Holds.lean, RC/DeskTheory/Core.lean, RC/DeskTheory/Vanish.lean (mem_of_sep with a field and a finite set; vanish_of_sep for a forward world on a finite set; Vanish.prod, vanish_pi with any index type; Vanish.H_zero under Probing and Grading).
- 1.3, 1.4: SP/Batches.lean, SP/Sealed.lean, SP/Chest.lean (chest_exp: nonempty and the bound `n_K·4r_K/e^w` under `4r_K ≤ e^w`; cap; full; full_cube).
- 2.5–2.7: SP/Tariff.lean, SP/Tape.lean, SP/Parcel.lean (Receipt with its five clauses, cap, comp, zero, assemble), SP/Ticketed.lean, SP/Shift.lean (H_determine), SP/Dock.lean (dock for arbitrary bands, land with `#t·log 2 + ε`).
- 3.8–3.10: SP/Mixing.lean, SP/Swap.lean (total, expense, paid, warm), SP/Bid.lean (units `0 < u`, `0 < w`, `0 ≤ D`, `0 ≤ L`; total, recovered, recovery, payout), SP/Wings.lean, SP/Flying.lean, SP/Flight.lean (step, Slim, gap, clip), SP/Staining.lean.
- 4.11: SP/Cashbox.lean (close with `e^w/(n−1)/2`, last, smaller, tag_roll, tag_digit), SP/Shift.lean (descend, with `3e^(v−w)`), SP/Flying.lean (Fly.descend).
- 4.12: RC/Sharp/LP.lean (Pair, Region, Exchange, AtWidth, Seed, Reach, Hard, Soft and the structure Solution with its fields coarse and sharp), LP/Exchange.lean, LP/Reach.lean, LP/Coarse.lean (factor `122C + 406C⁶`, main), LP/Iterate.lean, LP/Solution.lean (the theorem solution, a closed term with `D = 16 + 20CA`).
- 5.13, 5.14: SP/Single.lean, SP/BandCost.lean, SP/Floor.lean, RC/Analytic/Calibration.lean (Caps, Destruction with its field caps), SP/Sink.lean, SP/Fold.lean, SP/Seeder.lean, SP/SeedRig.lean, SP/SeedExchange.lean, SP/Seed.lean (OAI26lib lines 68–82), SP/CoarseShape.lean.

None of the 46 files read contains `sorry` or an axiom. The manuscript's locators were read at the text: 3.6.9 on the page whose running head prints 261 (OAI26RHE line 13320), Definition 3.127 on the same page (line 13360), 3.6.10 and Lemma 3.130 on the page printed 264 (lines 13459 and 13464). The sentence under "Compared only" on the manuscript's two forms of the descent matches lines 13349–13356 in content and not in wording.

**The clauses this package adds beyond the library's statements** were derived by hand.
- 5.13(c′): from the cube clause of Caps, `e ≤ n_K(w + Te^(−w) − R_K/2) − mℓ_b` with `ℓ_(L·b) = ℓ_b`, `deficit = fuel − e/(n_K L) ≥ −Te^(−w)/L`.
- 5.14(e′): the library's proof of the seed law uses Destruction only through the bounds of the lots at the kite's order and at order 1 (OAI26lib lines 73–74 call the floor at `k.base.m` and at 1), and the floor uses only the field caps; none of Seeder, SeedRig, SeedExchange, Single, Fold, Shift, Flying, Flight, Staining, Cashbox mentions Destruction. So the caps at those two orders suffice, as (e′) says.
- 1.2(c′): each clause of (c) that assumes Laws uses only the flow laws, kernels, merges and the definition of Upgrade, all in Grading or in §2.9.
- 3.8(a), the Ruzsa inequality from 0.15(d): with f = Y, g = X∘pr₁, u = X∘pr₁ + Z∘pr₂ the triangular law gives `H_y(Y) + combine(x, X, z, Z) ≤ ent((Y + X, X + Z))`; the bijection (p, q) ↦ (p, q − p) and subadditivity give `combine(x, X, y, Y) + combine(y, −Y, z, Z)`.
- 1.4(b), the direct count: packing gives `#chest·|d_K|^(1/2) ≤ (e^w + 2r_K)^(n_K)` and covering `(e^w − 2r_K)^(n_K) ≤ #chest·|d_K|^(1/2)`; with `log(1 + u) ≤ u` and `log(1 − u) ≥ −2u` for `u = 2r_K/e^w ≤ 1/2` these are the two sides of (b).

**Adversarial table** (sampled sections, headline theorems).

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 0.15(a) shift invariance | route's bound; one desk, t = exact(1, id), x = 5 | `Q(v, s + x, t shifted) ≤ Q(v, M + x, 0) + Σ(M − s_i)e_i = Σ(M − s_i)e_i`, free of x; one desk: `(6 − (s + 5))e = (1 − s)e` on both sides for s ≤ 1 | holds | none |
| 0.15(b) growth | one desk, d = 2; start −1, d = 0; limit a → ∞ of the route | `2e ≤ 2e`; at s = −1: left `e`, right `0`; `φ(d) ≤ (1 − 1/a)φ(0) + d·ent + Σ(E − s_i)e_i/a → φ(0) + d·ent` | holds for s ≥ 0, fails for s < 0 as the Check says | none |
| 0.15(c), (d) | h injective; f constant; fresh desk on A twice, f = g = u = id; variant without u | equality; 0; `2 log #A` on both sides; `≤ log #A < 2 log #A` | holds; variant fails | none |
| 1.1(d) split | b = (1, 2), t = 1.45; general bounds | `ℓ_l + ℓ_r = 0.4055 + 0.3216 = 0.7271`, ratios 1.5 and 1.3793, `μ_l + μ_r = 0.3333 + 0.1897`, `5.230 ≤ 5.5`; `ℓ_b ≤ (b − a)/a ≤ 4ℓ_c` | holds (16 is not sharp) | none |
| 1.1(c) overlap | (1, 1.4), (1.5, 2), inner band (1.35, 1.55) | inside b, inside neither part | the hypothesis `a_r < b_l` is needed | none |
| 1.2(d)(ii) | ℤ against ℚ on two points; three points with M = {f(1) = f(2)}; α empty; a′ with f(a) = f(a′) in the induction | `{(a, a + 2b)}` misses (0, 1); (1, 1, 0) ∈ M, (1, 0, 0) ∉ M; trivial; the member already built separates a from a′ | holds | none |
| 1.2(a) ticket bound | budget at d_σ = 0, empty request | `liquid_k(t) + r ≤ liquid_x(t + exact(0, f)) ≤ liquid_x(t)` as `exact(0, f) ≤ exact(0, id)` | holds | none |
| 1.3(e) per lane | 3 lanes, e^desk = 6, ht = 3 | e = 2, h = 1, `3·excess = 3 − 6mμ_b/n_K` | holds | none |
| 1.3(d) harvest, m = 0 | order 0 | `0 ≤ ht_x` (heights are nonnegative) | holds | none |
| 1.4(b) chest | ℚ, w = log 100 | 101 elements, `log 1.01 = 0.00995 ≤ 4r/100`; radius reading: 201, `0.698` | holds | none |
| 2.5 Check | d = 1/2 | `d·H ≤ cold ≤ d·H`; a depth-free cost gives `H ≤ H/2` | holds | none |
| 2.6 Check | fresh desk on two points, ρ > 0 | income = log 2, `ht_k + ρ log 2 ≤ 0` impossible | Refundable(id, 0, ρ) fails, as said | none |
| 2.7(c) | b = (1, 2), one element, ε = 1 | δ = 1/2, c = (1, 3.2974), loss `#t·#N(log 2 + δ) ≤ #N(#t log 2 + ε)` | holds | none |
| 3.8(c) balance and expense | Y constant; sums of the three steps | `e_k = e_x + e_y − combine`, `e_k = e_k′ + income`, `e_k′ = Σe(S_i)`; `r + ρ·income + Σr(S_i) + ht_k″ ≤ ht_x + liquid_y(ticket)` with `ht_k″ ≥ 0` | holds | none |
| 3.9 bids | both alternatives of the free clause; I empty, E = Δ = 0 | `(D − q)Δ ≤ D·mailLoss + Σ(D − p_i)loss_i`, so `Σp_i loss_i ≤ D(Δ + E) − (D − q)Δ = qΔ + DE`; `M = u·income` | holds | none |
| 3.10(a) wing | b = (1, 3/2), a = 1, m = 3, L = 4 | Scale and Fit hold; p = 1/3, q = 1/4, `a·m·μ_(L·b) = 3/12`; `0.4055 ≤ 0.6667 ≤ 1.622`; cost `= a·excess/L` by expansion | holds | none |
| 3.10(b) flight | payout with u = eu, ν = hu, Δ = gain | `cost(z) + Σcredit ≤ h_t(x) − q_t e_t(x) + C + (q′ − q_t)gain + DE + B(gain + E) + ε` | holds | none |
| 4.11(a) register | n = 10, k = 2, f = (3, 7); geometric sum | roll = (0, 3, 37), mirrors 0.37 and 3.7, digits 0 and −1; `Σ_(l≥1) n^(−l)·e^w/2 = e^w/(2(n − 1))`; `14/18 = 0.778 ≥ 0.7` | holds | none |
| 4.11(b) radix (headline) | w = 10, v = 5, r = 2; general | 152.52, n = 154, `log 154 = 5.0370 ≤ 5.0674`, `147.96 ≤ 148.41`; `n ≤ e^(w−v)(1 + 4r/e^v + 2e^(v−w))` | holds | none |
| 4.12(c) exchange inequality | coefficients of t and of the constants | `zs − s + (1 − z)s = 0`; `(3 − z)s` on both sides; `(3 − z)sk ≤ 3sk` | holds | none |
| 4.12(c) weight step | z = s = 1/2, Θ = 1; general | `20.318 − 11.199 = 9.119 ≥ 5.449`; `w(2s) − w(s) = 3Θs(log(8/(zs)) + 4 − 2 log 2)` | holds | none |
| 4.12(c) width lemma | telescoping; z = 1/2, X = Θ = 1 | indices `j + 2^i < q + 2^N`; slack at s_0 `≤ qz`; margin excess `zX(98 − 100z) + zΘ(67 − 72z) − …≥ zΘ(65 − 70z)`: 24 + 15 = 39; Y = 101, Y/z² = 404 | holds | none |
| 4.12(b) coarse (headline) | C = 1; the three hard steps | `101 + 408 + 5 + 14 = 528 = 122 + 406`; third step `(10t)⁴e^(−y) ≤ y^20 e^(−y) ≤ 1` | holds | none |
| 4.12(b) non-vacuity | R ≡ {(0, 0)}, J ≡ {(0, 0)}, X = 0 | Exchange at t = 0: `0 ≤ v − u`, `0 ≤ Θ log 4`; Hard for C ≥ 0, M > 0; Reach holds | hypotheses satisfiable, conclusion not among them | C05 |
| 4.12 Lean against README and library | field by field | binder order, `exp (t/10) ≤ M`, `fun g => C * (t + g)`, `exp (-10 * t)`, `fun _ => 0`, `log (3 / p)`, `g ^ 6 / M` | same statements | none |
| 5.13(a) | feeG − μ·(vol − ℓ)/n; constants | `= μ((R − γ − log 2π)/2 + wt·ℓ) + edge = target`; `100a/a_b ≤ 200`, `5p ≤ 10`; deficit `≤ g + 1 − 1.419 + 5e^(−g)` | holds | none |
| 5.13(b) | refBand; reduction of the edge bound | `0.3183 ≤ 0.3498`; reduces to `log(b/a) ≤ b/a − 1`; `1.4648`, `1.5803` | holds | none |
| 5.13(c′) | T = 0; T < 0 | deficit ≥ 0; floor positive | holds | none |
| 5.14(a) kite | base (1, 3/2), τ = p/10000 | fit: `5.4τ ≤ 0.2`; `p(wing 2) − p = 9.63e−5 ≤ 5.33e−4`; derivative of p in the drift `≤ 5/a` | holds | none |
| 5.14(e) seed law (headline) | budget; seed pairs | `D log(2L/τ) + D log(1/(v − u)) + R + 20 ≤ (3D + R + 20) log(3L/τ) log(8/(v − u))` as both logs exceed 1.38 and 11; `4(p + 16τ) log(3/p) + 210(p/3)^10 ≤ 10p log(3/p)`; `10 log(3/p) + 2 ≤ 12 log(3/p)` | holds | none |
| 5.14(e) | ℚ | starting 7.324, lag(ℚ, 1) = 262.4 ≥ 26.4 | holds | none |
| Summary headlines | each against its section | swap = 3.8(c); descent = 4.11(b); programme = 4.12(b) coarse; seed = 5.14(e′) with Laws | same hypotheses | none |

**Supplier citations.** Every cited section was opened in the README of PressureLawsAndTaggedPackets at the head of the open pull request that adds it.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 0.15 | PressureLawsAndTaggedPackets §1.6 | yes | yes | tests, ≤, determination, pull-backs, shifts |
| 0.15 | PressureLawsAndTaggedPackets §1.7 | yes | yes | contexts, Q_c, ent_c, reveals(s) |
| 0.15 | PressureLawsAndTaggedPackets §1.8 | yes | yes | all eight flow laws, nonnegativity |
| 1.1 | PressureLawsAndTaggedPackets §1.1 | yes | yes | cells, slabs, positive cells |
| 1.1 | PressureLawsAndTaggedPackets §1.3 | yes | yes | the cut law |
| 1.1 | PressureLawsAndTaggedPackets §1.4 | yes | yes | branch(v, 0), signal, ghost of lifted projections |
| 1.1 | PressureLawsAndTaggedPackets §1.5 | yes | yes | worlds, Tag_w, Carries |
| 1.1 | PressureLawsAndTaggedPackets §1.9 | yes | yes | PowerTag, Tag_x, Vanish; bands strictly inside |
| 1.1 | PressureLawsAndTaggedPackets §2.1 | yes | yes | the tag rule, K Galois |
| 1.2 | PressureLawsAndTaggedPackets §1.1 | yes | yes | positive cells |
| 1.2 | PressureLawsAndTaggedPackets §1.3 | yes | yes | cut and products laws |
| 1.2 | PressureLawsAndTaggedPackets §1.4 | yes | yes | ghost components of projections |
| 1.2 | PressureLawsAndTaggedPackets §1.5 | yes | yes | forward worlds, Quiet, proj |
| 1.2 | PressureLawsAndTaggedPackets §1.7 | yes | yes | Dom with its spectator clause |
| 1.2 | PressureLawsAndTaggedPackets §1.8 | yes | yes | flow laws |
| 1.2 | PressureLawsAndTaggedPackets §1.9 | yes | yes | desks, Carries, Vanish, tickets |
| 1.2 | PressureLawsAndTaggedPackets §2.2 | yes | yes | desks' worlds forward; quiet identity gives e = 0 |
| 1.2 | PressureLawsAndTaggedPackets §2.3 | yes | yes | ticket monotonicity, merge, image, kernel, block |
| 1.2 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws |
| 1.2 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade |
| 1.3 | PressureLawsAndTaggedPackets §1.9 | yes | yes | PowerTag, Carries |
| 1.3 | PressureLawsAndTaggedPackets §1.10 | yes | yes | batches, Tagged, Cube, excess |
| 1.3 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI |
| 1.3 | PressureLawsAndTaggedPackets §2.3 | yes | yes | image desk, blocks |
| 1.3 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws |
| 1.3 | PressureLawsAndTaggedPackets §2.6 | yes | yes | the clause for a Galois field mapped into the setup's field |
| 1.4 | PressureLawsAndTaggedPackets §1.8 | yes | yes | ent ≤ rangeLog |
| 1.4 | PressureLawsAndTaggedPackets §1.10 | yes | yes | Cube of a batch |
| 1.4 | PressureLawsAndTaggedPackets §2.3 | yes | yes | fresh desk, e = log#α, ht = 0 |
| 1.4 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws |
| 1.4 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Cube of an element |
| 1.4 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F ≥ 1, a fundamental domain of volume `abs(d_F)^(1/2)` in the sup-ball of radius r_F |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | yes | yes | S ≤ S + T |
| 2.5 | PressureLawsAndTaggedPackets §1.7 | yes | yes | one-desk context |
| 2.5 | PressureLawsAndTaggedPackets §1.8 | yes | yes | flow laws, product law |
| 2.5 | PressureLawsAndTaggedPackets §2.3 | yes | yes | merge clause, kernel budget with depths and requests |
| 2.5 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws |
| 2.6 | PressureLawsAndTaggedPackets §2.3 | yes | yes | ticket monotonicity |
| 2.6 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws |
| 2.6 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Upgrade with its vanishing clause |
| 2.7 | PressureLawsAndTaggedPackets §2.1 | yes | yes | tag rule |
| 2.7 | PressureLawsAndTaggedPackets §2.5 | yes | yes | sensor clause for each (x, b, f), loss ≤ ℓ_b (the library's field has no spread hypothesis) |
| 3.8 | PressureLawsAndTaggedPackets §1.7 | yes | yes | contexts, Dom |
| 3.8 | PressureLawsAndTaggedPackets §1.8 | yes | yes | reindexing, product law |
| 3.8 | PressureLawsAndTaggedPackets §2.3 | yes | yes | merges |
| 3.8 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws |
| 3.8 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Free |
| 3.9 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Free |
| 3.10 | PressureLawsAndTaggedPackets §1.10 | yes | yes | batches, excess |
| 3.10 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI |
| 3.10 | PressureLawsAndTaggedPackets §2.6 | yes | yes | Harvest |
| 3.10 | PressureLawsAndTaggedPackets §2.9 | yes | yes | Scale, Fit, rate |
| 4.11 | PressureLawsAndTaggedPackets §1.10 | yes | yes | batches, excess |
| 4.11 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI |
| 4.11 | PressureLawsAndTaggedPackets §2.5 | yes | yes | Laws |
| 4.11 | PressureLawsAndTaggedPackets §2.6 | yes | yes | Harvest |
| 4.11 | PressureLawsAndTaggedPackets §2.12 | yes | yes | r_F and its fundamental domain |
| 5.13 | PressureLawsAndTaggedPackets §1.11 | yes | yes | edge, target_K, values at refBand |
| 5.13 | PressureLawsAndTaggedPackets §2.3 | yes | yes | fresh desk |
| 5.13 | PressureLawsAndTaggedPackets §2.6 | yes | yes | Harvest |
| 5.13 | PressureLawsAndTaggedPackets §2.7 | yes | yes | Rebates |
| 5.13 | PressureLawsAndTaggedPackets §2.8 | yes | yes | Gaussian, vol_K, feeG, span, alphabets, Forecast |
| 5.13 | PressureLawsAndTaggedPackets §2.11 | yes | yes | Caps (cube clause), Destruction |
| 5.13 | PressureLawsAndTaggedPackets §2.13 | yes | yes | caps for every m from Laws and Rebates, K Galois |
| 5.14 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI |
| 5.14 | PressureLawsAndTaggedPackets §2.6 | yes | yes | Harvest |
| 5.14 | PressureLawsAndTaggedPackets §2.7 | yes | yes | Rebates |
| 5.14 | PressureLawsAndTaggedPackets §2.8 | yes | yes | Gaussian |
| 5.14 | PressureLawsAndTaggedPackets §2.9 | yes | yes | SeedGate(D): the free clause `10 − aμ_c`, `10 − rate − ε`, the cube `Lw + LD log(2L/ε)`, the upgrade loss `#N·L·ε` |
| 5.14 | PressureLawsAndTaggedPackets §2.11 | yes | yes | Caps, Destruction |
| 5.14 | PressureLawsAndTaggedPackets §2.13 | yes | yes | caps from Laws and Rebates |

Outside the Needs lines, §5.8 of the same roadmap (destruction from WAPI, Laws, Harvest and Rebates) and RankAndOrderOfVanishing §4.1 (the statement P) are named in the paragraph on the analytic input; both exist and say what the paragraph reports.

**Dependency check.** Output: `depcheck: 87 roadmaps, 373 edges, 0 problem(s)`. No UPWARD, CYCLE or `moved:` line. The only roadmap supplier is PressureLawsAndTaggedPackets, the line above this roadmap in the merge order.

**Section check.** Output: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd)` and `sections: 0 finding(s) against ceae7e74cdef (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.

**Supplier additions.** `additions.json` is `{"additions": []}` and the plan declares no gap. The README contains no `gap:` token and no "must provide" line.

**Duplication audit.** By object, over the pinned Mathlib and Tau Ceti and over the roadmaps on main and at the open heads.
- Finite interpolation (1.2(d)(ii)): Tau Ceti has the point-separating case (above); the README names it and keeps the refinement, with a Check that tells the two apart.
- The chest count (1.4(b)): SieveMethodsAndPrimePatterns §0.11a (opened on main) has Henk's bounds by successive minima and a count by volume for convex bodies, not a two-sided count with an explicit tiling radius; Mathlib's lattice counts are asymptotic. No owner.
- The Ruzsa inequality (3.8(a)): the open and main roadmaps that mention Ruzsa state covering lemmas for sets and measures, not an inequality for the flow entropy.
- Scalarisation (4.12): ParetoEfficiencyAndScalarization (an open pull request) is compared only; nothing of it is restated.
- No roadmap other than the supplier has desks, batches, chests, wings or kites in this sense.

Overlap check: read PressureLawsAndTaggedPackets, ArithmeticTensorProductFormula, ArithmeticTensorProductFormulaPartVIII (and ArithmeticTensorProductFormulaPartVII, ArithmeticTensorProductFormulaPartIV); nothing shared. The words tapes, tickets, radix and seed in the ArithmeticTensorProductFormula family name other objects (a protocol calculus and permutation calls). No open pull request changes this roadmap, drops an id it cites or adds the same id to a supplier.

**Completeness.** Every section has a statement with its hypotheses, a route, a `*Needs:*` line, a library locator and a status; every layer ends with Examples and Dependencies. The layers follow the dependency lines (4.12 needs only Mathlib and stands with 4.11 by subject); no layer is named after a chapter of a source and the README does not say it follows one. All 30 Checks were evaluated (values in the table and above): each is true, and each names a wrong variant it excludes.

**Downstream use.**
- Downstream use: the coarse step of PressureLawsAndTaggedPacketsPartXII applies the programme theorem to the region of a kite, 6 clauses: region → `Region` and 5.14(a); Seed(R, X, Θ) → 5.14(e), (e′), (e″); `0 ≤ X ≤ Ct` → 5.14(e), starting ∈ [0, R_K + 30]; `1 ≤ Θ ≤ Ct` → 5.14(e), lag ≥ 1 and its closed formula; Hard(R, M, C, g ↦ C(t + g)) → the consumer's own step (Boundaries); Reach(R, Dt, e^(−10t)) → 4.12(b), `programme_coarse`. Stated in `Suggested.lean`.
- Downstream use: the descent of widths 4.11(b), 5 clauses: Sealed(κ, b, m, w) → Conventions and PressureLawsAndTaggedPackets §1.10; `4r_K ≤ e^v` → PressureLawsAndTaggedPackets §2.12; Laws, WAPI, Harvest, K Galois → PressureLawsAndTaggedPackets §§2.5, 2.1, 2.6 and Mathlib `IsGalois`; excess → PressureLawsAndTaggedPackets §1.10; the loss `n_K(w − v + 4r_K/e^v + 3e^(v−w))` → 4.11(b). Not statable at the pins; the docstring's reason holds.
- Downstream use: the separation lemma 1.2(d)(iii) for PressureLawsAndTaggedPacketsPartX, 3 clauses: forward world on a finite α → PressureLawsAndTaggedPackets §1.5; the separating integer maps with zero projections on positive cells → PressureLawsAndTaggedPackets §§1.1 and 1.5; vanishing of f → 1.2(d).

**Copyright and reuse.** The README's prose was set beside the manuscript at its four locators and beside the library's docstrings and its proof outline in RC/Sharp/LP.lean (which uses another parametrisation of the width lemma than 4.12(c)); the docstrings of `Exchange`, `Hard` and `Soft` in `Suggested.lean` share with the library's only the two-word terms "order scale", "extra charge" and "relative bandwidth". No table, figure or list is taken over.

Source independence: 11 passages compared with 2 sources, none shared; largest share OAI26lib, 17 of 22 source citations; contents compared with OAI26lib (its 32 files under Sharp/Protocols and 7 under Sharp/LP against 15 sections in 6 layers): independent, the order being the one the Needs lines force. The file Sharp/LP/Seed.lean of OAI26lib could not be read.

Research link: the sections restate the formal library behind §§3.6.9–3.6.10 of OpenAI's 2026 preprint "The Riemann hypothesis for elliptic curves over Q and their symmetric powers" (Definition 3.127, Lemma 3.130): the calculus beneath its packet estimates at high frequencies. Rests on the README's Summary and on OAI26RHE pp. 261–264 and OAI26lib as read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib (github.com/openai/math, read at commit 25d68c0), which carries every headline and notion; the caps forms 5.13(c′), 5.14(e′) follow from its proofs. Field: number theory. No cited author matches the pull request's author.

**Fidelity to the filed text.** Compared section by section with the filed text of board issue 40995: the five opening paragraphs (Scope, the analytic input, the statuses, Owned elsewhere, Notation), §§1–14, "Why it matters" and "Known sources". Every filed statement is carried with its hypotheses and constants, and every filed status (T1, T2, "proved in the collection's Lean development" for §12(b)) is carried as filed. The filed citations of Part I follow that text to the ids it has now (§§1.1–1.11, 2.1–2.13, 5.8). The filed citations of Part IV §§1, 8(c) and Part V §§1–2 name parts that are neither on main nor open nor in the merge order; the statements used are stated here (0.15; the route of 1.4(b); the route of the Ruzsa inequality in 3.8(a)), with a sentence in Layer 0 and in "Scope and ownership" saying where the family's plan places them. That is the notion moved down, not a citation re-pointed. The end goal of "Why it matters" opens the Summary.

Filed text: 21 sections compared; departures: none

## Not verifiable

- OAI26lib, RC/Sharp/LP/Seed.lean (the library's proof of the width lemma of 4.12(c)): the sources service returns "an unrecognised file" for it at commit 25d68c0. The statement and the route written in 4.12(c) were checked by hand (table); the library's own text of that proof was not read, and the status "proved in the collection's Lean development" of 4.12(b) rests on it through the imports of LP/Coarse.lean and LP/Iterate.lean. Nothing was built, as the README says.
- The planned PressureLawsAndTaggedPacketsPartX and PressureLawsAndTaggedPacketsPartXII have no README; what they "are to use" was read against the filed texts' scope paragraphs only.

Automatic checks set aside as false positives: none.

## Source issues

- none

## For the human reviewers

- Licence: the 10 declarations of `Suggested.lean` agree in name, field names and statement with lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean of github.com/openai/math (Apache-2.0 by the manifest); the README says the library's names are kept on purpose.
- Not tested: Sharp/LP/Seed.lean of OAI26lib could not be opened, so wording and proof were not compared with that one file.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "e483e5bc0b6d57fe865fa60957f23583a97e317c", "job": "REV-PKG-PressureLawsAndTaggedPacketsPartXI", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
