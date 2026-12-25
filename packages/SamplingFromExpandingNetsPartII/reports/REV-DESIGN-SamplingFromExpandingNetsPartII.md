<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45058#issuecomment-8073494681 -->
Review (claude) of 04aea15

Verdict: accepted

**Source independence:** 9 passages compared with 2 sources (the docstrings of Cue, Ticketed, Menu, Menu.Solves, Elastic, Expands, Port, Beat and Rig in `OAI26lib`; the statement of Theorem 11.6 and the rank hypothesis in `OAI26TSF`), none shared (longest common run 5 words, "seed of H fair bits" apart from formulas); largest share OAI26lib, 19 of 19 Locator lines; contents compared with the file list of its SAM folder: independent (a section gathers one to four files, in the order the needs force, and the Lean files carry no prose to follow).

**Research link:** the headline is the formal counterpart of Theorem 11.6 "Sampling" of OpenAI, Finiteness of Tate–Shafarevich groups of abelian varieties over number fields (preprint, 2026), one step of that collection's proofs on zeros and ranks of elliptic L-functions and on finiteness of Ш; rests on the README's Summary and comparison of 4.19 and on `OAI26TSF` §11.1.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI mathematics collection, which carries every headline here (SAM/Sampling.lean, read at commit 25d68c0; unrefereed). Field: mathematics (linear algebra in length categories, expansion), passed. No source author matches the pull request's author.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The design is accepted: no finding. Every statement of the 19 sections was set beside the declaration its Locator line names in the collection's formal library, and each agrees in hypotheses, quantifier order and constants; the filed text is carried section by section with no departure; the Checks and convention witnesses were recomputed and hold. There are four small corrections (a route that leans on a clause stated under a narrower hypothesis, two suppliers cited by numbers their designs no longer carry as heading ids, one word added to a definition, two loose sentences of the Summary) and one format note, none blocking.

## C01 — The route of 3.15(c) uses the support of the chain, which 3.13(a) states only for 0 ≤ p ≤ 1, while 3.15(c) has no hypothesis on p

An implementer who follows the route of the heat inequality (3.15(c), line 512) is told to take the expectation over "each stop j ≤ i" by "3.13(a): cool lives on j ≤ i". Clause 3.13(a) (line 439) states that support only "for 0 ≤ p ≤ 1", and 3.15(c) (line 505) assumes nothing about p, as its declaration does not (`OAI26lib` SAM/Cue.lean, `Rig.tip_covers`: no bound on p). So the route as written covers 0 ≤ p ≤ 1 only. The statement is true for every p, and the filed route (the filed text, §15, board issue 41559) needs no support at all: it takes every stop j and the inequality `dim Pt − stock_U(j) ≤ moment(1_Pt, left(i)) − moment(1_Pt, left(j))`, which holds for j > i as well (left side ≤ 0, right side 0), and 3.14(b) is stated "for all stops i and j".

The smallest change: in the route of 3.15(c) write "For each stop j, dim Pt − stock_U(j) ≤ moment(1_(Pt), left(i)) − moment(1_(Pt), left(j)) ≤ₐ moment(strum 1_(Pt), band(j, i)) (3.14(b)); take E", and drop the appeal to the support. (Alternatively say in 3.13(a) that, p being clipped, the support holds for every p.)

## C02 — SamplingFromExpandingNets and HyperfiniteLengthCategoriesPartVI are cited by numbers that no heading of their designs carries

The Conventions (line 20) say these two roadmaps "are cited by the family's numbers §1–§21 and §1–§16 of their sections", and every *Needs:* line and Dependencies paragraph writes `SamplingFromExpandingNets 20`, `HyperfiniteLengthCategoriesPartVI 13` and the like. That was the only numbering when the two had a filed text alone. Both now have a design whose headings carry layer-qualified ids, exactly as the four other HyperfiniteLengthCategories parts do: `### 4.20 Short convolutions`, `### 3.18 Towers and the supply theorem`, `### 1.7 The sampling and synchrony properties` in the design of SamplingFromExpandingNets, and `### 2.6 The metric, …`, `### 4.13 Midpoints, …` in that of HyperfiniteLengthCategoriesPartVI. Each of the two keeps the family's short numbers as a declared alias in its own Conventions ("§18(e) is 3.18(e)"; "§13(e) is §4.13(e)"), so every citation here still finds its content: I resolved all 66 distinct citations (section and clause letter) at the heads of the six supplier designs. But a citation by a number that no heading carries is not read by the content repository's tools, which accept an unsigned id after a roadmap's name only where the cited roadmap defines that id; the supply edges to these two roadmaps would be dropped without a trace.

The smallest change: cite the two as the other four are cited, by the ids of their headings (SamplingFromExpandingNets §§1–7 → 1.1–1.7, §§8–11, 14, 15 → 2.8–2.11, 2.14, 2.15, §18 → 3.18, §§19–20 → 4.19–4.20; HyperfiniteLengthCategoriesPartVI §§5, 6 → 2.5, 2.6, §10 → 3.10, §11 → 4.11, §13 → 4.13), in the *Needs:* lines, the Dependencies paragraphs, the routes, the Scope and the supplier contracts, and rewrite the second sentence of "The other parts" in the Conventions accordingly. The same mapping goes into the `suppliers` and `prerequisites` of the plan.

## C03 — The definition of "elastic" in 2.9(c) gains the word "legal", which neither the filed definition nor the library's has

In 2.9(c) (line 317) "a legal ψ … is elastic if …" makes legality part of being elastic. The filed definition (the filed text, §9(c), board issue 41559) and the library's (`OAI26lib` SAM/Transfer.lean, `Elastic`: two fields, the midpoint inequality and the nearness clause) do not, and 2.11 then says "legal and elastic" three times, which reads as a redundancy to a reader who took 2.9(c) at its word. No stated result changes (the mark and −fee are legal). The smallest change: "A map ψ from the flags of X to R_G is *elastic* if …".

## C04 — Two sentences of the Summary say less precisely what the layers say

(i) Line 5 describes a laser as giving "masks readable by a short automaton that cover a fraction p of the good labels". The coverage condition of the laser is the other way round: every good label lies in the mask θ_e of a fraction at least p of the designs e (2.7, route of (c), "by blackouts and the coverage"; `OAI26lib` SAM/Rig.lean, `Rig.Laser.coverage`: for a good, p ≤ freq θ a). A reader could take the Summary to mean that each mask covers a p-th of the labels, which is a different condition. Would read: "masks, one for each design, readable by a short automaton, such that every good label lies in a fraction at least p of them, with loss h".

(ii) Line 9 states the one-row theorem without three of its hypotheses (2.12(c), line 405): 2 ≤ P polynomial in q, I and D short, and ε > 0 not negligible. One clause ("for P, I, D and ε as in the sampling theorem") restores them.

## N01 — Unsigned supplier ids on the *Needs:* lines

The *Needs:* lines and Dependencies paragraphs write `HyperfiniteLengthCategoriesPartII 4.12` with no section sign (Conventions, line 20). The house form is the full name with a sign (`HyperfiniteLengthCategoriesPartII §4.12`); the unsigned form is the one that passes the section check while the suppliers are not yet in the roadmap repository, and other accepted designs use it. The package stage would write the signed form once the suppliers resolve.

## Adversarial table

Values computed by me; "Lean" names the declaration of `OAI26lib` I read the statement of.

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| 1.1(b) cuts with ≤ | x = indicator of p, grain {0, 1}; variant t < x | ≤: cuts ⊤, s(p), ⊥ on t ≤ 0, (0, 1], t > 1, i.e. 1_(s(p)); <: cut at t = 0 is s(p) ≠ ⊤, against clause (ii) of "grained" in HyperfiniteLengthCategoriesPartIV 1.2 | holds; the wrong variant is excluded | none |
| 1.1(d) walls (Lean `Paint.rise`, `Paint.fall`) | n = 1, u = 1, x = indicator of p; negative side | pair(F, 1_(s(p))) = moment(F, s(p)); −x paints cuts ⊤ (t ≤ −1), s(¬p) on (−1, 0], ⊥: shift(1_(s(¬p)), −1), and pair = moment(F, s(¬p)) − tr F, the shift rule | holds | none |
| 1.2 return, energy, width (Lean `ringBack`, `Axis.*`) | plane with lines u, v, w, P = 1_u, M = shift(1_v, −1), X = 1_w | 1_w + 1_u: cut w ⊔ u = ⊤ on (0, 1], w ⊓ u = ⊥ on (1, 2], so const_1; ret(1_w) = shift(shift(1_v, −1), 1) = 1_v; P + M = shift(const_1, −1) = 0; width = −0 − (0 − 1) = 1; energy = 1 + 1 − 2·0 = 2 = 2·width; (c): 0 ≤ pair(1_v, M) = 1 − 1 = 0; ‖M‖² = 0 − tr M = −(1 − 2) = 1 = ‖P‖² | holds, (c) and (d) with equality | none |
| 1.2 order of the sum | same plane | (1_w + P) + M = 1_v; 1_w + (P + M) = 1_w | convention pinned | none |
| 1.2 "opposite" needed | p = m = const_1 | ret 0 = const_2, which is ≠ 0 when dim V > 0 | hypothesis needed | none |
| 1.2(e) | Y = 1_v, X = 1_w | (1_v + M) + P: cuts ⊤ (t ≤ 0), v on (0, 1], ⊥ after, so = 1_v; 0 = pair(1_w, 1_v) ≤ pair(1_v, 1_v) = 1 | holds | none |
| 1.2(g) bend (Lean `bend`) | recomputed the telescoping | width(ret_(i+1) F) ≤ ‖F‖² + r_(i+1) − r_i from the two slope bounds; r_n − r_0 ≤ width_(U,D)(F) | route closes | none |
| 1.3 fill (Lean `fill`, `fill_marker`, `fill_lip`) | f = 0; f injective; rank one on a plane, kernel ℓ | 0; tr X; fill(1_ℓ) = 1 − 1 = 0, fill(1_w) = 1, fill(const_1) = 2 − 1 = 1; complement variant gives 1 at 1_ℓ; ‖1_U‖ ≤ ‖1_U‖² + 1/4 ≤ dim V + 1 | holds; wrong variant excluded | none |
| 1.4(a)–(c) (Lean `sort`, `overlap`, `blackouts`, `toll`, `terminal`) | plane, F = 1_w, y = id; F = 1_u; overlap with all e_i = p | mass({a}) = mass({b}) = 0, mass(A) = 1: toll 1, crossing({a}) = 1; for 1_u: toll 0, crossing 0; Σ mass(e_i) = res(b)·mass(p) | holds, overlap attained | none |
| 1.4(d) price of a toll (Lean `price_toll`) | sliding sum with truncated subtraction | Σ_(1≤t≤n+k) (f(max(t − k, 0)) − f(t)) = k·f(0) + Σ_(1≤s≤n) f(s) − Σ_(1≤t≤n) f(t) = k·f(0), f(0) = toll_y(p); on q_t ∩ ¬wall(x, t) the values of x differ by ≤ k − 1 | route closes | none |
| 1.5 twist (Lean `Convolution.Good.twist`) | zero pairs, k = η = 0, F = 1_U, one tap at delay 0 | sees (0, 0, 0, 0): f(⊤) ≤ ⊤, f(⊥) = ⊥; tuned(z) = v(0)∘f = f; both sides dim f(U) | holds; hypotheses (mod k, 0 ≤ η ≺_q 1, two Sees, dim X ≼_d 1, oak) equal the Lean's | none |
| 2.7 first payout (Lean `Rig.laser_fee`, `Rig.dawn`, `headFactor`) | F = 0; the combination in (c); the bracket of K₀ | 0 ≤ h and 0 ≤ h + ε; p·z ≤ avg fill + h − κ + P²Σfee and p(tr F − z) ≤ κ add to (c); ‖warm‖ + ‖F‖ ≤ res(10P²)²res(P) + res(P) + 1/2 ≤ bracket; K₀ = Lean's headFactor with initial P = 10P² | holds | none |
| 2.10 gates (Lean `Hinge.cost`, `Hinge.mild`, `Barrier.fixed_vertex`, `Pivot.hit`) | weights; constant at K = 100; L = 1; L = 2, b = (1, 0) | 4·(1/2, 1/4, 1/4) = (2, 1, 1); 1202(2a + 2b) + 800D ≤ 2404(2a + b + D) = 9,616·edge; target b_0, pivot 0; target 2, pivot(0) = 1 < 2, pivot(1) = 2 ≮ 2 | holds | none |
| 2.11 transfer (Lean `factor`, `factor_props`, `Mix.free`, `transfer`) | ρ = 1 − 1/2,000,000 | factor ≥ 32·2^(−L) = 32/d; ρ^(2,000,000) ≤ e^(−1) < 1/2, so d ≤ (64/factor)^(2,000,000) ≤ (1/factor)^(4,000,000) as factor ≤ 1/64 (factor ≺ 1) | holds; all 14 hypotheses of (b) equal the Lean's | none |
| 2.12(c) one row (Lean `phase`) | U = ⊥; p = 0; U = ⊤, h = 0, p = 1 | 0 ≤ h + ε; −avg ≤ 0; mean rank ≥ dim X − ε up to negligible | holds | C04(ii) for the Summary |
| 3.13 chain (Lean `Cool.Std.tail`, `cool_end`, `mix`) | stop 0; i ≥ n; one-step inequality | point mass at 0; E j² = (i − np)² + np(1 − p) ≤ (i − np)² + n; (1 − p)(y + p)² + p(y + p − 1)² = y² + p(1 − p); (E res j)² ≤ res(m) ≤ b² for k ≤ pm; the Lean clips p by min 1 (max 0 p) | holds | C01 |
| 3.14 columns (Lean `left_dim`, `band_bound`, `band_last`, `cost_low`, `finds`, `tremolo_fill`) | k = 2; notes M − (j + 1) against M − j | dim left(1) = dim X, dim band(1, 2) = 2dim X − dim X, band(1, 1) = ⊥; wall at height M − j is {c < j}, against {c ≤ j} | holds; wrong variant excluded | none |
| 3.15 cues, heat (Lean `Cue`, `Ticketed`, `Rig.tip_covers`) | m = 1, i ≥ 1; j > i in the route | E = (1 − p)·0 + p·dim(band(i − 1, i) ⊓ U); for j > i: dim Pt − stock_U(j) ≤ 0 = moment difference | holds | C01 |
| 3.16 tally (Lean `stack`, `tally`) | q = 0; q = 2, m = 3; the last step | 0 ≤ₐ 0; index 4 = 1 + 3·1 is row 1 of Λ_1 (Mathlib `finProdFinEquiv`: x.2 + n·x.1); E dim(band ⊓ U) ≤ stock_U(i) − v(0) and avg dim run ≥ stock_U(i) − v(q) | holds | none |
| 3.17 marches (Lean `Site.March.cue`) | rows | res(q)·res(m)·(h + ε) = res(qm)·(h + ε); hypotheses 0 ≤ p ≤ 1, k < M, dim V ≼_d 1, embedding, cue equal the Lean's | holds | none |
| 4.18 rows (Lean `Rig.Laser.error_nonneg`, `first_row`, `Can.step`, `Can.run`) | D empty; m = 1, i = 0 and i = j + 1 | no design, so h < 0 is allowed: "D nonempty" needed; left side ≤ 0; res(p)·dim(band(j, j + 1) ⊓ U) exactly | holds | none |
| 4.19(a) cash (Lean `Cue.cash`) | U = ⊤, i = k | E dim band = dim X^k − E[res j]·dim X ≥ dim X^k − b·dim X; avg dim ker ≤ₐ h + b·dim X | holds | none |
| 4.19(b) sampling (Lean `Sampling`, `Menu.Solves`, `Port`, `sampling`) | a = 0; k = 0; quantifier order; "not negligible" | k ≤ p ≤ 1, b ≥ 1, dim ker ≤ dim X ≤ b·dim X; dim X⁰ = 0; ∃ menu stands before k, X, Z, r, p, h, f, b in the Lean; ≺_d is the negation of the reversed ≼_d (HyperfiniteLengthCategoriesPartII 1.1(a)), so "1 ≼_d ε" is exactly "ε not negligible"; ε/2 ≤ₐ 0 contradicts it | holds | C04(i) for the Summary |
| Comparison of 1.4 with the Lovász extension | f monotone supermodular, f(∅) = 0 | L(1_S) = f(S) − f(∅), L(c·w) = c·L(w) for c ≥ 0 (MatroidOptimization §4.2); −f submodular, so L concave (§4.4), hence superadditive; Σ f(e_i) ≤ L(Σ 1_(e_i)) ≤ L(b·1_p) = b·f(p) | holds | none |

## Verified sound

- Principles: no route-specific shortcut, no re-planned roadmap, no algorithm, no copied passage, no machine path, pull-request number or process word in the README; the plan declares no gap and the README has no "must provide" line.
- Sources, the seeded sample (15 targets: 1.1–1.5, 2.7, 2.10, 2.11, 3.13–3.17, 4.18, 4.19) and the 4 others: all 377 declaration names of the 19 Locator lines exist in the files named (65 files of the library's SAM folder read at commit 25d68c0; none contains `sorry`, `admit`, `axiom` or `native_decide`). I read the statement of every theorem and definition a sampled section states and compared hypotheses, quantifier order and constants: no difference beyond C03. Witnesses: `OAI26lib` (SAM/Spec.lean) lines 20–31, (SAM/Rig.lean) lines 108–121 and 159–178, (SAM/Port.lean) lines 38–53, (SAM/Sampling.lean) lines 69–74 and 90, (SAM/Cue.lean) lines 30–41 and 101–106, (SAM/Cool.lean) lines 25–31, 80–81 and 173–175, (SAM/Transfer.lean) lines 24–33 and 73–88, (SAM/Twist.lean) lines 110–115, (SAM/Scorecard.lean) lines 31–32 and 109–117, (SAM/March.lean) lines 116–119, (SAM/Traverse.lean) lines 150–157, (SAM/Dawn.lean) lines 109–111 and 127–130, (SAM/Hinge.lean) lines 42–46 and 94–96, (SAM/Phase.lean) lines 71–76.
- The manuscript's locators (compared, never used): §11.1 on p. 294, Definitions 11.3 and 11.4 and (11.1) on p. 295, Theorem 11.6 on p. 296 with the rank hypothesis before it, Definitions 11.11 and 11.12 on p. 301, 11.13 on p. 302, 11.14 and 11.15 on p. 305, Lemma 11.16 on p. 307, Definition 11.19 on p. 309, 11.20 on p. 312, 11.21 on p. 313; |X| ≤ 10, K ≥ 10 and the tiled law on pp. 294–295 (`OAI26TSF` lines 14648, 14659, 14675, 14689, 14707, 14733, 14988, 15027, 15051, 15211, 15220, 15290, 15432, 15571, 15589). All eleven agree with the README and the manifest.
- Supplier citations: 66 distinct citations (section and clause) of the six suppliers resolved at the heads of their designs on the board; I read the clauses the sampled routes rely on (HyperfiniteLengthCategoriesPartII 1.1, 2.7(d), 3.8(e), 4.11(e), 4.12(b)–(d), 4.13(c)–(e); HyperfiniteLengthCategoriesPartIV 1.2, 1.4(d) with its Check on associativity, 3.10(a)–(c), 3.11(a), (c), (d); HyperfiniteLengthCategoriesPartVI 2.6(a)–(c), 4.13(a), (b), (e); SamplingFromExpandingNets 1.1(a), 1.5, 1.6(c), 1.7(a), 2.8(a), (b), 2.12, 2.15(b), 3.18(a), (b), (e), 4.20(a), (c)). Sampling(c, V) of SamplingFromExpandingNets 1.7(a) with 1.5(c) is, clause for clause, the unfolded statement of 4.19(b).
- Comparisons: MatroidOptimization §§4.2 and 4.4, CATZeroSpaces §1.1 and SamplingAndDiscreteFourierAnalysis Layer 2 on main; MetricPoincareInequalities §§2.5(c), 2.6(b), (f), 2.7(d), 3.8(b)–(d) with the constant 96K + 16 = 9,616; ContinuousRankLatticesAndFiltrationsPartII §4.5; the homonyms of ExtractionOfGaussianFlagsPartV; NeedsSampling, §21(e) of ObstructionToMixingPartIII. Each states what the README says of it.
- Library names at the pin: `finProdFinEquiv` (Mathlib/Logic/Equiv/Fin/Basic.lean), `Fintype.equivFin` (Mathlib/Data/Fintype/EquivFin.lean), `Equiv.addLeft` and `Equiv.addRight` (the additive forms in Mathlib/Algebra/Group/Units/Equiv.lean). The pins of the plan equal those of the roadmap repository's manifest. Neither pinned library has hyperfinite length categories, flags at a scale or the Lovász extension.
- Duplication and ownership: searches of main and of the open roadmap pull requests for the twist inequality, the decrement chain, tremolos, the price of a toll and the one-row theorem find nothing; "expanding net" and this roadmap's name occur only in MetricPoincareInequalities, as a consumer note.

Overlap check: read MetricPoincareInequalities, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartXII, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII; nothing shared (MetricPoincareInequalities owns the finite Poincaré arguments, which this roadmap compares and does not restate).

- Supplier order. The dependency check:

      candidate: SamplingFromExpandingNetsPartII is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
      depcheck: 137 roadmaps, 667 edges, 0 problem(s)

  The section check:

      sections: 0 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

  No UPWARD or CYCLE line. By reading: every section has a *Needs:* line; the internal needs run 1.1 → 1.2 → 1.4, 1.3 → 1.4, 1.5; Layer 2 on Layer 1; Layer 3 on Layer 1 (not on Layer 2); 4.18 on 2.12 and Layer 3; no cycle. The roadmaps compared (MetricPoincareInequalities, MatroidOptimization, CATZeroSpaces, ContinuousRankLatticesAndFiltrationsPartII, SamplingAndDiscreteFourierAnalysis) are on no *Needs:* line, and no route uses them.
- Completeness: 19 sections, each with hypotheses, a route, a *Needs:* line, a locator and a status; 33 Checks and 5 convention witnesses, each recomputed (the table above carries the values), each true and each able to fail for a named wrong variant or degenerate case. The layers are named by their mathematics and their order is forced by the lines above.
- Headline theorems: the sampling theorem 4.19(b), the twist inequality 1.5, the one-row theorem 2.12(c). A design has no Lean file; elaboration and the one-tactic probe do not apply at this stage.
- Downstream use: the sampling theorem 4.19(b) (the filed headline; NeedsSampling of ObstructionToMixingPartIII §21(e)), 9 clauses: scale, signature, length category → HyperfiniteLengthCategoriesPartII 1.2 and HyperfiniteLengthCategoriesPartIII 1.2, 2.4; clock, fast → SamplingFromExpandingNets 1.1; Port → SamplingFromExpandingNets 1.6(c); dim V ≼_d 1 → HyperfiniteLengthCategoriesPartIII 3.9 with HyperfiniteLengthCategoriesPartII 1.1; I, D, P, ε, a with [q^a] small → HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategoriesPartII 2.6, 2.7; menu and solving → SamplingFromExpandingNets 1.5(b), (c); rig and laser → SamplingFromExpandingNets 1.4; X^k, run_k, the embedding f → SamplingFromExpandingNets 1.5(a), HyperfiniteLengthCategoriesPartIII 3.12, 4.15; the kernel bound → this roadmap, 4.19(a), 4.18(c).
- Downstream use: the one-row theorem 2.12(c), 6 clauses: fast clock, OK(c, P) → 2.6(d); short I and D → 2.12; Supply(c, V) → SamplingFromExpandingNets 3.18(e); draw of plays → 2.9(c); rig with a laser whose input embeds in V → SamplingFromExpandingNets 1.4, 2.11(a); the bound on u-stable U → 2.12(a), (b).

Filed text: 26 sections compared; departures: none

- The 26 are Scope, the statuses, "Owned elsewhere; notation", the manuscript paragraph, §§1–19, "Why it matters", Known sources and the licence class. The citations the filed *Needs:* lines of §§3, 5, 10, 11 and 17 give to MatroidOptimization, SamplingAndDiscreteFourierAnalysis and MetricPoincareInequalities are carried in the Comparison lines and in the Scope, since the filed Classification lines themselves say the routes do not use them; the slip "minus b" in the filed route of §16(b) is written "minus res(q)·b". Every status is T1, as filed.

Source independence: 9 passages compared with 2 sources (the docstrings of Cue, Ticketed, Menu, Menu.Solves, Elastic, Expands, Port, Beat and Rig in `OAI26lib`; the statement of Theorem 11.6 and the rank hypothesis in `OAI26TSF`), none shared (longest common run 5 words, "seed of H fair bits" apart from formulas); largest share OAI26lib, 19 of 19 Locator lines; contents compared with the file list of its SAM folder: independent (a section gathers one to four files, in the order the needs force, and the Lean files carry no prose to follow).

Research link: the headline is the formal counterpart of Theorem 11.6 "Sampling" of OpenAI, Finiteness of Tate–Shafarevich groups of abelian varieties over number fields (preprint, 2026), one step of that collection's proofs on zeros and ranks of elliptic L-functions and on finiteness of Ш; rests on the README's Summary and comparison of 4.19 and on `OAI26TSF` §11.1.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI mathematics collection, which carries every headline here (SAM/Sampling.lean, read at commit 25d68c0; unrefereed). Field: mathematics (linear algebra in length categories, expansion), passed. No source author matches the pull request's author.

## Not verifiable

- That the collection's Lean files compile: nothing was built here or by me. "Proved in the collection's Lean development" rests on reading the files as text (closed terms, no `sorry` or `axiom` by search).
- The proofs inside the Lean files were not read line by line; for the sampled sections I checked the README's routes as mathematics (the table) and the statements against the declarations.
- The six supplier designs are open on the board and not accepted: their ids and clause letters were resolved at today's heads and can still move.
- Elaboration: not available (this lane does not elaborate), and a design has no `Suggested.lean`.
- Ownership against open roadmap pull requests was checked through the search of their heads, not by reading each of the 139 listed.
- Automatic checks set aside as false positives: the seven cross-roadmap citations reported as found nowhere (the five HyperfiniteLengthCategories parts, SamplingFromExpandingNets, ObstructionToMixingPartIII) are packages on the board, read there.

## Source issues

- none

## For the human reviewers

- The plan's proposed names for the targets (for example `Screen.Paint`, `tally`, `Cue.cash`, `sampling`) are the declaration names of the formal library of openai/math (Apache-2.0); a later `Suggested.lean` that keeps names and statements would be adapted from it.
- Both sources are machine-written and unrefereed; the status "proved" of every section rests on that library's files read as text at commit 25d68c0, which nobody on this project has built.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "04aea150c8cbebe6ec54adf9e02caa7455dbe127", "job": "REV-DESIGN-SamplingFromExpandingNetsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
