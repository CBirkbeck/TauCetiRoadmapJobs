<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45278#issuecomment-8067366007 -->
Red team round 1 pass b (claude) of 1550284

Verdict: needs_changes

**Source independence:** 22 passages compared with 2 sources (16 docstrings and structures of OAI26lib, 6 paragraphs of OAI26TSF), none shared; the longest common run is the formula phrase "against dr/r² on (a, pa)" (OAI26TSF line 10574), which the mathematics forces; largest share OAI26lib, cited in 18 of 18 sections (OAI26TSF in 9 and in the consumers); contents compared with OAI26lib: it has no table of contents, its seven folders (Weave, Chorus, Bank, Prism, Mist, Hoist, Radar) are spread over four layers, Bank/API.lean standing in Layer 1 and the other Bank files in Layer 2, and the needs lines order the layers except 2 and 3: independent.

**Research link:** the bank class, light with its beacons, and the radar are the interfaces through which the formal library of the source collection (OpenAI, 2026) proves its activation inequality, the counterpart of Proposition 8.43 with Assumption 8.62 of the manuscript on Tate–Shafarevich groups (OpenAI, 2026); README, Downstream consumers, and OAI26TSF pp. 203–204 and 222, which I read.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: Bank, earn_literal, pool_bank, from_scene, Light, Beacon and Radar are declarations of openai/math (2026, unrefereed), which I opened. Field: mathematics (p-adic analysis toward arithmetic). The every-prime and every-beat forms are the roadmap's generalisations of carried statements.

**For the human reviewers:** this review raises 1 question that a human decides (the scope of the roadmap, or a licence). It is in the section of that name at the end and does not change the verdict.

1. **F01** (P2) The bank inequality at one engine is stated over every normed field, but the tests, readouts and quotes in its statement are defined only over ℂ_p

   A reader who takes 2.7(f) at its word, for a hydro engine over a normed field 𝔽 other than ℂ_p, cannot write the statement down: its terms have no definition there. Sections 2.4–2.7 fix "a normed field 𝔽, a field K and a ring map v : K → 𝔽" (2.4, first line), 2.6 takes "old symbols f_i : α → 𝔽", and 2.7(f) concludes for the endpoints of Ask(J, L, f) and Full(L, f); the Summary lists this as the first headline, "a hydro engine over a normed field". But:

   - Full(L, f) and Ask(J, L, f) are defined in 1.1(c) for "p a prime … and f_i : α → ℂ_p" only;
   - a test is, in PressureLawsAndTaggedPacketsPartIII §1.2(a), which the Conventions cite for tests, Valid and Meets, a tuple whose word is "a word w on α over ℂ_p", with K a number field and v : K → ℂ_p fixed at the head of that section;
   - endpoint(ts, qs) = quote_E(c, ts + qs) (2.5) cites PressureLawsAndTaggedPacketsPartIII §1.3, whose pools, implementing tapes, quotes and their three API facts (well defined, bounded, a held test paid by its fee) are stated for a number field K, a prime p, v : K → ℂ_p and "the library's set of row names over ℂ_p".

   So the route of 2.5(c) ("tests are bought by a fresh implementing tape and are free once they pass (PressureLawsAndTaggedPacketsPartIII §1.3)") and the definition of Passes, Amplifies, rigs and tickets rest, for 𝔽 ≠ ℂ_p, on statements no cited section makes. Only the case 𝔽 = ℂ_p with K a number field, which 2.8 uses, is covered. The source does have the general form: in OAI26lib, AX/Weave/Book.lean declares song, full, ask, Full and Ask for `[NormedField P]` (lines 25–79), RC/Virtual/Quote.lean declares quote for `[NormedField L]`, `[Field K]`, `v : K →+* L` (lines 21–49), RC/Virtual/Implement.lean proves implement at the same generality (lines 21–68), and earn_literal (AX/Bank/Earn.lean) is stated for `[NormedField P]`; so the generality of 2.7(f) is right and must not be narrowed.

   The smallest repair keeps every statement and supplies the definitions. (1) In 1.1(c), let f_i : α → L for a normed field L (the bank class 1.1(d) then takes L = ℂ_p). (2) Add to this roadmap one short section, or a paragraph of definitions at the head of 2.4, saying that it belongs to Layer 1 of PressureLawsAndTaggedPacketsPartIII (which is not on main, so the text stands here): for a normed field L, a field K and v : K → L, a test over L is (F, U, x, w, h, d) with w a word over L (words over every normed field are in PressureLawsAndTaggedPacketsPartIII §1.1), Valid and Meets read as in §1.2(a); implementing tapes are over the rows R(S, L); quote_E(c, ts) = E(c, t) for an implementing tape t; and the three API facts of §1.3 hold as stated there, with the locators RC/Virtual/Implement.lean (implement), RC/Virtual/Quote.lean (quote, Impl.quote, quote_lower, quote_upper, quote_test). (3) Point the Conventions sentence on tests and quotes, and the needs lines of 2.5 and 2.6, at that text. Tested on the instance that shows the gap: with 𝔽 a normed field of characteristic p (say the completion of 𝔽_p(t)), the repaired 1.1(c) and the added paragraph give Full, Ask, Valid and the endpoints a meaning, and 2.7(f) is then the statement that earn_literal proves.

**Summary.** One finding (P2): the bank inequality at one engine and the sections that prove it (2.4–2.7) are stated over every normed field, while the tests, the readouts Full and Ask, validity, implementing tapes and quotes they are written with are defined, here and in the cited supplier sections, over ℂ_p only. Three small corrections and three format notes, none blocking. Every supplier citation resolves and states what is used; every source locator opened holds; the filed text is carried without departure.

Source independence: 22 passages compared with 2 sources (16 docstrings and structures of OAI26lib, 6 paragraphs of OAI26TSF), none shared; the longest common run is the formula phrase "against dr/r² on (a, pa)" (OAI26TSF line 10574), which the mathematics forces; largest share OAI26lib, cited in 18 of 18 sections (OAI26TSF in 9 and in the consumers); contents compared with OAI26lib: it has no table of contents, its seven folders (Weave, Chorus, Bank, Prism, Mist, Hoist, Radar) are spread over four layers, Bank/API.lean standing in Layer 1 and the other Bank files in Layer 2, and the needs lines order the layers except 2 and 3: independent.

Research link: the bank class, light with its beacons, and the radar are the interfaces through which the formal library of the source collection (OpenAI, 2026) proves its activation inequality, the counterpart of Proposition 8.43 with Assumption 8.62 of the manuscript on Tate–Shafarevich groups (OpenAI, 2026); README, Downstream consumers, and OAI26TSF pp. 203–204 and 222, which I read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments") meets published mathematics, personal mathematics and importance and fit: Bank, earn_literal, pool_bank, from_scene, Light, Beacon and Radar are declarations of openai/math (2026, unrefereed), which I opened. Field: mathematics (p-adic analysis toward arithmetic). The every-prime and every-beat forms are the roadmap's generalisations of carried statements.

## C01 — The first clause of 4.14(d) is stated for a good beacon of 3.13(a), and 4.17(f) uses it for a good beacon at an arbitrary beat

In the route of 4.17(f) (line 605), "Ready(C, d) gives the capture" needs a d > 0 with Ready(C, d), which 4.14(d) supplies only "if B is good", that is at the beat log 2/8 (3.13(a)); a good beacon at a beat b ≠ log 2/8 (3.13(c)) is not good in that sense, and 4.14(c) introduces band, area and Ready "for B good" as well. The route of 4.14(d) for Ready uses the tint, the range, the validity of the grouping, the cover clause and the margin clause, and neither clause with the beat (I reread it with the two beat clauses removed: the arithmetic 1 + q ≤ s(1 − q), s(1 + q) ≤ 2 is unchanged). Say so: in 4.14(c) and (d), "for B good at some beat (3.13(c))" for band, area, Ready and the first clause of (d), the clauses on desk(d) and depth staying at the beat of 3.13(a).

## C02 — "{p_∗ > 0} is not a momentum cell (its Λ-mass is infinite)" gives a reason that does not separate cells from other sets

In the second Check of 3.10 (line 388) the parenthesis reads as the reason, and it cannot be one: Mom is a momentum cell (3.10(a), first clause) and Λ(Mom) is infinite too. Both facts in the sentence are true; the reason is the one the Check goes on to give, and it can be made complete in a clause: a cell that does not contain 0 arises by a cut with nonzero constant at the step that removes 0 (PressureLawsAndTaggedPackets §1.1), so it misses a neighbourhood of 0, which {p_∗ > 0} does not. The infinite mass is then what a window, or a set with a cage, could not have (ActivationOfProjectedProductsPartIII §3.15, Checks), and can stay as that remark.

## C03 — Five sections use ActivationOfProjectedProductsPartII §4.14 in their statements and do not list it on their needs lines

3.9 (problems and groupings), 3.10 (boxes), 3.11 (tangents), 3.13 (ranges and groupings) and 4.14 (ranges, validity of groupings) are stated with objects of ActivationOfProjectedProductsPartII §4.14, and their needs lines (355, 379, 410, 471, 515) do not name it; the Conventions bullet "Needs lines and Dependencies" and the two Dependencies paragraphs carry the citation instead. That roadmap is a design on the board, neither on main nor an open pull request of the content repository, so a tool that builds the order from needs lines sees no edge from these five sections to it; today the merge order has it before this roadmap, and I read its design (4.14(a), (c), (e), the boxes of its Conventions: table below), so nothing is wrong now. When the package is ported, and that roadmap has a folder the tools read, put "ActivationOfProjectedProductsPartII §4.14" back on the five needs lines and drop the Conventions bullet.

## N01 — The module docstring of Suggested.lean says the file states "the headline theorems of the roadmap that are statable there", and the one theorem it states is, by the README's Formal statements bullet, a step and not a headline

The four headlines are all named as not statable, which is right; the opening sentence would read true as "no headline is statable at the pins; the file states one step that is, 3.12(c)".

## N02 — Two roadmaps are named in the Conventions as if they could be read, and each is only a filed target on the board

ActivationOfProjectedProducts ("the charts of ActivationOfProjectedProducts", and Part I of the family) and SimultaneousArithmeticRealizationPartV ("a voice of …", "the quotes of that roadmap") have no folder on main, no open pull request and no design; "the planned …" would say what they are. Neither is a supplier here.

## N03 — The merge order lists ActivationOfProjectedProductsPartV, which consumes 1.1(d), 2.8(b), 3.13(b) and 4.17 of this roadmap, before this roadmap

This README names it only under Downstream consumers and in the commentary of 3.9, so no edge of this roadmap points upward and the direction check below is clean; the order of the two lines is for the board to settle, not for this package.

## Supplier citations

Read at the open heads the section check names (ActivationOfProjectedProductsPartII at its accepted design on the board).

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1, 1.2, 2.5, 3.9, 3.13 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | chunks (l, m, n), slots x_ij, y_ki, entries (k, j); Wet with 0 < q ≤ 1/100, positive rates, scalar case Σ_j R(x_0j) ≤ 4q·R(y_00); payoff (1 − 20q)·Σ R(x); fleets; homogeneity in its Checks |
| 1.2, 2.4, 2.5, 2.6 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | fences with side {⟨u, k⟩ < γ}, west(ϱ) = (−H, −ϱ), cages, ignite, spawn, emit_e(w) = Σ_i w(x_ij)·w(y_ri), flash, hydro engines (blank, earn), (a) a cage on every family of windows; rows R(S, L) in its Conventions |
| 2.8 | ActivationOfProjectedProductsPartIII §3.16 | yes | yes | (a): for every prime, field K, v : K → ℂ_p and representative r of fin(v), E_r is a hydro engine |
| 1.1, 1.2, 1.3, 3.9, 3.10, 3.11 | PressureLawsAndTaggedPackets §1.1 | yes | yes | scenes, frames, M_F, cells as the smallest family closed under cuts with c ≠ 0 when 0 ∈ U |
| 1.1, 1.3, 3.9, 4.14 | PressureLawsAndTaggedPackets §1.2 | yes | yes | Λ, mass, moment, Λ(t·U) = Λ(U)/t, Λ({⟨x, ·⟩ > c}) = 1/c |
| 1.2, 2.5 | PressureLawsAndTaggedPackets §1.3 | yes | yes | signal models over ℂ_p and the six laws of the projections |
| 4.15 | PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 | yes | yes | ghosts and lifted projections; worlds, Hit, forward; rule (vi) with the conclusion N_w(cut of z by slab(b)) ≤ exp(−d·a_b), which is Beam(N_w, j, 0) |
| 4.17 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI |
| 1.1, 2.4, 2.5, 4.15, 4.16 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes | sites, core; configurations over any field K, validity, holding (labels related by every record at the site have equal values), records; costs and fin(v) |
| 2.8 | PressureLawsAndTaggedPacketsPartII §1.4 | yes | yes | means |
| 2.4, 2.5 | PressureLawsAndTaggedPacketsPartII §1.5 | yes | yes | engines over a set of rows at v : K → L for a normed field L, tapes, Has, Mix_u, the convex law for real values |
| 2.8 | PressureLawsAndTaggedPacketsPartII §§1.13, 2.7, 2.9, 3.10 and 3.11 | yes | yes | 1.13(e) modular prices; formulas; a formula from modular prices; 3.10(a) E_r with value at the empty tape the limit of the spot cost, bounded in r; 3.11(b) C_fin(v) the toll under the formula's mean |
| 2.5, 4.15 | PressureLawsAndTaggedPacketsPartIII §1.1 | yes | yes | signal models and words over every normed field; (c) compactness of realizable functions |
| 1.1, 2.5, 2.6, 4.15, 4.17 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes at ℂ_p; not over a general normed field (R01) | tests, Valid, Meets; arena clauses base, mono, model, wall, test, add_test, copy_bit as 4.15 and 4.17 use them |
| 2.5, 2.6, 2.8 | PressureLawsAndTaggedPacketsPartIII §1.3 | yes | yes at ℂ_p; not over a general normed field (R01) | pools, implementing tapes, quotes and their API; (a) the arena of a pool |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §2.4 | yes | yes | (b) heads with p dividing x − head(x); (c) Deep_k through ghost_0 of heads |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (d) WAPI holds |
| 1.3, 3.9, 3.10, 3.13, 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | sectors compact with nonempty interior, dir(x) = (1, x), faces with −p_∗, (a) interior by strict face inequalities and cone closed, (c) density c/abs(p)^(d+2) and the polar form, (f) charts; mass([−1, 1]) = 1/√2 in its Checks |
| 1.2, 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (b) actions of a scene over a commutative ring, the signal models over ℂ_p being actions |
| 1.3, 3.11, 4.14 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (c) the image of Λ under x ↦ a·x is a·Λ; (d) Λ({abs(x) > s}) finite |
| 2.8 | ArithmeticTensorProductFormulaPartX §2.5 | yes | yes | scenes with modular prices, the definition of PressureLawsAndTaggedPacketsPartII §1.13(e) recalled |
| 4.18 | ArithmeticTensorProductFormulaPartX §§3.3 and 4.2 | yes | yes | the star scene over a nonempty set; (a′) it has modular prices |
| 3.9, 3.10, 3.11, 3.13, 4.14 (Dependencies paragraphs) | ActivationOfProjectedProductsPartII §4.14 | yes, in its accepted design on the board | yes | (a) problems and ranges at (p + q)_∗ = 1; (c) groupings and validity; boxes in its Conventions; (e) tangent(c, z) = 2cz − c² and its comparison (C03) |

Direction check: `depcheck: 131 roadmaps, 631 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) … (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, the citations of roadmaps not on main read at the heads of the eight open pull requests that add them.

## The adversarial pass

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| `exists_one_le_linearMap_of_isCompact_lexPos` (3.12(c)); context: no section variables, `n : ℕ`, `K` implicit, both hypotheses explicit | n = 0; K = {(0,0,1), (1,−5,0), (0,1,−3)}; bounded non-closed K = {(0,1,0)} ∪ {(1/m,−1,0)} | n = 0: `toLex 0 < toLex x` is false for the only x, so K = ∅ and f = 0 serves; f = 21x₁ + 4x₂ + x₃ gives 1, 1, 1; third set: β ≥ 1 and α/m − β ≥ 1 for all m force −β ≥ 1 | true as typed; `Pi.Lex` on `Fin n → ℝ` reads the first nonzero coordinate from index 0, as the README says; compactness needed | none |
| 1.1 Checks (scalar chunk) | (1,1,1), q = 1/100, R(x) = 1, R(y) = 25 and 24, h = 2 | 1 ≤ 4·0.01·25 = 1; payoff 0.8; credit 1.6; 0.96 < 1 | true, agrees with Wet of the supplier | none |
| 1.2(a)(i), (iv) | I = {1, 2}, φ constant; ℂ_2 with (1), (3) and (9/4), (1/4) | (1 + 1)² = 4 against 1² + 1² = 2; 1 − 9 = −8 of norm 1/8 ≤ 1/2; 81/16 − 1/16 = 5 of norm 1 > 1/2 with abs(9/4) = 4 > 1 | true; both hypotheses needed | none |
| 1.2(b) | W = ∅; separating form 0; lower–lower part in the second claim | e_∅ = 0; f = 0 forces W = ∅; sums of the lower parts in {q₁ < a}, a cell by a cut with constant a ≠ 0 | true | none |
| 1.3(b), (d) | U = ∅; d = 1, δ = 0.3, scores 1, 1, 1 | empty glass: 0 ≤ 0 and e_∅ = 0; shifts cancel, a_σ + a_τ − b_ζ = m_σ + m_τ − n_ζ; 1 + 0.7 ≤ 2 | true | none |
| 2.4(a), (c) | empty command; t = b + w; costs −∞ | Reach(b, β, true) ⇔ cost(b) ≤ β through Keeps at the empty log; Keeps(b, b + w) from the monotone clause; the convex law of the supplier asks real values | true | none |
| 2.5(d) and its Check | α = {1, 2}, no record at core(x) | held maps are the constants; the two retractions send the leaf (1, 0) to the constants 1 and 0 | true | none |
| 2.7(e), (f) | d(L) = 1, h = 1, δ = 1/8, a = 1, b = 2, q + cap = 10, p = 2; general symbols | tickets (6, 1, 2.375) and (2, 1, 1.875), midpoint (4, 1, 2.125) = ((10 + 6)/4, d′, 2d′ + h/4 − δ); 4p + 4·payoff ≤ q + cap + 3p; 4·payoff(h/4) = payoff(h) | true; over a general normed field the terms are undefined | R01 |
| 2.8(a), (c) and Checks | constant engine +∞; a scene with two steps of different lengths | ∞ ≤ ∞ in both hydro laws, not real at the empty tape; no modular table, no representative | true | none |
| 3.9 Checks | tints (10⁻⁶, 10⁻⁶, 10⁻¹², 0), (…, 2·10⁻¹², 0), (…, 2·10⁻¹², 1); no facets | δ = qh; 2·10⁻¹² > 10⁻¹²; rigidity not asked at w = 1; c·h ≤ 0 | true | none |
| 3.10(a), (b) | f = 0; box with some w_k = 0; ι = ∅, box [1, 2] | {0 < a} is Mom or ∅; empty interior, the empty cell; mass 1 − 1/2 = 1/2, dens(2) = 1/4, offer (1 − q)/4 < 1/2 | true; the reason given for {p_∗ > 0} is not one | C02 |
| 3.11(a), (b) | q = h = 10⁻⁶; q = 1/32 boundary of 2/(1 + 32q) ≤ 2 − 32q | n = ⌊692800.6⌋ = 692800; n·h = 0.6928 ≥ 0.692731; c₀ = 1.000032; c_(n−1) = 2·e^(−0.0002469) = 1.999506 ≤ 1.999968; gap 1.000133·10⁻⁶ > 1.000052·10⁻⁶; (1 + 32q)(1 − 2q) = 1 + 30q − 64q² > 1 + 10q; in (b) (c_i + c_k)·20qh < 2qh contradicts c_i + c_k ≥ 2 | true | none |
| 3.11(c), (d) | dilation by c; w = 0 and w > 0 | Λ(c·U) = Λ(U)/c from the density, c^n·c^(−(n+1)); tangent(c, z) = z² − (z − c)²; at w = 0 the X-bracket is 2(c_i − c_k)χ(p), zero by (b) | true | none |
| 3.13(b), (d) | one facet, q = h = 10⁻⁶; b arbitrary; p_∗ on z-zones | credit = b·(1 − 2q)(1 − 20q)·n·Σ fuel; 692800·0.999978/692454 = 1.000478; (1 − 2q)(1 − 20q)(1 − 600q) ≥ 1 − 622q; threshold c_i(1 − 2q)b ≤ 2b and ≤ b·p_∗ | true at every beat | none |
| 4.14(a), (b), (d) | ι = ∅, d = 0.1, p_∗ = −0.05; band (1, 2); p_∗ + p′_∗ ∈ (1 + 10q, 2 − 10q), d < qδ | dab = 6.931472·0.05 = 0.346574 < 0.693147; ∫₁² r·r⁻² dr = log 2; (1 + 10q)(1 − q) ≥ 1 + q; (2 − 10q + 2d)(1 + q) ≤ 2; p′_∗ ≥ (1 + q)δ − d > δ | true; Ready stated for the beat log 2/8 only | C01 |
| 4.15(a), (c) | rule (vi) at k = 1; wall at core(−t) | c ≤ d·b_b ≤ log p, so 1/p ≤ e^(−c); ⟨−t·H, q⟩ ≥ −t·a on {q₁ ≤ a}; copy_bit at x = 0 records at core(d) | true | none |
| 4.16(a), 4.17(f), 4.18 | p = 2, 3, 13, 17; no wires; manuscript constants | p·log 2/4 = 2.252728 ≤ log 13 = 2.564949, 2.945876 > log 17 = 2.833213; log 3/18 = 0.061034, 9b = 0.549306 ≤ log 3; no wires forces no slots, then Wet forces no entries, and Radar_p reads ρ < 0 ⇒ H(c) + ρ ≤ H(c); p·b ≥ 2b and p²·b = log p/2; slack −2b + dep·q₁ ≥ 0 on band_p; loss_p(d) = Σ(dep·moment + d) → Σ dep·log p·mass | true; (c) at p uses 2b ≤ log p/p ≤ log p | C01 for the route |
| 4.17 Check (toll) | X-wire at p = 2 | (log 2)²/4 = 0.120113 per unit mass | true | none |

## Verified sound

- Declarations read: 1 of 1 in Suggested.lean, with its elaborated type; it has no section context, uses no `set_option`, no sorry'd data, `theorem`, and imports four Mathlib modules that exist at the pin. It is not in the pinned Mathlib or Tau Ceti (no declaration on lexicographically positive vectors found).
- Targets read: all 18 sections with every clause, the Conventions, the consumers, the scope and the contracts.
- Locators verified: all 67 files of OAI26lib that the README names are in the cache at commit 25d68c0, and each of the 145 declaration names given after a path is declared in its file; Stencil, Good, Fits, credit, cap, Bank, Tint.Good, Spot.Offers, Facet.Good, Prism.Valid, Light, Beacon.Good, beat, minima, depth, band, area, desk, toll, Radar, lit, Lit, Beam, beam, lamp, copy, earn_literal, pool_bank and from_scene were compared field by field with the README. OAI26TSF: Proposition 8.43 (p. 203), Definition 8.44 and Theorem 8.45 with the rules and hM(1 − M/B) (p. 204), §8.6 (p. 205), s = log p/(2p²) (p. 207), d = sp/a and the first moment (p. 212), Definition 8.61 with hA(1 − A/M) and Assumption 8.62 (p. 222): all as cited.
- Checks tested: 38 read, 30 recomputed with the values in the table above; none false, none vacuous.
- Sibling citations checked: 23 rows above, every cited section and clause opened; 14 Mathlib names checked at the pin (`IsOpen.add_left` is the additive form of `IsOpen.mul_left`).
- No supplier addition is made (the list of additions is empty), no gap is declared, and the pull request changes only the package folder.
- Filed text: 17 sections compared, with the Scope, Notation, "Why it matters" and sources fields; departures: none. The filed citations "Part II §14(d)", "ArithmeticTensorProductFormulaPartX §§5 and 12" and "PL §1(b)" for actions follow their texts to ActivationOfProjectedProductsPartIII §2.18, ArithmeticTensorProductFormulaPartX §§2.5 and 4.2, and PressureLawsAndTaggedPacketsPartV §2.3(b) with PressureLawsAndTaggedPackets §1.3 kept for the laws. R01 concerns a point the filed text shares (board issue 41538, §1(c) against §§4 and 7): the statements stay as filed and the repair adds definitions.

## Not verifiable

- The proofs behind the statuses "proved in the collection's Lean development": the library was read as text, not built.
- The second Check of 3.9 (a valid prism with two lanes whose second score level is not asked) was checked clause by clause on the score conditions only; I did not construct the sets.
- ActivationOfProjectedProductsPartII was read in its accepted design on the board; it has no package yet, so its section 4.14 can still change.
- Ownership against open pull requests was checked for the 116 heads given; nothing else states stencils, banks, beacons, halos or the radar.

## Source issues

- none

## For the human reviewers

- **Licence.** Both sources are in the repository openai/math under Apache-2.0 with the copyright placeholder unfilled, machine-written and unrefereed (sources.toml, both entries); the one Lean declaration here has no counterpart of the same name or binders in that library (AX/Prism/Height.lean treats ℝ × ℝ × ℝ).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1550284fa19f49f58f059b7c7413db52ebfba1ed", "job": "RT-ActivationOfProjectedProductsPartIV~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x26"} -->
