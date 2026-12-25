<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45608#issuecomment-8075151206 -->
Review (claude) of 78b75b0

Verdict: accepted

**Source independence:** 19 statements and 13 prose passages (8 docstrings of OAI26lib, 5 passages of OAI26TSF §11.1) compared with 2 sources, none shared beyond names of objects; largest share OAI26lib, 19 of 19 Locator lines (371 names) against about 15 printed locators of OAI26TSF; contents compared with OAI26lib: it is a set of Lean files with no table of contents, the 19 sections group 1 to 4 files each and their order is forced by the needs: independent.

**Research link:** 4.19(b) is the formalised form of Theorem 11.6 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", §11.1, and is the hypothesis of the mixing veto used toward the central-line, rank and Tate–Shafarevich statements for elliptic curves and abelian varieties; rests on the README Summary and on OAI26TSF pp. 294–296, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for OAI26lib, the OpenAI collection's library, whose `sampling`, `Good.twist` and `phase` I read at commit 25d68c0; no refereed source states the headlines. Field test passed: mathematics (linear algebra in length categories).

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: I found no false, vacuous or unowned statement and no departure from the filed text. Every sampled section was compared with the declarations it restates in the collection's formal library (38 files fetched, 371 declaration names resolved, the signatures of the sampled sections read), the Checks were recomputed, and `Suggested.lean` elaborates with no message and rightly declares nothing. There are four small corrections (an instance hypothesis on the number of rows that three sections leave implicit, a Check that needs 0 ≤ p ≤ 1, a Check worded as a two-sided estimate, a Check that tests nothing) and two format notes, none blocking. The six supplier roadmaps are board designs whose READMEs could not be opened here; their citations were resolved against their filed texts.

## C01 — Sections 3.14–3.16 and 4.19(a) use choirs of m rows without saying that [m] is G-small

A reader who takes 4.19(a) by itself sees "res(m) ≤ b²" and a map run_k(T_a) into Z^m with no hypothesis on m, while the route of (a) applies 3.13(c), which does ask that m be G-moderate. The library has the hypothesis as a standing instance: `Cue`, `Rig.tip`, `Rig.tip_covers`, `tally` and `Cue.cash` are all declared under `[G.Small (HFin m)]` (OAI26lib, SAM/Cue.lean, SAM/Scorecard.lean and SAM/Sampling.lean, the `variable` line above `Can`), `Cue.cash` passes `mod_fin G m` to `cool_end`, and `Rig.run` needs the instance for Z^m to exist (SAM/Rig.lean). The README states it in 3.13(c) and in the theorem of 3.17 ("[q], [qm] and [m] G-small") but not where cues are defined (3.15), in 3.14(c)–(d), in 3.16 (where q = 0 is allowed, so "[qm] G-small" does not give it) or in 4.19(a). No stated result becomes false, because run_k and Z^m come from SamplingFromExpandingNets §1.5 with that hypothesis; the smallest change is one clause, "[m] G-small", in the opening sentence of 3.15 (and the same words in 3.14(c), 3.16 and 4.19(a)), or one line in the Conventions saying that a choir of m rows always has [m] G-small.

## C02 — The Check of 3.15 holds only for 0 ≤ p ≤ 1

The Check "One row, one step" says that for m = 1 the expectation over cool(p, 1, i) of dim(band(j, i) ⊓ U) is res(p)·dim(band(i − 1, i) ⊓ U). In 3.15 p is any element of ℝˢ, and 3.13 clips p to [0, 1]: for p = 2, k = i = 1 and U = ⊤ the chain moves surely, the left side is dim(band(0, 1)) = dim X, and the right side is 2·dim X. The clause it cites, 3.13(a), has the hypothesis 0 ≤ p ≤ 1, and every use of the formula (4.18(b), where p is a laser's fraction) has it too. Add "for 0 ≤ p ≤ 1" to the Check.

## C03 — The last Check of 3.13 states an upper bound as an order of magnitude

"The stop left after m steps is of the order of the square root of m, not of k" reads as a two-sided estimate, and (c) gives only E res j ≤ √(res m): for p = 1 and k = m the chain reaches 0 surely and the stop is 0. Writing "at most of the order of the square root of m" makes the sentence what (c) proves. (The first half of the Check is right as the previous Check defines its terms: the number B of decrement steps has mean p·m = k.)

## C04 — The Check of 2.9 holds for every definition of the twisted play

For the zero ray both sides of 2.9(b) are fill_(eval a)(F), whatever reverb does with w₂ (a sign error, w₁ in place of w₂, z² in place of z all pass), so the Check cannot tell the definition from a wrong one. One that could fail, and that I computed from the phase law of the rig (OAI26lib, SAM/Rig.lean, field `phase`): for a ray whose second meter is a constant n on the control pages, eval(reverb(a, w, z)) = v(z·n)∘eval(a), so every fill on the right of (b) equals fill_(eval a)(F), v(z·n) being invertible; a definition with w₁ in place of w₂ does not give this identity. The author may prefer to keep the zero ray and label it as the degenerate case.

## N01 — Supplier ids on the Needs lines carry no section sign

The house style writes `OtherRoadmap §1.3`; the *Needs:* lines and the Dependencies paragraphs write `SamplingFromExpandingNets 1.3`, one id per item after the full name. I tested the form on a roadmap that exists (a test copy of the README citing `MatroidOptimization 9.9`): the section check reports it exactly as it reports `MatroidOptimization §9.9`, and the dependency check counts the edge, so no edge is lost by the form. Add the signs when the six suppliers have folders the checks can open.

## N02 — In the route of 3.14(d), "k = S" reuses the letter of the number of columns

3.14 has k columns and k < M; the last sentence of the route of (d) sets the parameter k of 1.5 to S, one line after calling it κ. Write "κ = S".

## Questions for the author

- The ids k.n of the six suppliers (SamplingFromExpandingNets 1.1–4.21; HyperfiniteLengthCategories and its Parts II, III, IV and VI) are those of their designs. I could not open those READMEs: the board checkout holds only their filed texts, and no head is listed for them. Do the designs keep the layer boundaries of the filed texts (for SamplingFromExpandingNets: §§1–7, 8–15, 16–18, 19–21)? I checked each cited section against the filed text of its roadmap under that assumption.

## Verified sound

**Elaboration.** `lake env lean` on `packages/SamplingFromExpandingNetsPartII/Suggested.lean`, from the content checkout: exit 0, no output (no `sorry`, no warning). The file has one import (`Mathlib.Analysis.Real.Hyperreal`, which exists at the pin), one module docstring, an empty namespace, no declaration, no `set_option`. The one-tactic probe and the `#check` comparison have nothing to act on.

**Headline theorems.** From the Summary: the sampling theorem (4.19(b)), the twist inequality (1.5), the one-row theorem (2.12(c)); the docstring also names the transfer theorem (2.11(b)), marches and rows by induction (3.17, 4.18(c)) and cash (4.19(a)). None is statable at the pins: each is about flags of objects of a length category at a scale, and neither pinned library has internal types, scales, residue fields at a scale, length categories or flags (pinned Tau Ceti: the only hit for "hyperfinite" is `TauCeti/RingTheory/TraceFunctional/CommutingSquare.lean`, the operator-algebra homonym; Mathlib's `Hyperreal` is a germ field with no internal types). The docstring says so for each headline with the missing carriers. Nothing is stated in their place, which is right: a structure of parameters would be a stand-in. The docstring's remark that 3.13(b) is statable against Mathlib but is a step of a route, not a headline, is correct (it is `Cool.Std.tail` in the library).

**Library names at the pin.** `finProdFinEquiv` (`Mathlib/Logic/Equiv/Fin/Basic.lean`, sends (i, j) to j + n·i, so (j, t) ↦ t + m·j as the Conventions say; the library's `stack` uses its inverse, SAM/Scorecard.lean); `Equiv.mulLeft`/`Equiv.mulRight` with their additive forms `Equiv.addLeft`, `Equiv.addRight` (`Mathlib/Algebra/Group/Units/Equiv.lean`); `Fintype.equivFin` (`Mathlib/Data/Fintype/EquivFin.lean`). The README backticks no name of its own.

**Sources, the sample.** OAI26lib: I read SAM/Sampling.lean from the cache and fetched the 37 other files the Locator lines name through the sources service (same key, manifest unchanged): Spec, Rig, Port, Mask, Paint, Ink, Walls, Return, Bend, Fill, Overlap, Traverse, Twist, Axle, Augment, Ray, SeedRay, Dawn, Merge, Temper, Reverb, Score, Transfer, Hinge, BarrierStd, Barrier, Pivot, Rise, Phase, Cool, Keyboard, Strum, Chords, Tremolo, Cue, Scorecard, March, Start. All 371 declaration names of the 19 Locator lines exist in the file named. None of the 38 files contains `sorry`, `admit` or an `axiom`, as the Conventions claim. For the 15 sampled sections I compared the README statement with the signature of each declaration, hypothesis by hypothesis (table below). OAI26TSF: §11.1 begins on printed p. 294 (line 14648), the bound |X| ≤ 10 is there (line 14675), Definitions 11.3–11.4 and (11.1) with K² are on p. 295 (lines 14678, 14693, 14707), the rank hypothesis and Theorem 11.6 on p. 296 (lines 14724–14736), Definitions 11.11 and 11.12 on p. 301, 11.13 on p. 302, 11.14 and 11.15 on p. 305, Lemma 11.16 on p. 307, Definition 11.19 on p. 309, 11.20 on p. 312, 11.21 on p. 313; the running heads print the same page numbers as the positions (p. 295, p. 296 read). The seven differences (i)–(vii) of 4.19 agree with the text: a query and a seed of H fair bits with p|X| − E rank M/N ≤ h + d^(−a); the hypothesis p|V| − |ΔV| ≤ h on subobjects passing a threshold test; the tiled law; K ≥ 10.

**Adversarial table** (sampled sections, headlines, and the sections a remark touches).

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1(d) walls, both signs | x = indicator of p, u = 1, n = 1 | positive: pair(F, 1_(s(p))) = moment(F, s(p)); negative: flag painted by −x has cuts ⊤ (t ≤ −1), s(¬p) on (−1, 0], ⊥ after = shift(1_(s(¬p)), −1); pair = moment(F, s(¬p)) − tr F on both sides | holds; matches `Paint.rise`, `Paint.fall` ([n] small, x ≤ n, 0 ≤ u moderate) | none |
| 1.1 Check, cuts with ≤ | t < x in place of t ≤ x | cut at t = 0 is s(p), not ⊤; at t = 1 it is ⊥ | Check true and separates | none |
| 1.2 plane witness (Conventions and Checks) | dim V = 2, lines u, v, w | 1_w + 1_u: ⊤ on (0, 1], w ⊓ u = ⊥ on (1, 2] = const_1; ret(1_w) = shift(M, 1) = 1_v; width = 0 + 1 = 1; energy = 1 + 1 − 0 = 2 = 2·width; (c): 0 ≤ pair(1_v, M) = 1 − 1 = 0; ‖M‖² = 0 − (1 − 2) = 1 = ‖P‖²; 1_w + (P + M) = 1_w ≠ 1_v | (b), (c), (d) hold, two with equality; the return is not X + (p + m) | none |
| 1.3 fill | f = 0; f injective; rank-one f on a plane, kernel ℓ | fill_0 = tr X − moment(X, ⊤) = 0; fill = tr X; fill(1_ℓ) = 1 − 1 = 0, fill(1_w) = 1 − 0 = 1, fill(const_1) = 2 − 1 = 1; with a complement in place of the kernel fill(1_ℓ) would be 1 | holds; (b) constants: ‖1_U‖ ≤ ‖1_U‖² + 1/4 ≤ dim V + 1, two moment differences give 2 + 2 dim V; (c): moment(X, U) + moment(X, ker f) ≤ dim(U ⊓ ker f) + tr X. Matches SAM/Fill.lean line by line | none |
| 1.5 twist inequality (headline) | zero pairs, k = η = 0, one tap at delay 0, F = 1_U | sees (0, 0, 0, 0): f(⊤) ≤ ⊤, f(⊥) = ⊥; both sides dim f(U) | consistent; hypotheses equal those of `Convolution.Good.twist` (I small, good datum, two axes, k moderate, 0 ≤ e ≺_q 1, two Sees with ±k, dim X ≼_d 1, oak); `Sees` is f_i(p_t) ≤ q_(t − k·d_i − e) | none |
| 2.6 seed rays | P = 2; offset P in both meters | readings ≤ 2PM·3P = 6P²M = 24M ≤ 40M; law: |2PM(x − z − y)| ≤ 2P, floors add at most 2: 6 ≤ 40; resolution 2PM(x_i − y_i) ≤ M + 1 ≤ 2M; wrong offsets give −2P²M = −8M, not within 40 | holds; `OK.bills`, `OK.pose`, `OK.resolution`, `initial P = 10P²` | none |
| 2.7 first payout | F = 0; the constant K₀; the absorption step | F = 0: 0 ≤ h and 0 ≤ h + ε; fee ≤ ρ(R²P + 1/4 + P + 1/4) ≤ ρΛ; t ≤ ε + t²/ε since t²/ε − t + ε = (t − ε/2)²/ε + 3ε/4; (c): res(p)·z ≤ avg fill + h − κ + P²Q and res(p)(tr F − z) ≤ κ add to the claim | holds; K₀ is `headFactor` verbatim in value; hypotheses of `Rig.laser_fee`, `Rig.dawn` (I, D small, hyperfinite, nonempty) | none |
| 2.8 merge and temper | q = 2 slots; sizes | merge(W, (b₀, t)) has coefficients (b₀ + 1, t + 1) = test(W, b, 1, t + 1); overlay bound q·S·(n + 1)·B·M; bend gives avg ≤ res(P)/res(S) + 2 res(B) res(P)/res(n) | holds; `merge_write`, `test_succ`, `Rig.temper` | none |
| 2.9 reverb, marks, push | zero ray; midpoint directions | zero ray: both sides equal (see C04); mark = res(p)·tr − avg fill is midpoint concave (fill convex); Lipschitz constant 2 + 2 dim X + res p (1 + dim X) | holds; `Rig.Laser.pay`, `mark_elastic`, `fee_elastic`, `push`; `Elastic` has no legality field, as the README says | C04 |
| 2.10 hinge moves and bisection | ticket weights; K = 100; L = 2, b = (1, 0); L = 1 | 4·edge = 2a + b + D from weights 1/2, 1/4, 1/4; 200(6V₁ + 4D) + 2V₁ = 1202V₁ + 800D ≤ 1202(2a + 2b) + 800D ≤ 2404(2a + b + D) = 9616·edge; target = 2, pivot(0) = 1 < 2, pivot(1) = 2 not < 2; pivot(0) = 0, target = b₀. Swap: bit 1 sends v to p_j(v), bit 0 to p_j⁻¹(v), each with weight 1/2: gap = edge(p, A) | holds; `Hinge.cost`, `residual`, `hinge`, `mild`, `Barrier.fixed_vertex` (s ≤ n, side bit iff k < s), `Std.hit` | none |
| 2.11 transfer | the constant; the two growth bounds | 8K·res(ρ^L)·4 = 32·res(ρ^L)·K; ρ^L ≥ 2^(−L) gives factor ≥ 32/d; ρ^(2·10⁶) ≤ e⁻¹ < 1/2 gives q < (2/ρ^L)^(2·10⁶) = (64/factor)^(2·10⁶) | holds; `transfer` has exactly the README's hypotheses (fast, expansion, dim V, legality, diag for s < Q, weak with 8 and 8, 0 ≤ K ≼_d 1, bound on held flags within [0, 1]) | none |
| 2.12 one-row theorem (headline) | U = ⊥; p = 0; U = ⊤, h = 0, p = 1 | 0 ≤ h + ε; −avg dim ≤ 0; mean rank ≥ dim X − ε up to a negligible error; ε/2 + K′·res P ≤ ε | holds; `phase` (OK, Short I, Short D, Supply, 0 < ε, 1 ≼_d ε; rig, laser, Embeds X V, stable U) | none |
| 3.13 decrement chain | n = 0; one step; unclipped; p = 1 | (1 − p)(y + p)² + p(y + p − 1)² = y² + p(1 − p); unclipped E j² = (i − np)² + np(1 − p) ≤ (i − np)² + n; (c): (E res j)² ≤ res(m) ≤ b²; p = 1, k = m: stop 0 | (b), (c) hold; `Cool.Std.tail`, `cool_end` (0 ≤ p ≤ 1, m moderate, k ≤ pm) | C03 |
| 3.14 columns | k = 2; the notes; note_j = M − j instead | dim left(1) = dim X, band(1, 2) = column 1, dim = 2 dim X − dim X; wall(note, M − j) = {c < j}; with M − j it is {c ≤ j}; res(S)·Σ cost = −pair(F, up) − pair(strum F, down) ≤ dim X^k/2; slots see (P, 0, κ, 0) for both signs of κ | holds; `band_bound`, `band_last`, `band_key`, `cost_low` and `finds` (within [0, 1], dim X^k ≼_d 1, k < M), `tremolo_fill` (dim X^k ≼_d 1, oak) | C01, N02 |
| 3.15 cues and heat | m = 1 with p ∈ [0, 1] and with p = 2; stops j ≤ i and j > i | p ∈ [0, 1]: (1 − p)·0 + p·dim(band(i − 1, i) ⊓ U); p = 2: left dim X, right 2 dim X; j ≤ i: dim Pt − stock_U(j) on both sides; j > i: ≤ 0 against 0; tip constant (1 + dim) + (2 + 2 dim) = 3 + 3 dim | statements hold; `Cue`, `Ticketed`, `Rig.tip_lip`, `Cue.tip`, `Cue.base`, `Rig.tip_covers` | C01, C02 |
| 3.16 stacks and tally | q = 0; q = 2, m = 3 | q = 0: dim(band(i, i) ⊓ U) − 0 = 0; index 4 = 1 + 3·1 is row 1 of Λ₁; E dim(band ⊓ U) − avg dim run ≤ v(q) − v(0) on {j ≤ i} | holds; `tally` (0 ≤ p ≤ 1, res q ≼_d 1) | C01 |
| 3.17 marches | row count | res(q)·res(m) = res(qm); hypotheses of `Site.March.cue`: [q], [qm], [m] small, fast, 0 ≤ p ≤ 1, k < M, dim V ≼_d 1, X^k embeds, cue | holds | none |
| 4.19(a) cash | U = ⊤, i = k; p = 1, k = m | E dim band(j, k) = dim X^k − E res(j)·dim X ≥ dim X^k − b dim X; dim run(⊤) = dim X^k − dim ker; bound h + √(res m)·dim X against res(m)·dim X | holds; `Cue.cash` | C01 |
| 4.19(b) sampling theorem (headline) | a = 0; k = 0; quantifier order; ε not negligible | a = 0: k ≤ p ≤ 1, b ≥ 1, dim ker ≤ dim X ≤ b dim X; k = 0: dim X⁰ = 0; jδ = ε/2; if every seed exceeded the bound the average would, giving ε/2 ≺_d 1 | holds; the statement is `Sampling` (SAM/Spec.lean) with `Port` (2^50 ≤ h′ ≤ q, 2^40·s′ ≤ h′, sizes 2^h′ and 2^s′, constant 100) and `Menu.Solves` clause by clause, the menu before k, X, Z, r, p, h, f, b | none |
| Summary: "ε not negligible" | ε > 0 | not (ε ≺_d 1) is 1 ≼_d ε for ε > 0 | agrees with 4.19(b) | none |

**Downstream use.**
- Downstream use: the sampling property that ObstructionToMixingPartIII §21(e) assumes (taken from the Downstream consumers section and from the filed texts of ObstructionToMixing and InterpolationAtRetainedPlacesPartV), 9 clauses: scale, signature, length category at a scale → HyperfiniteLengthCategoriesPartII §2.6 and HyperfiniteLengthCategoriesPartIII (its filed §4); clock, fast → SamplingFromExpandingNets §1.1; Port(c, V) → SamplingFromExpandingNets §1.6(c); dim V ≼_d 1 → HyperfiniteLengthCategoriesPartIII §3.9 and HyperfiniteLengthCategoriesPartII §1.1; short I, D, P, ε, a → 4.19(b) with HyperfiniteLengthCategories §3.6 (its filed §6); menu → SamplingFromExpandingNets §1.5; rig and laser → SamplingFromExpandingNets §1.4; embedding X^k → V → SamplingFromExpandingNets §§1.5 and 2.11(a); the kernel bound → 4.19(b). The property itself is SamplingFromExpandingNets §1.7(a), and 4.19(b) says in its last sentence that it proves it for every scale, signature, length category, clock and object, which is the form the consumer assumes.
- Downstream use: the twist inequality as used in 2.9(b) and 3.14(d), 8 clauses: good datum, responses, lanes → SamplingFromExpandingNets §4.20; beats → SamplingFromExpandingNets §1.3(a); opposite pairs and returns → 1.2; fill → 1.3; oaks and seeing → 1.5; ≤ₐ_d and averages over Time → HyperfiniteLengthCategoriesPartII §§1.1, 4.12 and SamplingFromExpandingNets §4.19. Both uses supply every clause (2.9(b): slack unit·B ≺_q 1; 3.14(d): slack 0).
- In Lean: none of these is writable at the pins (no carrier), as the docstring says; no test statement could be written.

**Supplier citations.** The six suppliers are read in their filed texts in the board checkout; "filed §n" is the family's section n, which the Conventions map to the id k.n. Each row was checked for the section and, where the route names a clause, for the clause (67 clause checks, among them SamplingFromExpandingNets §8(a) gap(A, A∘e) ≤ 6gap(A, B) + 4gap(B, B∘e), §14(a) the start within ≺_(res S) 1 for length L, §1 with g ≤ L and L infinite; HyperfiniteLengthCategoriesPartIV §9(b) X + 0 = X and §11(a)).

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | SamplingFromExpandingNets 1.3 | filed §3 | yes | Beats, screens, readers |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.12 | filed §12 | yes | Residue sums and averages at a sca |
| 1.1 | HyperfiniteLengthCategoriesPartII 4.13 | filed §13 | yes | Telescoping over internal subsets |
| 1.1 | HyperfiniteLengthCategoriesPartIII 3.9 | filed §9 | yes | Objects, elements and subobjects |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.1 | filed §1 | yes | Grains |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.2 | filed §2 | yes | Flags |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.3 | filed §3 | yes | Cutwise operations; the lattice of |
| 1.1 | HyperfiniteLengthCategoriesPartIV 1.4 | filed §4 | yes | Combining scores; the cone operati |
| 1.1 | HyperfiniteLengthCategoriesPartIV 2.5 | filed §5 | yes | The mesh measure; pieces |
| 1.1 | HyperfiniteLengthCategoriesPartIV 3.10 | filed §10 | yes | Supermodular lifts; moments and th |
| 1.1 | HyperfiniteLengthCategoriesPartIV 3.11 | filed §11 | yes | Cone identities, bounds, filtered  |
| 1.2 | HyperfiniteLengthCategoriesPartII 4.12 | filed §12 | yes | Residue sums and averages at a sca |
| 1.2 | HyperfiniteLengthCategoriesPartIV 1.4 | filed §4 | yes | Combining scores; the cone operati |
| 1.2 | HyperfiniteLengthCategoriesPartIV 3.9 | filed §9 | yes | The joint frame of two flags |
| 1.2 | HyperfiniteLengthCategoriesPartIV 3.10 | filed §10 | yes | Supermodular lifts; moments and th |
| 1.2 | HyperfiniteLengthCategoriesPartIV 3.11 | filed §11 | yes | Cone identities, bounds, filtered  |
| 1.2 | HyperfiniteLengthCategoriesPartVI 2.5 | filed §5 | yes | Identities and order |
| 1.2 | HyperfiniteLengthCategoriesPartVI 2.6 | filed §6 | yes | The metric, the four-point estimat |
| 1.2 | HyperfiniteLengthCategoriesPartVI 3.10 | filed §10 | yes | Volume views; fine and unit points |
| 1.2 | HyperfiniteLengthCategoriesPartVI 4.13 | filed §13 | yes | Midpoints, quadrilateral gaps, rec |
| 1.3 | HyperfiniteLengthCategoriesPartIII 3.12 | filed §12 | yes | Maps, images and kernels |
| 1.3 | HyperfiniteLengthCategoriesPartIV 1.3 | filed §3 | yes | Cutwise operations; the lattice of |
| 1.3 | HyperfiniteLengthCategoriesPartIV 2.6 | filed §6 | yes | Layer lifts |
| 1.3 | HyperfiniteLengthCategoriesPartIV 2.7 | filed §7 | yes | Trace, distances, leakage |
| 1.3 | HyperfiniteLengthCategoriesPartIV 3.10 | filed §10 | yes | Supermodular lifts; moments and th |
| 1.3 | HyperfiniteLengthCategoriesPartVI 2.6 | filed §6 | yes | The metric, the four-point estimat |
| 1.3 | HyperfiniteLengthCategoriesPartVI 3.10 | filed §10 | yes | Volume views; fine and unit points |
| 1.3 | HyperfiniteLengthCategoriesPartVI 4.13 | filed §13 | yes | Midpoints, quadrilateral gaps, rec |
| 1.4 | HyperfiniteLengthCategories 4.10 | filed §10 | yes | Legality on internal types |
| 1.4 | HyperfiniteLengthCategoriesPartII 2.7 | filed §7 | yes | Legal residue families; small type |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.12 | filed §12 | yes | Residue sums and averages at a sca |
| 1.4 | HyperfiniteLengthCategoriesPartII 4.13 | filed §13 | yes | Telescoping over internal subsets |
| 1.4 | HyperfiniteLengthCategoriesPartIV 3.10 | filed §10 | yes | Supermodular lifts; moments and th |
| 1.5 | SamplingFromExpandingNets 1.1 | filed §1 | yes | Clocks |
| 1.5 | SamplingFromExpandingNets 1.3 | filed §3 | yes | Beats, screens, readers |
| 1.5 | SamplingFromExpandingNets 4.19 | filed §19 | yes | The transform of a beat |
| 1.5 | SamplingFromExpandingNets 4.20 | filed §20 | yes | Short convolutions |
| 1.5 | HyperfiniteLengthCategoriesPartII 4.13 | filed §13 | yes | Telescoping over internal subsets |
| 1.5 | HyperfiniteLengthCategoriesPartIII 3.12 | filed §12 | yes | Maps, images and kernels |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.15 | filed §15 | yes | Hyperfinite products and meets |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.16 | filed §16 | yes | Codiagonal, hyperfinite sums and j |
| 1.5 | HyperfiniteLengthCategoriesPartIII 4.17 | filed §17 | yes | Weights and the dimension of a hyp |
| 1.5 | HyperfiniteLengthCategoriesPartIV 2.7 | filed §7 | yes | Trace, distances, leakage |
| 1.5 | HyperfiniteLengthCategoriesPartIV 3.11 | filed §11 | yes | Cone identities, bounds, filtered  |
| 1.5 | HyperfiniteLengthCategoriesPartVI 4.11 | filed §11 | yes | Hyperproducts of flags |
| 2.6 | SamplingFromExpandingNets 1.1 | filed §1 | yes | Clocks |
| 2.6 | SamplingFromExpandingNets 1.3 | filed §3 | yes | Beats, screens, readers |
| 2.6 | SamplingFromExpandingNets 1.4 | filed §4 | yes | Rigs and lasers |
| 2.6 | HyperfiniteLengthCategoriesPartII 1.1 | filed §1 | yes | Orders of magnitude |
| 2.6 | HyperfiniteLengthCategoriesPartII 2.6 | filed §6 | yes | The residue field and the residue  |
| 2.6 | HyperfiniteLengthCategoriesPartIV 3.11 | filed §11 | yes | Cone identities, bounds, filtered  |
| 2.7 | SamplingFromExpandingNets 1.1 | filed §1 | yes | Clocks |
| 2.7 | SamplingFromExpandingNets 1.3 | filed §3 | yes | Beats, screens, readers |
| 2.7 | SamplingFromExpandingNets 1.4 | filed §4 | yes | Rigs and lasers |
| 2.7 | HyperfiniteLengthCategoriesPartII 1.1 | filed §1 | yes | Orders of magnitude |
| 2.7 | HyperfiniteLengthCategoriesPartII 4.12 | filed §12 | yes | Residue sums and averages at a sca |
| 2.8 | SamplingFromExpandingNets 1.1 | filed §1 | yes | Clocks |
| 2.8 | SamplingFromExpandingNets 1.2 | filed §2 | yes | Balanced maps, decks, bit budgets |
| 2.8 | SamplingFromExpandingNets 1.4 | filed §4 | yes | Rigs and lasers |
| 2.8 | HyperfiniteLengthCategoriesPartII 1.1 | filed §1 | yes | Orders of magnitude |
| 2.8 | HyperfiniteLengthCategoriesPartII 4.12 | filed §12 | yes | Residue sums and averages at a sca |
| 2.8 | HyperfiniteLengthCategoriesPartVI 2.6 | filed §6 | yes | The metric, the four-point estimat |
| 2.9 | SamplingFromExpandingNets 1.1 | filed §1 | yes | Clocks |
| 2.9 | SamplingFromExpandingNets 1.2 | filed §2 | yes | Balanced maps, decks, bit budgets |
| 2.9 | SamplingFromExpandingNets 1.3 | filed §3 | yes | Beats, screens, readers |
| 2.9 | SamplingFromExpandingNets 1.4 | filed §4 | yes | Rigs and lasers |
| 2.9 | SamplingFromExpandingNets 1.5 | filed §5 | yes | Plays, choirs, menus; solving |
| 2.9 | SamplingFromExpandingNets 2.8 | filed §8 | yes | Distances, gaps, one round of goss |
| 2.9 | SamplingFromExpandingNets 4.19 | filed §19 | yes | The transform of a beat |
| 2.9 | SamplingFromExpandingNets 4.20 | filed §20 | yes | Short convolutions |
| 2.9 | HyperfiniteLengthCategoriesPartII 3.8 | filed §8 | yes | Extrema of legal families |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.11 | filed §11 | yes | Residue integrals at a scale |
| 2.9 | HyperfiniteLengthCategoriesPartII 4.12 | filed §12 | yes | Residue sums and averages at a sca |
| 2.9 | HyperfiniteLengthCategoriesPartIII 5.18 | filed §18 | yes | Telescoping maps over internal sub |
| 2.9 | HyperfiniteLengthCategoriesPartIV 3.11 | filed §11 | yes | Cone identities, bounds, filtered  |
| 2.9 | HyperfiniteLengthCategoriesPartVI 4.13 | filed §13 | yes | Midpoints, quadrilateral gaps, rec |
| 2.10 | SamplingFromExpandingNets 1.2 | filed §2 | yes | Balanced maps, decks, bit budgets |
| 2.10 | SamplingFromExpandingNets 1.6 | filed §6 | yes | Nets, expansion, ports |
| 2.10 | SamplingFromExpandingNets 2.8 | filed §8 | yes | Distances, gaps, one round of goss |
| 2.10 | SamplingFromExpandingNets 2.9 | filed §9 | yes | Lazy walks; gossip in law |
| 2.10 | SamplingFromExpandingNets 2.15 | filed §15 | yes | Gossip runs; consensus |
| 2.10 | HyperfiniteLengthCategories 2.5 | filed §5 | yes | Transfer and the quotation |
| 2.10 | HyperfiniteLengthCategoriesPartII 4.12 | filed §12 | yes | Residue sums and averages at a sca |
| 2.11 | SamplingFromExpandingNets 1.2 | filed §2 | yes | Balanced maps, decks, bit budgets |
| 2.11 | SamplingFromExpandingNets 1.6 | filed §6 | yes | Nets, expansion, ports |
| 2.11 | SamplingFromExpandingNets 2.8 | filed §8 | yes | Distances, gaps, one round of goss |
| 2.11 | SamplingFromExpandingNets 2.10 | filed §10 | yes | Telescoping at a clock; geometric  |
| 2.11 | SamplingFromExpandingNets 2.14 | filed §14 | yes | Midpoint programs |
| 2.11 | SamplingFromExpandingNets 2.15 | filed §15 | yes | Gossip runs; consensus |
| 2.11 | HyperfiniteLengthCategoriesPartII 1.1 | filed §1 | yes | Orders of magnitude |
| 2.11 | HyperfiniteLengthCategoriesPartII 4.12 | filed §12 | yes | Residue sums and averages at a sca |
| 2.12 | SamplingFromExpandingNets 1.1 | filed §1 | yes | Clocks |
| 2.12 | SamplingFromExpandingNets 1.2 | filed §2 | yes | Balanced maps, decks, bit budgets |
| 2.12 | SamplingFromExpandingNets 1.4 | filed §4 | yes | Rigs and lasers |
| 2.12 | SamplingFromExpandingNets 1.5 | filed §5 | yes | Plays, choirs, menus; solving |
| 2.12 | SamplingFromExpandingNets 2.9 | filed §9 | yes | Lazy walks; gossip in law |
| 2.12 | SamplingFromExpandingNets 2.11 | filed §11 | yes | Embeddings; expansion defects |
| 2.12 | SamplingFromExpandingNets 3.18 | filed §18 | yes | Towers; supply |
| 3.13 | HyperfiniteLengthCategories 2.5 | filed §5 | yes | Transfer and the quotation |
| 3.13 | HyperfiniteLengthCategoriesPartII 2.6 | filed §6 | yes | The residue field and the residue  |
| 3.13 | HyperfiniteLengthCategoriesPartII 4.11 | filed §11 | yes | Residue integrals at a scale |
| 3.14 | SamplingFromExpandingNets 1.1 | filed §1 | yes | Clocks |
| 3.14 | SamplingFromExpandingNets 1.3 | filed §3 | yes | Beats, screens, readers |
| 3.14 | SamplingFromExpandingNets 1.4 | filed §4 | yes | Rigs and lasers |
| 3.14 | SamplingFromExpandingNets 1.5 | filed §5 | yes | Plays, choirs, menus; solving |
| 3.14 | SamplingFromExpandingNets 4.19 | filed §19 | yes | The transform of a beat |
| 3.14 | SamplingFromExpandingNets 4.20 | filed §20 | yes | Short convolutions |
| 3.14 | HyperfiniteLengthCategoriesPartIII 4.15 | filed §15 | yes | Hyperfinite products and meets |
| 3.14 | HyperfiniteLengthCategoriesPartIII 4.16 | filed §16 | yes | Codiagonal, hyperfinite sums and j |
| 3.14 | HyperfiniteLengthCategoriesPartIII 4.17 | filed §17 | yes | Weights and the dimension of a hyp |
| 3.14 | HyperfiniteLengthCategoriesPartIV 3.10 | filed §10 | yes | Supermodular lifts; moments and th |
| 3.15 | SamplingFromExpandingNets 1.2 | filed §2 | yes | Balanced maps, decks, bit budgets |
| 3.15 | HyperfiniteLengthCategoriesPartII 3.8 | filed §8 | yes | Extrema of legal families |
| 3.15 | HyperfiniteLengthCategoriesPartII 4.11 | filed §11 | yes | Residue integrals at a scale |
| 3.15 | HyperfiniteLengthCategoriesPartIV 2.5 | filed §5 | yes | The mesh measure; pieces |
| 3.16 | HyperfiniteLengthCategoriesPartII 3.8 | filed §8 | yes | Extrema of legal families |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.11 | filed §11 | yes | Residue integrals at a scale |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.12 | filed §12 | yes | Residue sums and averages at a sca |
| 3.16 | HyperfiniteLengthCategoriesPartII 4.13 | filed §13 | yes | Telescoping over internal subsets |
| 3.16 | HyperfiniteLengthCategoriesPartIII 3.12 | filed §12 | yes | Maps, images and kernels |
| 3.16 | HyperfiniteLengthCategoriesPartIII 4.15 | filed §15 | yes | Hyperfinite products and meets |
| 3.16 | HyperfiniteLengthCategoriesPartIII 4.16 | filed §16 | yes | Codiagonal, hyperfinite sums and j |
| 3.17 | SamplingFromExpandingNets 1.2 | filed §2 | yes | Balanced maps, decks, bit budgets |
| 3.17 | SamplingFromExpandingNets 2.9 | filed §9 | yes | Lazy walks; gossip in law |
| 3.17 | SamplingFromExpandingNets 2.11 | filed §11 | yes | Embeddings; expansion defects |
| 3.17 | SamplingFromExpandingNets 2.14 | filed §14 | yes | Midpoint programs |
| 3.17 | SamplingFromExpandingNets 2.15 | filed §15 | yes | Gossip runs; consensus |
| 3.17 | SamplingFromExpandingNets 3.18 | filed §18 | yes | Towers; supply |
| 4.18 | SamplingFromExpandingNets 1.2 | filed §2 | yes | Balanced maps, decks, bit budgets |
| 4.18 | SamplingFromExpandingNets 1.4 | filed §4 | yes | Rigs and lasers |
| 4.18 | SamplingFromExpandingNets 2.11 | filed §11 | yes | Embeddings; expansion defects |
| 4.18 | SamplingFromExpandingNets 3.18 | filed §18 | yes | Towers; supply |
| 4.19 | SamplingFromExpandingNets 1.1 | filed §1 | yes | Clocks |
| 4.19 | SamplingFromExpandingNets 1.4 | filed §4 | yes | Rigs and lasers |
| 4.19 | SamplingFromExpandingNets 1.5 | filed §5 | yes | Plays, choirs, menus; solving |
| 4.19 | SamplingFromExpandingNets 1.6 | filed §6 | yes | Nets, expansion, ports |
| 4.19 | SamplingFromExpandingNets 1.7 | filed §7 | yes | The sampling and synchrony propert |
| 4.19 | SamplingFromExpandingNets 3.18 | filed §18 | yes | Towers; supply |
| 4.19 | HyperfiniteLengthCategoriesPartIII 3.12 | filed §12 | yes | Maps, images and kernels |

Other roadmaps, compared and not used: MatroidOptimization §§4.2 and 4.4 on main (the value at an indicator, positive homogeneity, convexity iff submodular: read, and the overlap argument of 1.4's Comparison recomputed); CATZeroSpaces §1.1 on main (midpoints with the CN inequality); MetricPoincareInequalities §§2.5(b)–(c), 2.6(b), (f), 2.7(d), 3.8(b)–(d) in its package (the constant (12K + 2)(2a + 2b) + 8K·D ≤ (96K + 16)·E is there, 9,616 at K = 100); ContinuousRankLatticesAndFiltrationsPartII §4.5 at its open head (opposite pairs in a CAT(0) cone); SamplingAndDiscreteFourierAnalysis §6.3 and ApproximateNashEquilibria §3.1 on main (the two homonymous sampling theorems). None of the roadmaps that may not be cited as suppliers is cited.

**Dependency check.**

```
depcheck: 138 roadmaps, 677 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The check sees none of the edges to the six suppliers, which have no folder in the content repository and no line in the merge order (see Not verifiable).

**Section check.**

```
sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Every section has a *Needs:* line; the internal needs are acyclic (1.2 → 1.1; 1.4 → 1.1–1.3; 1.5 → 1.2, 1.3; 2.6 → 1.1, 1.2; 2.7 → 1.3, 1.4, 2.6; 2.8 → 1.2, 2.6; 2.9 → 1.2, 1.3, 1.5, 2.6; 2.11 → 2.9, 2.10; 2.12 → 1.2, 1.3, 2.7–2.11; 3.14 → 1.1–1.3, 1.5; 3.15 → 1.3, 3.13, 3.14; 3.16 → 3.13–3.15; 3.17 → 3.14–3.16; 4.18 → 2.12, 3.13–3.17; 4.19 → 3.13–3.15, 4.18).

**Duplication audit.** By object, over main and the open heads: "twist inequality", "decrement chain", "tremolo", "one-row theorem" have no match; "painted flag", "opposite pair", "sampling theorem" and "expanding net" match only homonyms (the two sampling theorems the Conventions name, opposite pairs of ContinuousRankLatticesAndFiltrationsPartII §4.5, expander graphs in MetricPoincareInequalities). Nothing of the README is stated by Mathlib or Tau Ceti at the pins. The filed text of SamplingFromExpandingNets leaves the sampling theorem to this part and states only the property (its §7(a)), so there is one owner. No declaration of `Suggested.lean` can clash with another roadmap's: there is none. `additions.json` is empty and there is no unit to review.

Overlap check: read PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartXII, MetricPoincareInequalities, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII; nothing shared (the "clocks" and "tolls" there are other objects; the finite averaging arguments of MetricPoincareInequalities are compared in 2.10, 2.11 and 3.17 and owned there).

**Completeness and form.** Four layers, each with Examples and Dependencies; 19 sections, each with its hypotheses, a route, a Locator line and a *Needs:* line. The organisation is the roadmap's own: the layers are named by their mathematics and their order is forced by the needs listed above (within Layer 2 only the mutual order of 2.7, 2.8, 2.9 and 2.10 is free). No machine path, pull-request number, LaTeX delimiter or process narrative in the README, the Lean file or the manifest. `metadata.toml`: `topic = "math.NT"`, `core = true`; the roadmap builds linear algebra in length categories with expanding permutation nets, which is core. The manifest records both cited works; every section is in a `cited_for` list.

**Filed text.** Compared section by section with the filed text of board issue 41559: the Scope, statuses, notation and manuscript paragraphs, §§1–19 and "Why it matters". Every statement, hypothesis, constant and quantifier order is carried (reworded letters: e → η, (q, s) → (p′, m′), S, E_i, P_i → f, Φ_i, Ψ_i, M → Γ or ℳ, R → Λ, δ → e, d_i → δ_i, all listed in the Conventions). Status T1 is carried for all 19 sections, and "proved in the collection's Lean development" is carried and borne out by the files read. The filed citations of MetricPoincareInequalities (§§10, 11, 17), of the MatroidOptimization addition (§3) and of the SamplingAndDiscreteFourierAnalysis addition (§5) stand in the Comparison paragraphs and in "Compared, not used" instead of the *Needs:* lines; the filed Classification lines themselves say that the routes do not use them, so they are carried, moved. "[q^a] G-small" in 4.18(c) and the sentence of 4.19(b) that it proves Sampling(c, V) state precisely what the filed text has. The end goal of "Why it matters" opens the Summary.

Filed text: 19 sections compared (and the five unnumbered paragraphs); departures: none

Source independence: 19 statements and 13 prose passages (8 docstrings of OAI26lib, 5 passages of OAI26TSF §11.1) compared with 2 sources, none shared beyond names of objects; largest share OAI26lib, 19 of 19 Locator lines (371 names) against about 15 printed locators of OAI26TSF; contents compared with OAI26lib: it is a set of Lean files with no table of contents, the 19 sections group 1 to 4 files each and their order is forced by the needs: independent.

Research link: 4.19(b) is the formalised form of Theorem 11.6 of OpenAI (2026), "Finiteness of Tate–Shafarevich groups of abelian varieties over number fields", §11.1, and is the hypothesis of the mixing veto used toward the central-line, rank and Tate–Shafarevich statements for elliptic curves and abelian varieties; rests on the README Summary and on OAI26TSF pp. 294–296, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the published-mathematics, personal-mathematics and importance tests for OAI26lib, the OpenAI collection's library, whose `sampling`, `Good.twist` and `phase` I read at commit 25d68c0; no refereed source states the headlines. Field test passed: mathematics (linear algebra in length categories).

## Not verifiable

- The READMEs of the six suppliers (SamplingFromExpandingNets, HyperfiniteLengthCategories and its Parts II, III, IV and VI). They are on no branch I was given: the board checkout holds their filed texts and target reports only, they have no folder on main, no open pull request and no line in the merge order. I resolved the 139 supplier citations against the filed texts, by the family's section number; that the designs give these sections the ids k.n the README writes is the README's claim, consistent with the layer boundaries of the filed texts, and not something I could read.
- ExtractionOfGaussianFlagsPartV (named once, among the homonyms) and ObstructionToMixingPartIII §21 (a consumer): read in their filed texts only.
- The parts of the collection's library outside the SAM folder's 38 files (Clock, Mix, Supply, Fourier and the framework), which the supplier roadmaps restate, were not read; "no sorry or axiom" is verified for the files the Locator lines name, which is what the README claims.
- The licence files of the repository openai/math were not opened; the manifest's "Apache-2.0" is the author's record.

Automatic checks set aside as false positives: the seven citations listed as found nowhere (the six suppliers and ObstructionToMixingPartIII) are board roadmaps, not missing ones.

## Source issues

- none

## For the human reviewers

- The six suppliers are board designs absent from the merge order, which lists this roadmap at its end; the dependency check therefore passes without seeing any of its supplier edges. The suppliers must enter the order above it before a port.
- Licence: both sources (OAI26lib, OAI26TSF) are unrefereed, machine-written texts in the repository openai/math, recorded as Apache-2.0 by the author; I did not open the licence files. `Suggested.lean` declares nothing, so no Lean is adapted from the library.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "78b75b01ded57230ad49c4a3e2092e424faf9c2a", "job": "REV-PKG-SamplingFromExpandingNetsPartII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x68"} -->
