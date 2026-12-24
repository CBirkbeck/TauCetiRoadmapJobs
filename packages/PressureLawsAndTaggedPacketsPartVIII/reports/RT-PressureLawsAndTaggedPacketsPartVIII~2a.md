<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44518#issuecomment-8025493893 -->
Red team round 2 pass a (claude) of ec48a05

Verdict: accepted

**Source independence:** 17 passages compared with 3 sources (8 comparison sentences against the four manuscript places, the Cramer step against Tre17, 8 definitions and docstrings against the docstrings of the library's `Patch.lean` and `Simplex.lean`), none shared beyond formulas and a definition of a dozen words (at most five consecutive words, in the description of the manuscript's patch, OAI26RHE line 12932); largest share OAI26lib, 153 of 164 locators; contents compared with OAI26lib, a folder of modules with no table of contents: the eight sections correspond to its seven files in the order the needs lines force (2.3 needs 1.2, 2.4 needs 2.3, 2.5 needs 2.4, 3.6 needs 2.5, 3.7 needs 3.6, 3.8 needs 3.7; 1.1 and 1.2 are independent), which is the numbering the filed text fixes; the three layers and the general forms are the roadmap's own: independent.

**Research link:** the triform, tiles, patches and the reference folio are the formal counterpart of the ternary operation of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), Lemma 3.122 with Definitions 3.123 and 3.124, used for that collection's packet estimates; rests on the README's Summary and on OAI26RHE pp. 251–253, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math at commit 25d68c0), where I opened Compatible.close and Game.folio; the manuscript is an unrefereed preprint. Field: mathematics. Authors: OpenAI, no match with the pull request's author. Fit: built on Parts V and VI and Mathlib's Cramer's rule.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; two format notes, none blocking. This is the second round. The six points of the first round (three small corrections and two format notes of pass a, two small corrections and one format note of pass b, two of them shared) are all repaired at this head, and no repair introduced an error. I then read every line of `packages/PressureLawsAndTaggedPacketsPartVIII/README.md` (422 lines) and `Suggested.lean` (100 lines) again, recomputed every statement, route inequality and Check, re-resolved every supplier citation at the current heads of the cited parts, and reopened the manuscript, Treil's book and the library files `Patch.lean` and `Simplex.lean` at their locators. No stated result, Check, route step or citation was found false or unsupported, and there is no departure from the filed text.

## The first round, finding by finding

The first round raised no finding (P1 or P2). Its small corrections and format notes, each checked at this head:

| first-round item | repaired passage at this head | status | witness |
| --- | --- | --- | --- |
| pass a C01 and pass b C01: Theorem 5.2 of Treil's Chapter 3 is stated on p. 92 | route of 3.6(b), line 267: "[Tre17], Chapter 3, Theorem 5.2, pp. 92–93, and Corollary 5.3, p. 93, with the 2 × 2 case in its §5.2, pp. 93–94"; the References entry (line 422) and the `locator` of `Tre17` in `sources.toml` read the same | repaired | Tre17 line 4788 (statement, on the page with running head "92 3. Determinants"), lines 4793–4819 (proof and Corollary 5.3 under the running head "5. Cofactor expansion. 93"), line 4820 (§5.2 begins on p. 93) |
| pass a C02: the Summary said that PressureLawsAndTaggedPacketsPartX "proves" the gate step | Summary, line 3: "whose gate step PressureLawsAndTaggedPacketsPartV states and PressureLawsAndTaggedPacketsPartX is planned to prove" | repaired | PressureLawsAndTaggedPacketsPartX is a filing on the board with no design and no README; it is not in the merge order, on main or among the open pull requests |
| pass a C03: the definition of regular maps did not say where the notion belongs | 1.1(a), line 54: "The notion belongs with the maps linear for a stage in PressureLawsAndTaggedPacketsPartVI §1.5 and is stated here." | repaired | PressureLawsAndTaggedPacketsPartVI §1.5 at its open head defines a map linear for R as additive, K-homogeneous and keeping admissible sums; the third clause is regularity, and that section has no notion called regular |
| pass b C02: the Locators of 2.4 described the manuscript's first-axis step inaccurately | Locators of 2.4, line 200: "The manuscript uses two axes for each slot: on the first it gives the other two slots slopes of strictly opposite signs, records their octaves and puts the slot itself in a unit bin, and on the second it gives the slot a strictly negative slope … the library's rows work on one axis instead, Spec putting the label of the third slot at least γ below the mean of the labels of the other two weighted by (a, b) when a + b > 0" | repaired | OAI26RHE lines 12902–12905 (printed p. 252): two axes for each distinguished slot, as the new sentence says. The half on Spec is true: (a + b)(s_2 + γ) ≤ a·s_0 + b·s_1 divided by a + b > 0; at a = b = 0 it reads 0 ≤ 0, which the restriction excludes |
| pass a N01 and pass b N01: "its n.m" for sections of other parts | Conventions, lines 31 and 34, and Downstream consumers, line 358, now carry the roadmap's name and a section sign (for example "PressureLawsAndTaggedPacketsPartVI §§1.5(f) and 2.7(e)", "PressureLawsAndTaggedPacketsPartIX §§1.1–1.3"); the module docstring of `Suggested.lean` names the roadmap before each section | repaired | each id exists at the cited head (table of citations below) |
| pass a N02: the Check on signs holds for a nonempty Ω | Checks of 3.8, line 343: "On a nonempty Ω, the constant signal 0 …" and "On a nonempty Ω, the constant signal 2 is a sign exactly when K has characteristic 3" | repaired | on the empty type the signals form the zero ring, where 0 = 1 = 2 = −1 and every signal is a sign; on one point over 𝔽₂, ℚ and 𝔽₅ the constants 0 and 2 are not signs, over 𝔽₃ the constant 2 = −1 is |

No repair changed a statement of a layer, a Check value or a Lean signature. The two sentences the repair wrote itself (the Spec half of the 2.4 comparison and the placement of regular maps) were recomputed above and are true.

## N01 — The route of 3.8(d) uses Total, which 2.4(a) defines, and 2.4 is not on the needs line of 3.8

The step "Σ_t tri_w(E_t.x) = tri_w(v, v, v) by Total" (line 331) unfolds the predicate Total of 2.4(a), which reaches 3.8 through the conclusion of 2.5(d). The needs line of 3.8 (line 334) and the Dependencies paragraph of Layer 3 (line 353) list 1.1, 2.3, 2.5, 3.6 and 3.7. Adding 2.4 to both would name the section the step reads; it creates no cycle (2.4 needs 1.1, 1.2 and 2.3).

## N02 — The corner-knife convention says the selector "returns the product"

In the Conventions (line 36), "at r = 1 its selector returns the product above 0.91 and 0 below 0.89" abbreviates what 1.1 states exactly: the value is the slice s_p(xy) of the product when the first factor has a rate above hi(r_p), and 0 when it has a rate below lo(r_p). "returns the product, cut to the point, when its first factor has a rate above 0.91" would say it.

## Dependency check

```
depcheck: 110 roadmaps, 503 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead)
sections: 0 finding(s) against 962782003c3a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations of the sections

Part V and Part VI below are PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI, read at the heads of their open pull requests (aa68aba and 513bead). I read §§2.3 and 2.4 of the first and §§1.2–1.6, 2.7, 2.8, 3.9 and 3.13 of the second in full for this round.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (d) stages: Tot unique, additive, kept by products and slices; (e) ports, Ge, Le, rates, positive, points, Mark, hues |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (a) a watch is a K-algebra map with positive, rooted values; used in (f) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | (b) ⊤ = A is All and an ideal; (a) Tot(f − g, x − y), behind the difference of two Triples |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (a) Ge, Le All with products; (b) at most one rate; (d) s_p(1) = 0; (e) Mark(l, a)·Mark(l, b) ⊆ Mark(l, a + b) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | maps linear for R and their closure (a); All ports Hardy, Mark Hardy off the spindle (a); the form property; (c) location of an input with 0 ≤ a ≤ r; (f) seven axes |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks: each All, T(j, a)·T(k, b) ⊆ T(j + k, a + b) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | for every knife: (b) a form with values of rate r_p; (c) s_p(xy) for a rate above hi(r_p), 0 below lo(r_p); (d) select(x, 1) = s_p x for positive x; (e) seven axes |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | Slope, Mark, points |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Get, integer signals, live games |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) safety for compatible lines; the two cut laws at a rate, with strict inequalities, as (d) uses them |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (b) monotone Slope, high cuts at a point; (c) a port safe for l is closed under boxes; (d) a matched box with a ≤ b gives the two slopes |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (d) bins: g ≥ 1, integers a < b with b − a ≤ e^g, size 65g, t_a < s and −r < t_b; met with a = −N, b = N, s = r = −H |
| 2.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, Mark, lines |
| 2.3 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (b) compact clause, Slope_e(l, −e^(32g), x) at g ≥ 1; (c) bind with c + 1 ≤ a, both, batches of n ≤ e^(a−b) |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | markers behind After and Small |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (d) two matched high cuts give the matched box of the difference |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (a) a difference of two signals of size a has size a + 1; (b) one cut, size 32g; (c) scatter: size 32g, Take at 0 and Slope e^(−32g) on turn(l, u) |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) a word over α maps Mark(l, a) into itself and commutes with high and box for l on another axis |
| 2.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (c) the rules of Get |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (a) l forks meet(l, u), away(l, u) forks −meet(l, u); (b) Slope passes along forks |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (c) scatter on other(turn(l, u)), whose turns are away(turn(l, u), v) |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | cut words, length, "over the axis", Reads and its chain |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (c) the rules of Get |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) Mark(l, a) safe for lines of another axis |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (c) a box of an element of rate r ≥ 0 with a ≤ b lies in Mark(l, a·r) ∩ Mark(−l, −b·r) |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (a) size a gives size b ≥ a |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) words keep rates, reads chain, slopes kept on lines of other axes |
| 3.6 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | ports, Mark, points |
| 3.6 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (a) the values of a watch are positive and rooted |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) the two cut laws; Mark(l, b) ⊆ Mark(l, a) for a ≤ b |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (b) a rooted x with Slope(l, a, x) has s_i x ∈ Mark(l, a·r) at a slice of rate r ≥ 0 |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) a word over axis 1 commutes with boxes on axis 0; act(u) is linear |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, points |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | (a) Like gives s_p x − s_p y ∈ χ; T(0, 0) = A |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) act(u) keeps every All port |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, hues, "lies on" |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches, Get |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | (b) an ideal port is scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (d) s_p(1) = 0 at every point |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like_χ(x, y) is "x − y lies on χ"; tracks scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (a) size 0 gives size ρ |

Citations outside the needs lines, each opened: PressureLawsAndTaggedPacketsPartV §4.8(b) (an element is admissible in a focus mode when it lies in O_K[1/2]: found); PressureLawsAndTaggedPacketsPartVI §2.8(b) (recipes realise the selector: found); PressureLawsAndTaggedPacketsPartVII §§1.1(a) and 2.7 (the tie as a product less two selects, and the power lemma at 2: found under these ids in that roadmap's accepted design on the board, which also has Near(r, a) in its 1.1 and rows in its 2.6; it has no package yet, so the README's "planned in" is exact); DispersiveHarmonicAnalysis §2.2 (bilinear Fourier multipliers, on main: found); RankAndOrderOfVanishing §4.1 (the statement P(σ): found at its open head); PressureLawsAndTaggedPacketsPartIX §§1.1–1.3, 1.3(b) and 3.8 (found at its open head 43f7e75, whose contract list for this roadmap names the same clauses as Downstream consumers here, with the same constants: size 10²⁵ρ, cut words of length 6, output words of length 2, at most e^(10¹²ρ) pages, Get(ρ + 1) in characteristic 0).

## The adversarial pass

`Suggested.lean` has no `variable` and no instance context; every binder is in the declaration's own signature. The seven elaborated types were set beside 1.1(a), 2.3(a), 2.5(a), 3.6(a) and 3.6(b) and agree.

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| `Interior` (1.1(a)) | (1/3, 1/3, 1/3); (0.95, 0.05, 0); (0.96, 0.04, 0); (0.5, 0.5, 0.1) | in; in; out (0.96 > 0.95); out (sum 1.1) | body equals the README | none |
| `gap`, `radius`, `accuracy` (2.3(a)) | ρ = 32 | e^(−8192); e^(3.2·10⁸); e^(−3.2·10¹⁰); ε ≤ γ ≤ 1; 3e^(256ρ) + 4 ≤ 7e^(256ρ) ≤ 8e^(256ρ) ≤ Θ | agree | none |
| `labelDet` (2.5(a)) | ((1, 0, 0), (0, 1, 0)); swapped; s constant; expansion against the 3 × 3 determinant with rows (1, 1, 1), s, t | 1; −1; 0; both are s_0t_1 − s_0t_2 − s_2t_1 − s_1t_0 + s_1t_2 + s_2t_0 | true | none |
| `Compatible`, `Compatible.close` (3.6(a), (b)) | with A = s_0 − s_2, B = s_1 − s_2, C = t_0 − t_2, D = t_1 − t_2: σ′D − τB and τA − σ′C; the sample s = (1, 0, 0), t = (0, 1, 0), u = (0.5, 0.3, 0.2), v = (0.4, 0.4, 0.2); ρ = 32 | ζ_0(AD − BC) and ζ_1(AD − BC); ζ_0 = 0.1, ζ_1 = −0.1, the swapped sign gives −0.1; abs ζ_0 ≤ 96εΘ/γ² ≤ e^(−ρ)/2 iff 192 ≤ e^((10⁹ − 10⁷ − 513)ρ); log 192 ≈ 5.26 against 3.168·10¹⁰ − 16416 | true as typed: bounds 3Θ, γ² ≤ abs Δ, tolerance 4ε, conclusion e^(−ρ) | none |
| Lines witness (Conventions) | l = (0; 0, 1) | other = (0; 1, 2); away = (0; 1, 2), (0; 2, 1); meet = (0; 0, 1), (0; 0, 2); −meet = (0; 1, 0), (0; 2, 0), forked by the two away lines; 42 lines | agrees with PressureLawsAndTaggedPacketsPartVI §1.4 | none |
| 1.1(b) shift and difference | shift_1 X = (X_1, X_2, X_0); telescoping through (Y_0, X_1, X_2), (Y_0, Y_1, X_2) | the selects (X_1, X_2X_0), (X_2, X_0X_1), (X_0, X_1X_2) are the same three; six terms cancel in pairs | true | none |
| 1.1(c) grading and ink | Ge, Le (M = ℝ), Mark off the spindle, tracks (M = ℕ × ℝ); hue with P = V = h, Q = A and P = A, Q = V = h | product in B(d_0 + (d_1 + d_2)); select in B(d_i + (d_j + d_k)); h·A ⊆ h | true; each instance law is in the supplier | none |
| 1.1(d) signs | x = 1; x = −1; A = 0 | x³ = x; s_p x − 3·s_p x = −2·s_p x; at x = 1 both sides 0 since s_p(1) = 0 | true | none |
| 1.1(e), (g) exclusion and shape | rates (0.96, 0.02, 0.02)·r_p; corner knife with c = 0.9; κ = (0.5, 0.1) with c = 0.7; c ≥ 1 | 0.96 > 0.91 and 0.02 < 0.05 < 0.89 give s_p(∏) − s_p(∏) − 0 − 0; 0.905 lies in the band; 0.6 < 0.7 and 0.3 < 0.4; d_0 > r_p impossible, exclusion vacuous | true; (e) is (g) at c = 0.95 | none |
| 1.1(f) | J = ∅; J and J′ one point | X_0 = 0 and both sides 0; the identity | true | none |
| 1.1 Check on the product term | no s_p on the product, at (1, 1, 1) | 1 − 3·s_p(1) = 1, of rate 0, not r_p | the Check separates the two definitions | none |
| 1.2(a) laws | keep with ε < ε′; flip; clip with a < b; transport with m = ±l | a − ε′ < a − ε and a + ε < a + ε′; the two clauses exchange; b − ε ≤ b and −(b + ε) < −(a + ε); Mark(m, ·) safe for l | true | none |
| 1.2(b) meshes | (1, 1); (0.4, 1); N without + 1 | N = 2, labels −2, …, 1, λ_2 = 2 ∈ (1, 3]; N = 4, eight labels ≤ 15, λ_4 = 1.6; N = 1 gives λ_1 = H | true; 2N < 2y + 4 ≤ 6y iff y ≥ 1 | none |
| 1.2(c), (d) | ticks kδ on [−N, N), s = r = −H; rate r > 0 | t_(−N) < −H and H < t_N; the sum telescopes to high(l, λ_(−N))x − high(l, λ_N)x = x − 0 | true; hypotheses of the supplier's bins met | none |
| 2.3(a) counts | ρ = 32 | 6e^(16384) ≤ e^(19200); 6e^(1.01·10⁹ρ) and 48e^(1.01·10⁹ρ) ≤ e^(10¹⁰ρ) | true | none |
| 2.3(c), (d) | each clause of Prepared under a word over j ≠ i; every budget against the rules of PressureLawsAndTaggedPacketsPartV §2.4(c) | f(s_p y) = act(u)(f(s_p x)); 63 ≤ e^8; 32·10⁵ρ ≤ 10⁷ρ; 2e^(−256ρ) ≤ e^(−128ρ); 32000ρ + 1 ≤ 10⁵ρ; 900ρ + 2 ≤ 1000ρ; e^(600ρ) ≤ e^(890ρ); 2ρ + 2 ≤ 3ρ − 8 iff ρ ≥ 10 | Get(2ρ) follows | none |
| 2.4(b) separation | a = b = 1, λ = −1, μ = 0.5; refinement labels max, max, min; counts at ρ = 32; budgets | u = true, shelves sum 0.5 − 2γ ≥ −2γ, the other orientation −0.5 − 2γ; (a + b)(min + γ) ≤ (a + b)(s_2 + γ) ≤ a·s_0 + b·s_1 ≤ a·max + b·max; 2e^(38400) ≤ e^(64000), e^(64000 + 9.6·10¹¹) ≤ e^(3.2·10¹²); 3 ≤ e^(997q), e^(2000ρ) ≤ e^(2q − 1) | Get(q) follows | none |
| 2.5(b) second direction | the three cases expanded; γ = 1/2, s = (1, 0, 0); γ = 1, s = (1, 2, 0), (2, 1, 0); j = 0 for s = (2, 1, 0); γ = −1, s = 0 | Δ = a(t_0 − t_2) + b(t_1 − t_2) in cases 1 and 2, its negative in case 3; t_1 − t_2 ≥ 1/2; ≥ 2; ≤ −2; Δ(s, (2x, x, 0)) = 0; Δ = 0 < 1 | true for every γ > 0; both negative controls hold | none |
| 2.5(c), (d) | keep at ε < 2ε; budgets and sizes | both boxes fix x_j; ρ + 3 ≤ 2ρ; 10⁶·10¹¹ρ = 10¹⁷ρ ≤ 10¹⁸ρ; e^(10¹¹ρ) ≤ e^(10¹⁸ρ − ρ − 3); 10²⁴ρ ≤ 10²⁵ρ; length 2 + 2 + 1 + 1 = 6 | Get(ρ + 1) follows | none |
| 3.6(c), (d) | v·c.s < λ − 4ε; v·c.s > λ + 4ε; cover; order of the boxes | (v·c.s + 2ε)r_p < λ·r_p, both cuts kill; (λ + ε)r_p < (v·c.s − 2ε)r_p, both fix; −8Θ ≤ −3Θ − 2ε; R(L y) = L(R y) ≠ 0 gives L y ≠ 0 and R y ≠ 0 | true | none |
| 3.7(b), (c) and Checks | v_j = 0; v_j > 0; shares (1/3, 1/3, 1/3), (0.95, 0.05, 0) | σ_j ≤ abs(σ_j − v_j) ≤ e^(−ρ), so Z_j = Z′_j and m_j = 0, T(0, 0) = A; q = (i_j, v_j·r_p) is a point with r_q/r_p = v_j; 1/3 > e^(−32), 0 ≤ e^(−c) | true | none |
| 3.8(a)–(d) and Checks | characteristic 0, 3, 2; constants 0, 1, 2 on a nonempty and on the empty Ω; ρ = 32 | e^(2.2·10¹¹ρ) ≤ e^(10¹²ρ), 7.04·10¹² ≤ 3.2·10¹³; characteristic 3: (−2)⁻¹ = 1; characteristic 2: the only sign is 1, s_p(1) = 0 and (−2)⁻¹ = 0, both sides 0; 2 is a sign on a nonempty Ω iff 3 = 0 | (d) true over every field; (c) is its case | none |

## Verified sound

- Declarations read: 7 of 7 in `Suggested.lean` (6 definitions with real bodies on native carriers, 1 theorem with `sorry`). No `lemma`, `set_option`, `#check`, `True` placeholder, sorry'd data or import of all of Mathlib; the two imported modules exist at the pin and hold `Real.exp` and `dotProduct`. `Compatible.close` is not a one-tactic consequence of the library (it needs the two Cramer identities and an estimate of exponentials), and the six definitions are exactly those its statement uses: nothing is padding. No declaration bears the fully qualified name of one in another roadmap (`radius` of PressureLawsAndTaggedPacketsPartIX and the `gap`, `radius` and `Compatible` of roadmaps on main live in their own namespaces).
- Headline theorems (README lines 8–11): signs 1.1(d), decomposition 2.5(d), closeness 3.6(b), the reference folio 3.8(c)–(d). 3.6(b) is stated. The other three need stages, watches, games and cut words, which neither pinned library has (a search of the pinned Tau Ceti for the triform found nothing; its only "folio" is a portfolio of the finance files), and the module docstring names each with the carriers it lacks.
- Targets read: 8 sections, 32 lettered clauses, every route line; every inequality of a route recomputed (table above).
- Checks tested: 25, and the 3 witnesses of the Conventions; all true, none vacuous, none a restatement.
- Locators verified: OAI26RHE at Lemma 3.122 (p. 251), Definition 3.123 with the paragraph after it (p. 252), "Three slots" (pp. 252–253) and Definition 3.124 with its claim (p. 253), printed numbers read from the running heads; Tre17 at Theorem 5.2 (pp. 92–93), Corollary 5.3 (p. 93) and §5.2 (from p. 93); OAI26lib `Patch.lean` and `Simplex.lean` read in full against 3.6, 3.7 and 3.8 (Share, Children, Spare, Patch, value, Replaces, reference, Replaces.fits, triple, Replaces.ink, Funded, Replaces.track, Pages, pages_size, Folio, Sound, Eval, Sound.eval, Eval.like, Eval.track, Sign, Sign.int, Sign.sq, Game.folio; Pair, pair_size, Compatible, cramer, det_small, Compatible.close, anchor, avg_bound, Near.mark, output, Near.label, Near.cover, post, post_length, Fits.sum, Fits.compatible): constants 4ε, 8ε, 6Θ, γ², e^(−ρ), e^(2·10¹⁰ρ), e^(10¹²ρ), ρ + 1 and the hypothesis of characteristic 0, used once to invert −2, are as the README says.
- Pinned declarations: `Matrix.adjugate_mul` (adjugate A * A = A.det • 1), `Matrix.adjugate_fin_two`, `Matrix.det_fin_two`, `dotProduct`, `Real.exp` found in the pinned Mathlib under these names.
- Sibling citations checked: 42 rows of needs lines and 8 citations outside them.
- Ownership: the triform, slope bins, tiles, patches and folios are stated in no roadmap on main, open pull request or board package other than this one; the other parts of the family consume them by name. No supplier addition is made (`additions.json` is empty) and none is needed; there is no gap token or "must provide" line. The pull request changes only this package's folder.
- Policy: no machine path, pull-request number, process narrative or source line number in the README, the Lean file or the manifest.
- Beyond the filed text, reviewed as the rest: 1.1(g), 2.5(b) for every γ > 0, the label form of 3.6(a)–(b), 3.8(d), the Checks, [Tre17], and the sentence placing regular maps.

Filed text: 8 sections compared (board issue 40984, with its five preamble paragraphs); departures: none

Source independence: 17 passages compared with 3 sources (8 comparison sentences against the four manuscript places, the Cramer step against Tre17, 8 definitions and docstrings against the docstrings of the library's `Patch.lean` and `Simplex.lean`), none shared beyond formulas and a definition of a dozen words (at most five consecutive words, in the description of the manuscript's patch, OAI26RHE line 12932); largest share OAI26lib, 153 of 164 locators; contents compared with OAI26lib, a folder of modules with no table of contents: the eight sections correspond to its seven files in the order the needs lines force (2.3 needs 1.2, 2.4 needs 2.3, 2.5 needs 2.4, 3.6 needs 2.5, 3.7 needs 3.6, 3.8 needs 3.7; 1.1 and 1.2 are independent), which is the numbering the filed text fixes; the three layers and the general forms are the roadmap's own: independent.

Research link: the triform, tiles, patches and the reference folio are the formal counterpart of the ternary operation of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), Lemma 3.122 with Definitions 3.123 and 3.124, used for that collection's packet estimates; rests on the README's Summary and on OAI26RHE pp. 251–253, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for the OpenAI collection (openai/math at commit 25d68c0), where I opened Compatible.close and Game.folio; the manuscript is an unrefereed preprint. Field: mathematics. Authors: OpenAI, no match with the pull request's author. Fit: built on Parts V and VI and Mathlib's Cramer's rule.

## Not verifiable

- The library files were read as text, not built: "proved in the collection's Lean development" for 3.8(c) rests on Game.folio having a closed term in `Patch.lean` (OAI26lib, Patch.lean lines 190–206), which I read.
- The library files `Triform.lean`, `Binning.lean`, `Preparation.lean`, `Separation.lean` and `Triangle.lean` were not reread line by line this round; both passes of the first round compared them with 1.1–2.5, and I recomputed those sections from the README and its suppliers instead.
- PressureLawsAndTaggedPacketsPartVII is an accepted design on the board without a package: its ids 1.1(a) and 2.7 may change before it is packaged. Both citations stand in the Boundaries only.
- PressureLawsAndTaggedPacketsPartX, ActivationOfProjectedProductsPartIV and ObstructionToMixing are filings on the board without a README; the sentences of "Words with other meanings" about them were checked against their filed texts only (each uses the word the README distinguishes, and two of them name this roadmap's notion as another object).

## Source issues

- none

## For the human reviewers

- Licence: `Interior`, `gap`, `radius`, `Compatible` and `Compatible.close` of `Suggested.lean` share names with openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/Gate (Triform.lean, Preparation.lean, Simplex.lean; Apache-2.0 per the filed text); the statement is re-formed on bare real triples.
- Arrangement: the eight sections match the seven library files one to one, as the filed text prescribes; the order is the dependency chain of the needs lines.
- Scope: 1.1(g), 2.5(b) for every γ > 0 and 3.8(d) over every field go beyond what the OpenAI library carries (corner knife, the gap, characteristic 0); the README derives each in a few lines, and the Summary's fourth headline is 3.8(d).
- Sequencing: the suppliers PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI are open pull requests; the citations were resolved at their heads aa68aba and 513bead and must be resolved again if either renumbers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "ec48a05c2fd37c60d5bfa500949636bcb4d2e109", "job": "RT-PressureLawsAndTaggedPacketsPartVIII~2a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-l"} -->
