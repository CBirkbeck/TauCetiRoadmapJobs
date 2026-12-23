# Review of PressureLawsAndTaggedPacketsPartXII (pull request #8367 at 579253b)
**Verdict:** needs changes

**Summary.** Needs changes, for one ownership finding. Layer 0 (0.1–0.14) and the two-objective programme in `Suggested.lean` are also stated, and claimed, by the open PressureLawsAndTaggedPacketsPartXI pull request, so these objects have two owners. The mathematics I checked is correct and matches the formal library and the manuscript at the cited locators: 15 sampled sections, the four headline theorems and every Check in them, recomputed. There is also one small correction (the description's account of the roadmaps the README names) and one format note. Left for a human: the Lean definitions reproduce a file of the openai/math library (Apache-2.0).

## R01 (P2) — Layer 0 and the programme of `Suggested.lean` have two owners: this roadmap and the open PressureLawsAndTaggedPacketsPartXI pull request both state them, and each claims them.

If both pull requests merge, the repository will hold two statements of the same fourteen sections and two copies of the programme's Lean declarations. An implementer then has no single place to formalise them, and each README describes the other wrongly. Part XI's list of downstream consumers says that this roadmap uses its 1.1(b)–(d), 1.2(a)–(c), …, 5.14(a), (e), but this README cites none of them.

How I know: here, Scope and ownership (line 1560) opens "This roadmap also owns Layer 0", and the opening of Layer 0 (lines 126–134) says that the material is the subject of Part XI and is stated here. The Part XI pull request (#8338, head 820666f) states the same material in `TauCetiRoadmap/PressureLawsAndTaggedPacketsPartXI/README.md` as its 0.15, 1.1–1.4, 2.5–2.7, 3.8–3.10, 4.11–4.12 and 5.13–5.14. These match 0.1–0.14 here one to one, with 0.2(e) matching its 0.15. That README lists them under "This roadmap owns" (line 566) and names this roadmap as their consumer (line 559). Its `Suggested.lean` (lines 51–134) declares `Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft`, `programme_coarse` and `programme_sharp`. Their statements are identical to lines 53–142 of `Suggested.lean` here; only the namespace differs.

The smallest change is to settle one owner before either pull request merges. There are two ways:

- **Keep Layer 0 here.** The merge order lists this roadmap first, so under this option the Part XI pull request would cite 0.1–0.14 and drop its own statements and declarations. Nothing in this folder changes, but Part XI keeps little of its own.
- **Make Part XI the owner.** This follows the filed text (its Scope paragraph, board issue 40999), which takes these items from Part XI ("Owned elsewhere and not restated: … From Part XI") and says that Part XI takes nothing from this part. This README would replace Layer 0 by citations of Part XI's sections, and `Suggested.lean` would drop the programme. This roadmap then moves after Part XI in the merge order.

The choice is the authors'.

## C01 — The description says that every other roadmap the README names is a consumer, which is not so, and it does not mention Layer 0.

The description says "everything else named in the README is a consumer, not a prerequisite". The README also names:

- PressureLawsAndTaggedPacketsPartXI, as the roadmap whose subject Layer 0 restates (line 131 and Scope and ownership);
- PressureLawsAndTaggedPacketsPartIII, IV, V, VII and X, as the roadmaps where the instances of the hypotheses and the seed transaction are proved (4.15, "Where the inputs are proved", and 4.16).

None of these is a consumer. The description also does not say that Layer 0 states fourteen sections that the open Part XI pull request states as well.

A sentence that would be right: "Layer 0 states the working calculus whose subject is PressureLawsAndTaggedPacketsPartXI, which an open pull request also states; Parts III, IV, V, VII and X are named only as the places where the inputs are proved; the consumers are SimultaneousArithmeticRealization and InterpolationAtRetainedPlaces."

## N01 — The *Needs:* line of 3.13 omits 3.11, although 3.13(d) takes `Cut(P, ι, D)` of 3.11(a) as its hypothesis.

It is reached only through 3.12. 3.11 could be added to that line and to the Dependencies paragraph of Layer 3.

## Verified sound

| statement | instances tried | values computed (one side) | values computed (other side) | result | change |
|---|---|---|---|---|---|
| 0.5 cold costs, stamps, tapes | Tariff.lean, Tape.lean statements | `cold_add`, `cold_sum`, `cold_merge`, `cold_snd`, `stamp_budget` (needs no Laws) | README (a), (b) clause by clause, under the pressure laws | match; the extra hypothesis is harmless | none |
| 0.6 receipts, refundable mail | Parcel.lean, Ticketed.lean | `Receipt.cap`: income ≤ H(mail); `zero`; `assemble` (jointly injective post, postage = ρ) | README (a), (b): same hypotheses; equip, cold cap, full signal | match | none |
| 0.10 wings | ((1,1.5),1,1,1); ((1,1.5),3,4,1); flow-law counterexample | p = q = 1/3, ℓ = 0.4055, 2p = 0.6667, 4ℓ = 1.622; q = 1/4 = a·m·μ_high = 3/12 | cost of the bad batch (1/4)(0 − 3·(1/12)·5) = −0.3125 | Checks true; cost ≥ 0 holds under Grading (Tagged.harvest is in Grading's scope) | none |
| 0.12 programme | R0 = {(0,0)}, R1 = {(0,1)}, A = {(0,0),(1,−1)} | Lean: Seed R0 0 1, Hard R0 M C 0, Soft R0 p C, Reach R0 0 0 elaborate | ¬Reach R1 100 (1/2) elaborates; B_A(s) = min(s,1) | hypotheses jointly satisfiable; negative control holds | none |
| 0.12(c) exchange inequality | coefficient sum | (3 − z)sk ≤ 3sk; wd(2s) − wd(s) = 3Θs·log(8/(zs)) + (12 − 6 log 2)Θs ≥ zs + 3sk | (1 − z)(2 − z) + z(1 − z) = 2(1 − z) | inequality holds | none |
| 0.12(c) width lemma, n = 2 | X, Θ ≤ Ct | Y = 51X + 50Θ ≤ 101Ct; Y/z² = 204X + 200Θ ≤ 404Ct | library `Integral.width`, `run`: same coefficients | match | none |
| 0.13 band costs, floor | b = (1, 3/2), K = ℚ(i); Caps clause 1 | edge = 0.318257 ≤ 0.349769; target 0.098844 ≤ 1.58034 | deficit ≥ fuel − (n(w + Te^(−w) − R/2) − mℓ)/(nL) = −Te^(−w)/L | Checks and the floor true | none |
| 1.1 feeG identity | ℚ(i), b = (1, 3/2), w = 0 | LHS (1/3)(1 − γ)/2 + edge = 0.388721 | RHS 0.098844 + (2.144730 − 0.405465)/6 = 0.388722; without −R/2: 0.504246 | identity holds (also symbolically) | none |
| 1.2 addresses | ℚ(i), one owner; ℚ | Σ_σ f(owner σ) = 2f(j); uₕρ₀ = (a/L)(2/n)(fee/a) = uₑω | ℚ: one embedding, no fibre of two | true | none |
| 2.6 advance | g = L = 1; Advance.lean | 1 + e^(−1) = 1.367879 | e^(e^(−1)) = 1.444668 | Check true; statement matches `advance` | none |
| 2.7 tuning | soft and hard Φ bounds | 20e^(−2τ) ≤ e^(−τ) iff τ ≥ log 20 = 2.9957; soft (110C + 132)ε, 242 ≤ 1000 | hard 312Cτ²ε + 21Cτ²Δ ≤ 500Cτ²(Δ + ε); 1500Cτ³ ≤ Aτ⁴ | arithmetic holds | none |
| 2.8 margin from calibration | extremes of shelf − n·wall | ≥ −n(R/2 + B) − 0.69; ≤ 4.5n | bound n(R/2 + B + 6); (1 + log 2π)/2 = 1.418939 | holds; Calibrated at m = 1 matches PLTP §2.11 | none |
| 2.10 coarse step | t = 10; t = 22; m = 2^13, 2^14 | r = e^(−40) = 4.25·10^(−18); log(3L/r) ≤ 51.1 ≤ 60; 3nLe^(−10t) ≤ 3e^(−8t) ≤ e^(−t) | e^8.8 = 6634, 2e^11 = 119748; 8192 < t³ = 10648; excess = L·cost/a ≤ CL²e^(−t)t | true; Coarse matches PLTP §2.11 | none |
| 3.11 cut | p = 1/3; ℚ(i) | p log(3/p) = 0.7324 ≥ p; fails only for p > 3/e = 1.1036; main term log 2/6 = 0.1155 | start + 16r(w + 1) ≤ pR/2 + p + 10p log(3/p); deficit 3e^(−g) + 4r ≤ 4e^(−g) | true; `Cut` matches library | none |
| 3.12 load, masks | m = 3, 8; load at ℚ; constants | L = 4: 16 ≤ 36, 16 > 9; 64 ≤ 64; load = 1.059660 + 1.442695 = 2.502355 | 8⁶·64 + 13 = 16777229 < 10⁸; log(96/ℓ) ≤ 10 log(2/ℓ) for ℓ ≤ 1; e^(7g) ≥ 80 | true | none |
| 4.15 propagation | ℚ(i), ℚ(√−2), ℚ(√2) | ℚ(i): n = 2, d = −4, R = log 2 = 0.6931 | ℚ(√−2): Galois, totally complex, no i, so covered by (b′) only; ℚ(√2) excluded | Checks true; matches `Propagate` | none |
| 4.16 comparison | Theorem 3.24 (p. 122), Lemma 3.130 (p. 264) | b ≥ 1, l ≤ .61, m ≥ 1, 0 < ϵ ≤ 1, C absolute; t³ ≤ m ≤ 2e^(t/2), θ < e^(−5t) | (S), (H), (O) by induction on m = Lq (p. 273); Lemma 3.138 Soft and Hard (p. 276) | the README's descriptions agree | none |
| headline: coarse step 2.10(b) | Coarse.lean `Studio.coarse` | WAPI, Galois K, Laws, Harvest, Gaussian, Destruction; Studio = C ≥ 1 ∧ Gates | README 2.10(b): same hypotheses, same Studio | match | none |
| headline: cut 3.11(c) | Cut.lean | `Cut` clause by clause; cutRate = stretch + 11 | README c(C) = s(C) + 11 | match | none |
| headline: propagation 4.15(b) | Flowering.lean `Propagate` | ∀C ≥ 1 ∃D ≥ 1 ∀F Galois with √−1, ∀S, P: Laws, Harvest, Gaussian, Destruction, Engines | README: same; D = k + 8λ + kλ⁶ | match | none |
| headline: programme (`exists_reach_coarse`, `_sharp`) | LP.lean `Solution`; one-tactic probe | D = 122C + 406C⁶ ≥ 1; sharp D = 16 + 20CA | `simp` leaves the goal; not padding | match the library | none |
| R01: Layer 0 vs Part XI | Part XI head 820666f | 0.1–0.14 here | Part XI 1.1–1.4, 2.5–2.7, 3.8–3.10, 4.11–4.12, 5.13–5.14, 0.15; the same ten Lean declarations | two owners | R01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | PressureLawsAndTaggedPackets §§1.3, 1.4, 1.5, 1.9, 1.10, 2.1 | yes (#7656 head) | yes: cut law, ghosts, tags, PowerTag on inner bands, batches, tag rule | |
| 0.2 | PressureLawsAndTaggedPackets §§1.3–1.9, 2.2, 2.3, 2.9 | yes | yes: flow laws, Probing, Grading's kernel and block, Upgrade | |
| 0.3 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5, 2.6 | yes | yes: harvest has the clause for Galois L → K | |
| 0.4 | PressureLawsAndTaggedPackets §§1.8, 1.10, 2.3, 2.5, 2.12 | yes | yes: `ent ≤ rangeLog`, tiling radius with covolume | |
| 0.5 | PressureLawsAndTaggedPackets §§1.8, 2.3, 2.5 | yes | yes | |
| 0.6 | PressureLawsAndTaggedPackets §§2.3, 2.5, 2.9 | yes | yes | |
| 0.7 | PressureLawsAndTaggedPackets §§2.1, 2.5 | yes | yes: sensor clause, loss `e_x − e_y ≤ ℓ_b` | |
| 0.8 | PressureLawsAndTaggedPackets §§1.7, 2.3, 2.5, 2.9 | yes | yes: Free in 2.9 | |
| 0.9 | PressureLawsAndTaggedPackets §§2.5, 2.9 | yes | yes | |
| 0.10 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.3, 2.5, 2.6, 2.9 | yes | yes: Scale, Fit, rate | |
| 0.11 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.12 | yes | yes | |
| 0.13 | PressureLawsAndTaggedPackets §§1.11, 2.3, 2.5, 2.6, 2.8, 2.11 | yes | yes: edge, target, vol, feeG, Caps | |
| 0.14 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.9, 2.11 | yes | yes: SeedGate clauses match 0.14(c) | |
| 1.1 | PressureLawsAndTaggedPackets §§1.9, 1.10, 1.11, 2.8, 2.10 | yes | yes: design, Good | |
| 1.2 | PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5, 2.11 | yes | yes: Caps clause 2 | |
| 1.3 | PressureLawsAndTaggedPackets §§1.9, 2.8, 2.10 | yes | yes: Gaussian, alphabets | |
| 1.4 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.10 | yes | yes: Works | |
| 1.5 | PressureLawsAndTaggedPackets §§2.1, 2.3, 2.5, 2.6, 2.9, 2.10 | yes | yes | |
| 2.6 | PressureLawsAndTaggedPackets §§2.1, 2.5 | yes | yes | |
| 2.7 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.10, 2.11 | yes | yes | |
| 2.8 | PressureLawsAndTaggedPackets §2.11 | yes | yes: Calibrated at m = 1 | |
| 2.9 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10, 2.11 | yes | yes: Gates with perturbation clause | |
| 2.10 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.6, 2.8, 2.10, 2.11 | yes | yes: Coarse, Destruction | |
| 2.10 | RankAndOrderOfVanishing §4.1 | yes (#7620 head) | yes: `P(σ)` | |
| 3.11 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10, 2.11 | yes | yes | |
| 3.12 | PressureLawsAndTaggedPackets §§1.10, 2.5, 2.12 | yes | yes: discFactor | |
| 3.13 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5 | yes | yes | N01 |
| 3.14 | PressureLawsAndTaggedPackets §§1.10, 2.1, 2.5, 2.12 | yes | yes: both clauses of Packets | |
| 4.15 | PressureLawsAndTaggedPackets §§2.1, 2.5, 2.6, 2.8, 2.10, 2.11, 2.12 | yes | yes: Engines, Packets | |
| 4.15 | RankAndOrderOfVanishing §4.1 | yes | yes | |
| 4.16 | PressureLawsAndTaggedPackets §2.12 | yes | yes | |

- Source locators checked against the text: OAI26RHE 15 (Theorem 3.24 p. 122; §3.6 p. 242; 3.6.9 and Definition 3.127 p. 261; Definition 3.128 and the averaging paragraph p. 262; Lemma 3.130 p. 264; 3.6.11 p. 266; 3.6.12 p. 273; Definition 3.137 p. 274; Lemma 3.138 p. 276; 3.6.14–3.6.16 pp. 278–282; 3.6.17 p. 284; §3.8 p. 287). OAI26lib: 27 files at commit 25d68c0, with the declarations each sampled section names. No `sorry` or `axiom` in the Sharp/LP or Sharp/Protocols files read.
- Mathlib at the pin: 17 cited declarations `#check`ed (among them `isTotallyComplex_of_algebra`, `AlgHom.bijective` on a simple finite-dimensional algebra, `SplittingField.instNormal`, `Algebra.IsSeparable.of_integral`, `Chebyshev.tendsto_theta_div_atTop`, `NumberField.RingOfIntegers.rank`); each says what the README says.
- Cross-roadmap citations resolved: 31 rows above, at the heads of the PressureLawsAndTaggedPackets (4300cfd) and RankAndOrderOfVanishing (12317da) pull requests. Consumer claims (SimultaneousArithmeticRealization: D and max(10⁸D, 10¹²); InterpolationAtRetainedPlaces) match their filed texts.
- Automatic checks: every check passed. Dependency check: "98 roadmaps, 419 edges, 0 problem(s)". Section check: 0 findings. Elaboration of `Suggested.lean`: only the two `sorry` warnings. Elaborated signatures compared with 0.12: no binder lost.
- Downstream use: 4.15(b), 12 clauses: WAPI → PressureLawsAndTaggedPackets §2.1; F number field Galois with √−1 → Mathlib `NumberField`, `IsGalois`; scene → §1.1; setup → §1.9; pressure laws → §2.5; harvest → §2.6; Gaussian coupons → §2.8; destruction → §2.11; Engines → §2.10; Packets → §2.12; P(1/2) → RankAndOrderOfVanishing §4.1; route → 4.15(a) (Mathlib splitting field), 3.11(c), 3.13(d), 3.14(e), 2.10(c). It cannot be stated at the pins (the carriers are only in an open pull request), as the module docstring says.
- Downstream use: 2.10(b), 9 clauses: F, S, P → PressureLawsAndTaggedPackets §§1.1, 1.9; K Galois, κ → Mathlib; the five interfaces → §§2.1, 2.5, 2.6, 2.8, 2.11; Studio → 2.10(b) with Gates from §2.10; Coarse(κ) → §2.11. Downstream use: the 0.12 programme, 8 carriers → `Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft` in `Suggested.lean`; `Real.exp`, `Real.log`, `Filter.atTop` → Mathlib.
- Filed text: 16 sections compared; departures: none. Layer 0 carries the filed text's Part XI citations, which the section check refused, as sections of this roadmap; the ownership question is R01. Beyond the filed text: Layer 0, the general forms 3.11(c′), 4.15(b′) and 4.15(c′), the Checks, and the programme in `Suggested.lean`.
- Overlap check: read PressureLawsAndTaggedPacketsPartXI, PressureLawsAndTaggedPackets, PressureLawsAndTaggedPacketsPartIX, ArithmeticTensorProductFormulaPartVII and ArithmeticTensorProductFormulaPartVIII. Shared: Layer 0 and the 0.12 programme with PressureLawsAndTaggedPacketsPartXI, whose owner is unsettled (R01). PressureLawsAndTaggedPackets is cited, not restated. Nothing is shared with Part IX, and the "payload" of ATPF Parts VII and VIII is another object.

Source independence: 9 passages compared with 2 sources (OAI26RHE: Lemma 3.130, Theorem 3.24, Lemma 3.138, the averaging paragraph of 3.6.9; OAI26lib: docstrings of Sharp/LP.lean, Tariff.lean, Parcel.lean, Cut.lean, Propagate.lean). The longest shared run is 6 words, a hypothesis phrase of Lemma 3.130. The largest share of locators is OAI26lib's, 95 of 134. Contents compared with OAI26lib's module order: the layers follow the order that the Needs lines force (2.6 needs 1.1–1.5, 3.11 needs 2.9–2.10, 4.15 needs 3.11–3.14), and each layer groups several files. Result: independent.

Research link: the coarse step (2.10(b)) and propagation (4.15(b)) are the formal library's forms of OAI26RHE Lemma 3.130 (p. 264) and of the half-space case of its Theorem 3.24 (p. 122), the packet estimates of that manuscript's proof (OpenAI, 2026, unrefereed). This rests on README 2.10 and 4.16 and on OAI26RHE §3.6, which I read.

Scope: in scope by a maintainers' decision — decision 1 (“Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments”) meets published mathematics, personal mathematics and importance for OAI26lib (openai/math, commit 25d68c0), where I opened `solution`, `Studio.coarse`, `Studio.cut` and `propagate`; OAI26RHE, which builds on arithmetic tensor geometry, is unrefereed. Field: number theory. No source author (OpenAI) matches CBirkbeck.

## Not verifiable

- That the library's proofs are closed beyond the files read: openai/math was read as text and not built.
- The T2 routes of 0.11(b), 0.14(c)–(e) and 1.3–1.5 below the level of the statements: I checked the statements against the library's declarations, not each step of the outlines.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `Pair`, `Region`, `Exchange`, `AtWidth`, `Seed`, `Reach`, `Hard`, `Soft` and its two theorems agree in names and statements with openai/math `lean/OAI/NumberTheory/RankCircuits/Sharp/LP.lean` (`Solution`), with binders renamed (K→Θ, L→J). The manifest records Apache-2.0.
- PressureLawsAndTaggedPackets (at its pull request's head) assigns the coarse input and the packet estimates to a "planned PressureLawsAndTaggedPacketsPartIII". This roadmap proves both (2.10(b), 4.15(b)), so that roadmap's consumer list names the wrong part.
