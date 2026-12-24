<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44518#issuecomment-8023016041 -->
Red team round 1 pass a (claude) of 9f2220f

Verdict: accepted

**Source independence:** 14 passages compared with 3 sources (seven comparison sentences against the four manuscript places, the Cramer step against Tre17, six definitions and docstrings against library docstrings); none shared beyond formulas and at most five consecutive words in the description of the manuscript's patch (OAI26RHE line 12932); largest share OAI26lib, about 150 of about 165 locators; contents compared with OAI26lib: a folder of modules with no table of contents; the eight sections correspond to its seven files in the order the `*Needs:*` lines force (1.2 → 2.3 → 2.4 → 2.5 → 3.6 → 3.7 → 3.8, with 1.1 beside 1.2), which is also the numbering the filed text fixes; the three layers are the roadmap's own: independent.

**Research link:** the triform, tiles, patches and the reference folio are the formal counterpart of the ternary operation of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), Lemma 3.122 with Definitions 3.123 and 3.124, used for that collection's packet estimates; this rests on the README Summary and OAI26RHE pp. 251–253, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of importance for the OpenAI library, where I opened tri.sign, decompose, Compatible.close and Game.folio; the manuscript is an unrefereed preprint. Field: mathematics. Authors: OpenAI, no match with the pull request's author. Fit: built on Parts V and VI and Mathlib's Cramer's rule.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; three small corrections and two format notes, none blocking. I read every line of `packages/PressureLawsAndTaggedPacketsPartVIII/README.md` (422 lines) and `Suggested.lean` (98 lines), recomputed every statement, route inequality and Check (table below), resolved every supplier citation against PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI at the heads of their open pull requests, opened the manuscript, Treil's book and the seven library files at their locators, and compared the package with the filed text section by section. No stated result, Check, route step or citation was found false or unsupported.

## C01 — Theorem 5.2 of Treil's Chapter 3 is stated on p. 92, not p. 93

A reader who opens p. 93 for the cofactor formula finds its proof and Cramer's rule, not the statement. In Tre17 the page whose running head reads "92 3. Determinants" ends with the statement of Theorem 5.2 (Tre17 line 4788); the page headed "5. Cofactor expansion. 93" opens with its proof and carries Corollary 5.3 (Tre17 lines 4793–4819); the 2 × 2 inverse of §5.2 runs over pp. 93–94, as cited. The locator "Theorem 5.2 and Corollary 5.3, p. 93" stands in three places: the route of 3.6(b) (README line 267), the References entry (line 422) and the `locator` of `Tre17` in `sources.toml`. Write "Theorem 5.2 (pp. 92–93) and Corollary 5.3 (p. 93)" in each.

## C02 — The Summary says that PressureLawsAndTaggedPacketsPartX "proves" the gate step, and no text of that roadmap exists yet

The first paragraph of the Summary (README line 3) reads "whose gate step PressureLawsAndTaggedPacketsPartV states and PressureLawsAndTaggedPacketsPartX proves". PressureLawsAndTaggedPacketsPartX is a filing on the board with no design and no README, it is not in the merge order, and it is neither on main nor an open pull request; the README's own Conventions (line 39) say "planned in PressureLawsAndTaggedPacketsPartX". A reader of the Summary would look for a proof that is not written. "…states and PressureLawsAndTaggedPacketsPartX is planned to prove" agrees with the rest of the README.

## C03 — The definition of regular maps does not say that it belongs with the linear maps of PressureLawsAndTaggedPacketsPartVI §1.5

The filed text (board issue 40984, "Owned elsewhere") places regular maps in Part VI §5, as the last clause of the definition of a map linear for R. PressureLawsAndTaggedPacketsPartVI §1.5 at its head defines only maps linear for R (I searched its README and that of PressureLawsAndTaggedPacketsPartV for the word and found nothing), so 1.1(a) rightly defines the notion here (README line 54) and the ownership list claims it (line 363). What is missing is the sentence that says where the definition belongs: a reader of Part VI who later adds the notion there would not know that this roadmap already holds it. One clause in 1.1(a) suffices, for example "(the notion belongs with the linear maps of PressureLawsAndTaggedPacketsPartVI §1.5, Layer 1, which does not state it)".

## N01 — Three places name sections of another roadmap by "its n.m" with no roadmap name before the number

"its 1.1–1.3, with the correction theorem 1.3(b)" and "its 3.8" in Downstream consumers (line 358), and "its 2.3", "its 1.2, 1.3, 1.4, 1.5, 1.6, 2.7, 3.9 and 3.13", "its 1.5(f) and 2.7(e)" in the Conventions (lines 31 and 34). None is on a `*Needs:*` line or in a Dependencies paragraph, and the section check reports nothing, but 3.8, 2.3, 1.2 are also ids of this roadmap. Writing the roadmap's name and a section sign before each list would remove the ambiguity.

## N02 — The Check on signs (3.8, line 343) holds for a nonempty Ω

"The constant signal 0 … is not a sign, and its square is 0 ≠ 1" is said after an example on Ω = ℕ; on the empty type every signal is a sign and 0 = 1 as signals. Adding "on a nonempty Ω" would make the sentence exact.

## Dependency check

```
depcheck: 110 roadmaps, 503 edges, 0 problem(s)
```

No UPWARD, CYCLE or `moved:` line. Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPacketsPartV (#8425 at 89e6608); PressureLawsAndTaggedPacketsPartVI (#8419 at 513bead)
sections: 0 finding(s) against 14af52f3e018 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

## Supplier citations of the sections

Part V and Part VI below are PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI, read at the heads of their open pull requests (89e6608 and 513bead).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (d) stages, Tot kept by products and slices; (e) ports, Ge, Le, points, hues |
| 1.1 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (a) a watch is a K-algebra map with positive, rooted values; used in (f) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | (b) ⊤ = A is an All port and an ideal |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (a) products of Ge, Le; (b) at most one rate; (d) s_p(1) = 0; (e) marker products |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.5 | yes | yes | maps linear for R and their closure (a); Hardy ports, Mark Hardy off ι (a); forms; location of an input (c) with 0 ≤ a ≤ r; (f) seven axes |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | tracks: All, T(j, a)·T(k, b) ⊆ T(j + k, a + b) |
| 1.1 | PressureLawsAndTaggedPacketsPartVI §2.7 | yes | yes | (b) form with values of rate r_p; (c) the two regimes by rate; (d) select(x, 1) = s_p x for positive x; (e) spindle 6; every knife |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | Slope, Mark |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | Get, integer signals, live games |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) safety for compatible lines; the two cut laws at a rate, used in (d) with r > 0 |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (b) monotone Slope and high cuts at a point; (c) ports safe for l closed under boxes; (d) a matched box gives two slopes (a ≤ b holds: δ > 0) |
| 1.2 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (d) bins: g ≥ 1, size g, integers a < b with b − a ≤ e^g, strict t_a < s and −r < t_b; all met with a = −N, b = N, s = r = −H |
| 2.3 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, Mark |
| 2.3 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (b) compact clause at g ≥ 1 with slope −e^(32g); (c) bind, both, batch |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | listed for the markers behind After and Small; the route names no clause of it |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (d) two matched high cuts give the matched box of the difference |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (a) size a + 1 of a difference; (b) one cut, size 32g; (c) scatter, size 32g, slope e^(−32g) |
| 2.3 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) a word over α keeps Mark(l, a) and commutes with high and box for l on another axis |
| 2.4 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (c) rules of Get |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (a) l forks meet(l, u), away(l, u) forks −meet(l, u); (b) Slope passes along forks |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (c) scatter on other(turn(l, u)): turn(other(·), v) = away(·, v) |
| 2.4 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | cut words, length, "over axis", Reads and its chain |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (c) rules of Get |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) Mark(l, a) safe for lines of another axis |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (c) box of an element of rate r ≥ 0 lands in Mark(l, a·r) ∩ Mark(−l, −b·r) for a ≤ b |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (a) size a gives size b ≥ a |
| 2.5 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) words keep rates, chain, keep slopes on other axes |
| 3.6 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | ports, Mark, points |
| 3.6 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | (a) values of a watch are positive and rooted |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (e) the two cut laws with strict inequalities, as the route has them |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §1.4 | yes | yes | (b) rooted x with Slope(l, a, x) at a slice of rate r ≥ 0 |
| 3.6 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) a word over axis 1 commutes with boxes on axis 0; act(u) linear |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | hues, points |
| 3.7 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | (a) Like gives s_p x − s_p y ∈ χ; T(0, 0) = A |
| 3.7 | PressureLawsAndTaggedPacketsPartVI §3.13 | yes | yes | (a) act(u) keeps every All port |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | points, hues |
| 3.8 | PressureLawsAndTaggedPacketsPartV §2.4 | yes | yes | watches, Get |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.2 | yes | yes | (b) an ideal port is scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.3 | yes | yes | (d) s_p(1) = 0 |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §1.6 | yes | yes | Like_χ(x, y) is "x − y lies on χ"; tracks scalar |
| 3.8 | PressureLawsAndTaggedPacketsPartVI §3.9 | yes | yes | (a) size monotone |

Outside the `*Needs:*` lines: PressureLawsAndTaggedPacketsPartV §4.8(b) (focus modes admit O_K[1/2]: found), PressureLawsAndTaggedPacketsPartVI §2.8(b) (recipes realise the selector: found), PressureLawsAndTaggedPacketsPartVII §§1.1(a) and 2.7 (the tie and the power lemma at 2: found in that roadmap's accepted design on the board, which is where it lives), DispersiveHarmonicAnalysis §2.2 (bilinear Fourier multipliers, on main: found), RankAndOrderOfVanishing §4.1 (the statement P(σ): found at its open head), PressureLawsAndTaggedPacketsPartIX 1.3 and 3.8 (the correction theorem and the token lemma: found at its open head, whose contract list for this roadmap names the same clauses as Downstream consumers here).

## The adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Lines witness (Conventions) | l = (0; 0, 1) | other = (0; 1, 2); meet = (0; 0, 1), (0; 0, 2); away = (0; 1, 2), (0; 2, 1); 7·3·2 = 42 | agrees with Part VI §1.4 Checks | none |
| 1.1(b) shift | shift_1 X = (X_1, X_2, X_0) | product X_1X_2X_0; selects (X_1, X_2X_0), (X_2, X_0X_1), (X_0, X_1X_2): the same three | true | none |
| 1.1(b) difference formula | telescoping through (Y_0, X_1, X_2), (Y_0, Y_1, X_2) | six terms cancel in pairs | true | none |
| 1.1(c) grading | Ge (M = ℝ), Mark off spindle, track (M = ℕ × ℝ); ink with P = V = h, Q = A and P = A, Q = V = h | product in B(d_0 + (d_1 + d_2)); select in B(d_i + (d_j + d_k)); h·A ⊆ h, A·h ⊆ h; A All by Part VI §1.2(b) | true | none |
| 1.1(d) signs | x = 1; x = −1 (positive: Ge(0) is closed under negatives); A = 0 | x³ = x; s_p x − 3·s_p x = −2·s_p x; at x = 1 both sides 0 | true | none |
| 1.1(e) exclusion | d = (0.96, 0.02, 0.02)·r_p | 0.96 > 0.91; 0.02 < 0.05 < 0.89; tri = s_p(∏) − s_p(∏) − 0 − 0 | true | none |
| 1.1(e) shape | location of an input with z = tri(Y) | hypothesis "s_i x ∈ Ge(c) ⇒ z ∈ Ge(c)" from (c) with (c, 0, 0); Σd = r_p by uniqueness of the rate; t_j ≤ 0.95 by exclusion on shift_j | true | none |
| 1.1(f) | J = ∅; J′ depending on (a, b) through u | X_0 = 0 and both sides 0; third family indexed by (a, b, c) | true | none |
| 1.1(g) | κ = (0.5, 0.1), c = 0.7; corner knife, c = 0.95; c ≥ 1 | 0.6 < 0.7, 0.3 < 0.4; 0.91 < 0.95, 0.05 < 0.89; exclusion vacuous at c ≥ 1 | true | none |
| 1.2(a) laws | keep with ε < ε′; flip; clip with a < b | a − ε′ < a − ε and a + ε < a + ε′; Near(−l, ε, −a) = Slope(−l, −a − ε) ∧ Slope(l, a − ε); −(b + ε) < −(a + ε) | true | none |
| 1.2(b) mesh | (1, 1); (0.4, 1); δ = H | N = 2, labels −2..1, λ_2 = 2 ∈ (1, 3]; N = 4, 8 ≤ 15, λ_4 = 1.6; 2N < 2y + 4 ≤ 6y iff y ≥ 1 | true | none |
| 1.2(c) binning | a = −N, b = N, s = r = −H | 2N ≤ e^g; t_(−N) < −H; H < t_N | true, hypotheses of Part VI §3.9(d) met | none |
| 1.2(d) cover | N without + 1 | telescopes to high(l, λ_(−N))x − high(l, λ_N)x = x − 0; with N = ⌈H/δ⌉ the unit mesh has λ_N = H and the strict law fails | true; r > 0 is used | none |
| 2.3(a) constants | ρ = 32 | γ = e^(−8192), Θ = e^(3.2·10⁸), ε = e^(−3.2·10¹⁰); 6e^(16384) ≤ e^(19200); 48e^(1.01·10⁹ρ) ≤ e^(10¹⁰ρ); 7e^(256ρ) ≤ Θ | true | none |
| 2.3(c) transport | (first), (bins), (signs) clauses under a word over j ≠ i | f(s_p y) = act(u)(f(s_p x)), Mark kept | true | none |
| 2.3(d) preparation | every budget | 63 ≤ e^8 ≈ 2981; 32·10⁵ρ = 3.2·10⁶ρ ≤ 10⁷ρ; 2e^(−256ρ) ≤ e^(−128ρ); 32000ρ + 1 ≤ 10⁵ρ; 900ρ + 2 ≤ 1000ρ; e^(600ρ) ≤ e^(890ρ); 2ρ + 2 ≤ 3ρ − 8 iff ρ ≥ 10 | true | none |
| 2.4(a) composition of Total | J or J′ empty | both sides tri(0, …) = 0 | true | none |
| 2.4(b) separation | orientation a = b = 1, λ = −1, μ = 0.5; counts at ρ = 32 | u = true, shelves 1 − γ and −0.5 − γ, sum 0.5 − 2γ ≥ −2γ; other orientation −0.5 − 2γ < −2γ; 2e^(38400) ≤ e^(64000); e^(64000 + 9.6·10¹¹) ≤ e^(3.2·10¹²); 3 ≤ e^(997q); e^(2000ρ) ≤ e^(2q − 1) | true | none |
| 2.4(b) refinement | Spec under max, max, min; third label | (a + b)(min(κ_2, s_2) + γ) ≤ (a + b)(s_2 + γ) ≤ a·s_0 + b·s_1 ≤ a·max + b·max; clip on −l at max(−κ_2, −s_2) = −min(κ_2, s_2) | true | none |
| 2.5(a) Δ | (1, 0, 0), (0, 1, 0); expansion against the 3 × 3 determinant | 1 and −1; both equal s_0t_1 − s_0t_2 − s_2t_1 − s_1t_0 + s_1t_2 + s_2t_0 | true | none |
| 2.5(b) second direction | the three cases; γ = 1/2, s = (1, 0, 0); γ = 1, s = (1, 2, 0), (2, 1, 0); γ = −1, s = 0; j = 0 for s = (2, 1, 0) | Δ = a(t_0 − t_2) + b(t_1 − t_2) in cases 1, 2 and its negative in case 3; t_1 − t_2 ≥ 1/2; 2; −2; Δ = 0 < 1; Δ(s, (2x, x, 0)) = 0 | true; γ > 0 and the rotation are needed | none |
| 2.5(c) | keep at ε < 2ε; order of the two boxes | L box then R box, Mark(±L.l) kept by the R box (axes 0, 1) | true | none |
| 2.5(d) decomposition | budgets and sizes | ρ + 3 ≤ 2ρ; 10⁶·10¹¹ρ = 10¹⁷ρ; e^(10¹¹ρ) ≤ e^(10¹⁸ρ − ρ − 3); 10⁶·10¹⁸ρ = 10²⁴ρ ≤ 10²⁵ρ; raw length 2 + 2 = 4, cut length 6 | true | none |
| 3.6(b) closeness, and `Compatible.close` | Cramer at s = (1, 0, 0), t = (0, 1, 0), u = (0.5, 0.3, 0.2), v = (0.4, 0.4, 0.2); margin at ρ = 32; ρ = 0 (outside the hypothesis) | ζ_0 = 0.1, ζ_1 = −0.1, the swapped sign gives −0.1; abs(ζ_0)·γ² ≤ 2·8ε·6Θ; log(192εΘ) ≈ 5.26 − 3.168·10¹⁰ ≤ −16416; ζ_2 = −ζ_0 − ζ_1 | true as typed: `hΔ` is γ² ≤ abs(Δ), bounds 3Θ, tolerance 4ε, conclusion e^(−ρ) | none |
| 3.6(c) labels | v·c.s < λ − 4ε; v·c.s > λ + 4ε; cover | v·c.s + 2ε < λ: both cuts kill; λ + ε < v·c.s − 2ε: both fix; −8Θ ≤ −3Θ − 2ε | true | none |
| 3.6(d) | order of boxes | boxR ∘ boxL = boxL ∘ boxR on axes 1 and 0, so both are nonzero | true | none |
| 3.7(b) hue law, (c) track law | v_j = 0; v_j > 0 | σ_j ≤ e^(−ρ) so Z_j = Z′_j = x^tile_j and m_j = 0, T(0, 0) = A; q = (i_j, v_j·r_p) is a point with r_q/r_p = v_j within e^(−ρ) of σ_j | true | none |
| 3.7 Checks | shares (1/3, 1/3, 1/3), (0.95, 0.05, 0) | 1/3 > e^(−32); 0 ≤ e^(−c) | true | none |
| 3.8(a) counts | ρ = 32 | e^(2.2·10¹¹ρ) ≤ e^(10¹²ρ); 7.04·10¹² ≤ 3.2·10¹³ | true | none |
| 3.8(b) laws | characteristic 2 | (−2)⁻¹ = 0 and both slices are 0 | true | none |
| 3.8(c), (d) reference folio | characteristic 0, 3, 2; v = 1 | Σ_π value = tri_w(v, v, v) = −2·s_p(e v); in characteristic 3, −2 = 1; in characteristic 2 the only sign is 1, s_p(1) = 0 and (−2)⁻¹ = 0 | true; (c) is the case of characteristic 0 | none |

## Verified sound

- Declarations read: 7 of `Suggested.lean` (6 definitions with real bodies on native carriers, 1 theorem with `sorry`). Each elaborated type was set beside its README statement (1.1(a), 2.3(a), 2.5(a), 3.6(a), 3.6(b)): same binders, same constants, no section variable in play. No `lemma`, `set_option`, `#check`, `True`, sorry'd data or all-of-Mathlib import. `Compatible.close` does not follow by one tactic or one library lemma (it needs the two Cramer identities and an estimate of exponentials), and the six definitions are exactly those its statement uses: nothing is padding.
- Headline theorems (README lines 8–11): signs 1.1(d), decomposition 2.5(d), closeness 3.6(b), reference folio 3.8(c)–(d). 3.6(b) is stated; the other three need stages, watches, games and cut words, which the pinned Mathlib and Tau Ceti lack (I searched the pinned Tau Ceti for the triform and for folios and found none), and the module docstring names each with the carriers it lacks.
- Targets read: 8 sections, 32 lettered clauses, every route line.
- Checks tested: 25 (all recomputed; none false, vacuous or a restatement).
- Locators verified: OAI26RHE at Lemma 3.122 (p. 251), Definition 3.123 with the paragraph after it (p. 252), "Three slots" (pp. 252–253), Definition 3.124 with its claim (p. 253), running heads read; Tre17 at Theorem 5.2, Corollary 5.3 and §5.2 (C01); OAI26lib: all seven files opened, the 33 names of the Locators line of 1.1 found in Triform.lean, and the definitions and main statements of the other six (Bounded, Near and its laws, Mesh, Game.mesh, Mesh.cover; Resolution, gap, radius, eta, coarse, fine, out, room, the three counts, After, Small, Prepared, prepare; Stencil, Row, Spec, Fence, Sound, Total, separate; det, pick, Triangle, Fits, Tile, Tile.Sound, second, decompose; Pair, pair_size, Compatible, cramer, det_small, Compatible.close, anchor; Share, Children, Spare, Patch, value, Replaces, Funded, Pages, pages_size, Folio, Sound, Eval and its laws, Sign, Game.folio) agree with the README. The three statements about the library hold: pick is stated at the gap and uses its positivity; Game.folio assumes characteristic 0 and uses it once, to invert −2; the library states the triform at the corner knife only.
- Mathlib at the pin: `Matrix.adjugate_mul`, `Matrix.adjugate_fin_two`, `Matrix.det_fin_two`, `Fintype.sum_prod_type`, `dotProduct`, `Int.ceil`, `Real.exp`, `Filter.atTop` exist under these names.
- Sibling citations checked: 42 rows above, and 8 citations outside the `*Needs:*` lines.
- Ownership: no roadmap on main, open pull request or board package states the triform, Bounded, Prepared, tiles, patches or the reference folio; PressureLawsAndTaggedPacketsPartIX and PressureLawsAndTaggedPacketsPartVI name them only as this roadmap's. No supplier addition is made (`additions.json` is empty) and none is needed. The pull request changes only this package's folder.
- Policy: no machine path, pull-request number, process narrative, gap token or source line number in the README, the Lean file or the manifest.
- Filed text: 8 sections and 5 preamble paragraphs compared (board issue 40984); departures: none. Carried beside their filed forms and listed by the package as additions: 1.1(g), 2.5(b) for every γ > 0 (the filed case at the gap is kept in the same clause), the label form of 3.6(a)–(b) (the filed form for a triangle is kept), 3.8(d). Statuses as filed, including "proved in the collection's Lean development" for 3.8(c). Citations follow the filed ones to the ids the cited parts now carry.

Source independence: 14 passages compared with 3 sources (seven comparison sentences against the four manuscript places, the Cramer step against Tre17, six definitions and docstrings against library docstrings); none shared beyond formulas and at most five consecutive words in the description of the manuscript's patch (OAI26RHE line 12932); largest share OAI26lib, about 150 of about 165 locators; contents compared with OAI26lib: a folder of modules with no table of contents; the eight sections correspond to its seven files in the order the `*Needs:*` lines force (1.2 → 2.3 → 2.4 → 2.5 → 3.6 → 3.7 → 3.8, with 1.1 beside 1.2), which is also the numbering the filed text fixes; the three layers are the roadmap's own: independent.

Research link: the triform, tiles, patches and the reference folio are the formal counterpart of the ternary operation of OpenAI, *The Riemann hypothesis for elliptic curves over ℚ and their symmetric powers* (2026), Lemma 3.122 with Definitions 3.123 and 3.124, used for that collection's packet estimates; this rests on the README Summary and OAI26RHE pp. 251–253, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of importance for the OpenAI library, where I opened tri.sign, decompose, Compatible.close and Game.folio; the manuscript is an unrefereed preprint. Field: mathematics. Authors: OpenAI, no match with the pull request's author. Fit: built on Parts V and VI and Mathlib's Cramer's rule.

## Not verifiable

- The proofs inside the library files were read as text, not built; "proved in the collection's Lean development" for 3.8(c) rests on Game.folio having a closed term in Patch.lean (OAI26lib, Patch.lean lines 190–206), which I read.
- The library files that Parts V and VI restate (Knife, Form, Rates, Boxes, CutWord, Scatter, Game) were not reopened: this roadmap cites those parts, and I checked the citations against them.
- PressureLawsAndTaggedPacketsPartX, ActivationOfProjectedProductsPartIV and ObstructionToMixing exist only as filings on the board; I confirmed that their filed texts use the words the Conventions distinguish (tiles of a layout, Funded, stencils, fences, folios), not the final form of those roadmaps.

## Source issues

- none

## For the human reviewers

- Licence: `Interior`, `gap`, `radius`, `Compatible` and `Compatible.close` of `Suggested.lean` share names with openai/math, lean/OAI/NumberTheory/RankCircuits/Sharp/Gate (Triform.lean, Preparation.lean, Simplex.lean; Apache-2.0, copyright line unfilled); the statement is re-formed on bare real triples.
- Scope: 1.1(g) (every knife), 2.5(b) (every γ > 0) and 3.8(d) (every field, which the Summary's fourth headline states) go beyond what the OpenAI library carries (corner knife, the gap, characteristic 0); the README derives each in a few lines.
- Sequencing: the suppliers PressureLawsAndTaggedPacketsPartV and PressureLawsAndTaggedPacketsPartVI are open pull requests; every section citation was resolved at their heads 89e6608 and 513bead and must be resolved again if either renumbers.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "9f2220fd96a928f6abaa139d98becb9a9c485ec7", "job": "RT-PressureLawsAndTaggedPacketsPartVIII~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
