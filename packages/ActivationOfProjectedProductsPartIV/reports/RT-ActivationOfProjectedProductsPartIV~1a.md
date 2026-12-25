<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45278#issuecomment-8067160347 -->
Red team round 1 pass a (claude) of 1550284

Verdict: accepted

**Source independence:** 14 passages compared with 2 sources, none shared; largest share OAI26lib, 78 of 89 locators; contents compared with OAI26lib (its folder layout, a Lean library having no table of contents) and with OAI26TSF §§8.5–8.7: the 18 sections are groups of library files (17 groups over 7 folders, not one to one with folders), in the order the *Needs:* lines force (1.3 after 1.1–1.2; 2.5–2.8 a chain; 3.13 after 3.9–3.12; 4.14 after 3.13; 4.17 after 4.15–4.16), and the sectioning §§1–17 is the filed text's own; independent of the manuscript's arrangement.

**Research link:** the bank class, beacons and the radar are the interfaces through which ActivationOfProjectedProductsPartV proves the activation inequality (manuscript counterpart OAI26TSF Proposition 8.43 with Assumption 8.62), an input of OpenAI's 2026 formal assemblies on zeros of elliptic L-functions, rank versus order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README Summary and OAI26TSF §§8.5–8.7.

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib and OAI26TSF (openai/math, unrefereed preprint and Lean library, 2026, venue read from the files). Field: number theory, mathematics. The every-prime radar 4.17(f) is the roadmap's own extension of the library's p = 2 statement, along the same route.

**For the human reviewers:** this review raises 2 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** Accepted; four small corrections and two format notes, none blocking. Every line of `packages/ActivationOfProjectedProductsPartIV/README.md` (748 lines) and `Suggested.lean` (69 lines) was read. Every supplier citation was opened at the supplier's current head, every numerical Check was recomputed, every manuscript locator was read in the text, and sixteen files of the formal library were opened and set beside the sections that cite them. No stated result was found false, no supplier section is missing or misdescribed, and no filed statement is dropped, weakened or re-pointed.

Source independence: 14 passages compared with 2 sources, none shared; largest share OAI26lib, 78 of 89 locators; contents compared with OAI26lib (its folder layout, a Lean library having no table of contents) and with OAI26TSF §§8.5–8.7: the 18 sections are groups of library files (17 groups over 7 folders, not one to one with folders), in the order the *Needs:* lines force (1.3 after 1.1–1.2; 2.5–2.8 a chain; 3.13 after 3.9–3.12; 4.14 after 3.13; 4.17 after 4.15–4.16), and the sectioning §§1–17 is the filed text's own; independent of the manuscript's arrangement.

Research link: the bank class, beacons and the radar are the interfaces through which ActivationOfProjectedProductsPartV proves the activation inequality (manuscript counterpart OAI26TSF Proposition 8.43 with Assumption 8.62), an input of OpenAI's 2026 formal assemblies on zeros of elliptic L-functions, rank versus order of vanishing, and finiteness of Tate–Shafarevich groups; rests on the README Summary and OAI26TSF §§8.5–8.7.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published mathematics, personal mathematics and importance for OAI26lib and OAI26TSF (openai/math, unrefereed preprint and Lean library, 2026, venue read from the files). Field: number theory, mathematics. The every-prime radar 4.17(f) is the roadmap's own extension of the library's p = 2 statement, along the same route.

## C01 — Five sections define or prove with activation problems, groupings, boxes and tangents of ActivationOfProjectedProductsPartII §4.14, and their *Needs:* lines do not list it

A reader who takes a *Needs:* line as the list of what a section rests on is misled at 3.9, 3.10, 3.11, 3.13 and 4.14: 3.9 opens with "A an activation problem on ι (ActivationOfProjectedProductsPartII §4.14(a))" (line 343) and its *Needs:* line (line 355) names three other roadmaps only; likewise 3.10 (box, line 373 against line 379), 3.11 (the tangent comparison in the route of (d), line 408 against line 410), 3.13 (ranges and groupings, line 456 against line 471) and 4.14 (the range in the route of (d), line 513 against line 515). The README says so itself, in the Conventions bullet "Needs lines and Dependencies" (line 40), and lists the clauses in the Dependencies paragraphs of Layers 3 and 4 (lines 490 and 651) and in the contracts (line 736), so nothing is hidden and no statement is affected; the cited section exists and states what is used (the citation table below). The smallest change, once ActivationOfProjectedProductsPartII has a folder the section check can read: add `ActivationOfProjectedProductsPartII §4.14` to those five *Needs:* lines and drop the Conventions bullet, which then describes an earlier state of the text.

## C02 — The Check of 1.2 that the renaming hypothesis is needed says x₁² + x₂² differs from (x₁ + x₂)² at x = (1, 1), which holds only when 2 ≠ 0 in A

In the first Check of 1.2 (line 107) the ring A is the arbitrary commutative ring of the statement, and the two values at (1, 1) are 2 and 4. They are equal when 2 = 0 in A, and in characteristic 2 the two chords agree for every x, so there the example does not separate the cases at all; ℤ/2 is the ring in which 4.16 takes its chords. Over ℤ (or ℂ_p) the Check is right as computed: 2 ≠ 4. The smallest change is three words: "which differs from (x₁ + x₂)² at x = (1, 1) in A = ℤ".

## C03 — The Check of 3.10 gives "its Λ-mass is infinite" as the reason why {p_∗ > 0} is not a momentum cell, and Mom itself is a cell of infinite Λ-mass

In the second Check of 3.10 (line 388) the statement is true and so is the parenthesis, but the parenthesis is no reason: Mom is a cell (3.10(a)) and Λ(Mom ∖ {0}) is infinite as well. The reason is the one PressureLawsAndTaggedPackets §1.1 gives in its last bullet and its Check: a cell that does not contain 0 lies in a half-space {⟨x, ·⟩ < c} with c < 0, hence avoids a neighbourhood of 0, and {p_∗ > 0} does not. The smallest change: replace the parenthesis by "(a cell not containing 0 avoids a neighbourhood of 0, PressureLawsAndTaggedPackets §1.1)"; the infinite mass can stay as the consequence it is.

## C04 — `Suggested.lean` and the Conventions present the lexicographic separation 3.12(c) as a headline and as "the one deep step", and it is neither of the README's four headline theorems nor deep

The module docstring of `Suggested.lean` (lines 11–13) says the file states "the headline theorems of the roadmap that are statable there", and the one declaration, `exists_one_le_linearMap_of_isCompact_lexPos`, is none of the four headlines of the Summary (lines 8–11), all of which the docstring then rightly lists as not statable; the Conventions bullet "Formal statements" (line 46) calls it "the one deep step that is statable". Its proof is the two-paragraph induction of the route of 3.12, each step a minimum of a positive continuous function on a compact set. The statement itself is true as typed and at the README's generality (checked below: n = 0, 1, the Check's three vectors, the non-closed counterexample), it is not in Mathlib or Tau Ceti and no sibling states it, and it does not follow by one tactic, so it is not padding by that test. Would either say in both places what it is (an auxiliary statement of 3.12 that happens to be statable, kept as a test of the scores of 3.13), or remove it from the file and let the docstring say that no headline is statable; the README keeps 3.12(c) either way.

## N01 — A roadmap named for comparison has no text yet

The bullet "Words with other meanings" names SimultaneousArithmeticRealizationPartV (line 42), which has no roadmap text yet: it is a filed target on the board, absent from main, from the open pull requests and from the merge order, so a reader cannot open the voices and quotes it is said to have. Would say "the planned SimultaneousArithmeticRealizationPartV", or drop the sentence until that roadmap exists.

## N02 — A Check of 2.8 repeats a supplier's Check

The second Check of 2.8, "Trivial engines make no pool" (line 326), carries the title and the first half of the Check of the same name in PressureLawsAndTaggedPacketsPartIII §1.3; only its clause on the two laws of a hydro engine is new here. Would cite that Check and keep the new clause.

## Citations of other roadmaps (the changed sections are all of them)

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | chunks (l, m, n), slots x_ij, y_ki, entries (k, j), Wet with scalar and matrix case, payoff, fleets |
| 1.1 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | yes | yes | frames, cells, slabs; Λ, mass |
| 1.1 | PressureLawsAndTaggedPacketsPartII §§1.1, 1.2 and 1.3 | yes | yes | core, configurations, holding; costs and fin(v) |
| 1.1 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | windows, tests, Valid, arenas (a), (b) |
| 1.2 | ActivationOfProjectedProductsPartIII §§2.18 and 3.15 | yes | yes | emit_e(w) = Σ_i w(x_ij)·w(y_ri) in §3.15 |
| 1.2 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | (b): actions over a commutative ring, no norm; signal models over ℂ_p are actions |
| 1.2 | PressureLawsAndTaggedPackets §§1.1 and 1.3 | yes | yes | cut, intersection and products laws |
| 1.3 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | yes | yes | |
| 1.3 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (d): Λ({‖x‖ > s}) finite |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (c): Λ has a density |
| 2.4 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | with the rows R(S, L) of its Conventions |
| 2.4 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5 | yes | yes | engines, tapes, used, Mix_u, convex law with real hypotheses |
| 2.5 | ActivationOfProjectedProductsPartIII §§2.18 and 3.15 | yes | yes | fences, cages, ignite, spawn_s, blank and earn |
| 2.5 | PressureLawsAndTaggedPacketsPartV §2.3 | yes | yes | |
| 2.5 | PressureLawsAndTaggedPackets §1.3 | yes | yes | |
| 2.5 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.5 | yes | yes | Has, extras, splits |
| 2.5 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 1.3 | yes | yes | Meets; quotes and implementing tapes; §1.3 names the local worlds by locator, as this README says |
| 2.6 | ActivationOfProjectedProductsPartIII §3.15 | yes | yes | (a): a cage exists on windows |
| 2.6 | PressureLawsAndTaggedPacketsPartIII §§1.2 and 1.3 | yes | yes | |
| 2.8 | ActivationOfProjectedProductsPartIII §3.16 | yes | yes | (a): E_r of fin(v) over R(S, ℂ_p) is a hydro engine, K any field |
| 2.8 | PressureLawsAndTaggedPacketsPartII §§1.4, 1.13, 2.7, 2.9, 3.10 and 3.11 | yes | yes | means; 1.13(e); formulas; the Theorem of 2.9; 3.10(a) limits bounded in r; 3.11(b) the engines E_r with F's mean witness the agreement |
| 2.8 | PressureLawsAndTaggedPacketsPartIII §1.3 | yes | yes | pools, quotes bounded, (a) the arena of a pool |
| 2.8 | ArithmeticTensorProductFormulaPartX §2.5 | yes | yes | recalls PressureLawsAndTaggedPacketsPartII §1.13(e) |
| 3.9 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | |
| 3.9 | PressureLawsAndTaggedPackets §§1.1 and 1.2 | yes | yes | |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | Mom, sectors, cones |
| 3.10 | PressureLawsAndTaggedPackets §1.1 | yes | yes | intersection of cells |
| 3.10 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) interior by strict face inequalities; (c) density c/abs(p)^(d+2), c written κ here |
| 3.11 | PressureLawsAndTaggedPackets §1.1 | yes | yes | t·U a cell for t > 0 |
| 3.11 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | (c) image of Λ under x ↦ a·x is a·Λ; (d) |
| 3.13 | ActivationOfProjectedProductsPartIII §2.18 | yes | yes | both cases of Wet homogeneous (its Checks) |
| 3.13 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (f) charts |
| 4.14 | PressureLawsAndTaggedPacketsPartIV §5.10 | yes | yes | (a) cone closed, (c) polar form; dir(x) = (1, x) |
| 4.14 | PressureLawsAndTaggedPackets §1.2 | yes | yes | mass(slab) = μ_b |
| 4.14 | ArithmeticTensorProductFormulaPartII §1.4 | yes | yes | |
| 4.15 | PressureLawsAndTaggedPackets §§1.4, 1.5 and 2.1 | yes | yes | ghost_0 of a lifted projection; Hit, forward; rule (vi) with d ≥ 0 and the shell {a < q₁ < pa} |
| 4.15 | PressureLawsAndTaggedPacketsPartII §§1.1 and 1.2 | yes | yes | |
| 4.15 | PressureLawsAndTaggedPacketsPartIII §§1.1, 1.2 and 2.4 | yes | yes | 1.1(c); clauses model, wall, copy_bit; 2.4(b), (c) |
| 4.16 | PressureLawsAndTaggedPacketsPartII §§1.2 and 1.3 | yes | yes | holding passes to h∘f and to sums |
| 4.17 | PressureLawsAndTaggedPacketsPartIII §1.2 | yes | yes | clauses base, mono, model, wall, test, add_test |
| 4.17 | PressureLawsAndTaggedPackets §2.1 | yes | yes | WAPI |
| 4.18 | PressureLawsAndTaggedPacketsPartIII §4.9 | yes | yes | (d): WAPI holds |
| 4.18 | ArithmeticTensorProductFormulaPartX §§3.3 and 4.2 | yes | yes | (a′): modular prices over every nonempty set of axes |
| 3.9, 3.10, 3.11, 3.13, 4.14 (Dependencies) | ActivationOfProjectedProductsPartII §4.14 | yes, in the board's package of that roadmap (its design; no folder on main, no open pull request) | yes | (a) problems, range with (p + q)_∗ = 1; (c) groupings, validity; box(c, w) in its Conventions; (e) tangent comparison; see C01 |

The supplier roadmaps are all earlier in the merge order. The disambiguation mentions were opened too: desks of PressureLawsAndTaggedPackets §1.9, glass functions of its §4.1, Witt prisms of PressureLawsAndTaggedPacketsPartIII §3.7, reels of PressureLawsAndTaggedPacketsPartIV, stages and cabins of PressureLawsAndTaggedPacketsPartV §§2.3 and 3.7, beacons of ArithmeticTensorProductFormulaPartV, wallets of SimultaneousFeasibilityOfPrices (N01 for the one that has no text). The downstream citations ActivationOfProjectedProductsPartV §§1.4, 1.5, 2.9(d), 3.14(c), (d) and (f) exist at that roadmap's head and say what the README says of them, and its contract for this roadmap lists the sections the Downstream paragraph names.

## The dependency and section checks

    depcheck: 131 roadmaps, 631 edges, 0 problem(s)

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ActivationOfProjectedProductsPartIII (#8480 at 872a870); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPacketsPartIII (#8415 at 2c122f3); PressureLawsAndTaggedPacketsPartV (#8425 at aa68aba); ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartIV (#8422 at 9924448); ArithmeticTensorProductFormulaPartX (#8408 at 79e6dc6)
    sections: 0 finding(s) against beabfeb70e3f (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No UPWARD, CYCLE, UNRESOLVED or HELD line. The pull request changes only the package folder (README, Suggested.lean, additions.json with no addition, metadata.toml, sources.toml and one file under `reports/`); no gap token and no "must provide" line anywhere in the README.

## The adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| `exists_one_le_linearMap_of_isCompact_lexPos` (3.12(c)); no `variable`, binders n, K, hK, hpos | n = 0; n = 1, K ⊂ (0, ∞) compact; K = {(0,0,1), (1,−5,0), (0,1,−3)}; K = {(0,1,0)} ∪ {(1/m,−1,0)} | n = 0: `toLex 0 < toLex 0` false, K = ∅, f = 0 works; n = 1: f = x/min K ≥ 1; f = 21x₁ + 4x₂ + x₃ gives 1, 1, 1; non-closed K: β ≥ 1 and α/m − β ≥ 1 for all m force −β ≥ 1 | true; compactness needed | none |
| the step of 3.12 (α·f + g > 1) | {g ≤ 1} empty; f < 0 somewhere | empty: α = max(β + 1, 0) with any β; f < 0 excluded by "f ≤ 0 ⇒ f = 0" | true | none |
| 1.1 Wet and credit, chunk (1, 1, 1), q = 1/100 | R(x) = 1, R(y) = 25; R(y) = 24; matrix case | 1 ≤ 4·0.01·25 = 1; payoff 0.8, credit at h = 2 is 1.6; 0.96 < 1 and the matrix case asks n ≤ q²·l, 1 ≤ 10⁻⁴, false | Check true | none |
| 1.1(d) bank class | empty fleet | credit 0, Ask = ∅: cost(c, ts + Full) ≤ cost(c, ts) + cap, which add_test with slack (d, 0) gives for abs(f_i) ≤ 1 | consistent with the arena | none |
| 1.2(a)(i) | I = {1, 2}, φ constant, e full / equality; A = ℤ and A = ℤ/2 | full: (x₁ + x₂)² both sides; equality at (1, 1): 2 against 4 in ℤ, 0 against 0 in ℤ/2 | statement true; Check needs 2 ≠ 0 | C02 |
| 1.2(a)(iv) | ℂ_2, x = 1, y = 3; x = 9/4, y = 1/4; e = ∅ | ‖−8‖ = 1/8 ≤ 1/2; x² − y² = 5 of norm 1 > 1/2 with ‖x‖ = 4; 0 | true; hypothesis needed | none |
| 1.2(b), both claims | U or V empty; W empty; 0 ∈ U in the second claim; cut of G with constant 0 | x or y = 0; e_∅ = 0; U ∩ G_k is a cell and a cut with constant 0 occurs only when 0 ∉ G_k, so the cut law applies to U ∩ G_k; {q₁ > a/4} and {q₁ < a} are cells since a ≠ 0 | true | none |
| 1.3(b), (d) | U itself; d = 1, δ = 0.3 | trivial glass fails the ball clause unless U ⊆ B(p, ε); shifts move both sides by 2(d − B); errors 3·δ/3 | true | none |
| 2.4(a), (c) | empty command; cost(b) = −∞ | Reach(b, β, true) ⇔ cost(b) ≤ β, the forward direction through Keeps at the empty log; convex law silent at −∞ | true | none |
| 2.5(d) and its Check | α = {1, 2}, no record at core(x) | only constants are held; retraction constant onto 1 or 2; leaf (1, 0) gets val(1) or 0 | true | none |
| 2.7(e), (f) | d(L) = 1, h = 1, δ = 1/8, a = 1, b = 2, q + cap = 10, p = 2 | tickets (6, 1, 2.375) and (2, 1, 1.875); midpoint (4, 1, 2.125) = ((10 + 6)/4, d′, 2 + 1/4 − 1/8); p + 4·payoff(h/4 − δ) ≤ q + cap from (q + cap + 3p)/4 | true | none |
| 2.8(a), Checks | engine +∞; scene with two step lengths | +∞ satisfies blank and earn, is not real at the empty tape, so in no pool; no representatives, no formula | true | none |
| 3.9 tints and the two score levels | (10⁻⁶, 10⁻⁶, 10⁻¹², 0); δ = 2·10⁻¹² at w = 0 and at w = 1; the two-lane facet | good; not good; good; s-level 1 + 0 > 0 at the mixed triple, so (d) asks nothing; a t-only clause would read 0 ≤ 0 and force j = j′ | true | none |
| 3.10(a), (b) | f = 0; w_k = 0; ι = ∅, box(3/2, 1) | Mom or ∅; empty interior, a cell; mass (1, 2) = 1/2 > (1 − q)/4 | true; the reason in the second Check is not one | C03 |
| 3.11(a), (b) | q = h = 10⁻⁶; general bounds | n = ⌊692800.607⌋ = 692800; n·h = 0.6928 ≥ 0.692731; c₀ = 1.0000320005; c_(n−1) = 2·e^(−0.0002469) = 1.999506 ≤ 1.999968; gap 1.0001325·10⁻⁶ > 1.000052·10⁻⁶; (1 + 32q)(1 − 2q) > 1 + 10q; (2 − 32q)(1 + 2q) < 2 − 10q; (b): c_i + c_k < 1/10 against c_i, c_k ≥ 1 | true | none |
| 3.11(d) tangent comparison | c = 1, c′ = 1.1, z = 1.02 | tangent(c, z) − tangent(c′, z) = (c − c′)² + 2(z − c)(c − c′) = 0.01 − 0.004 > 0 | true | none |
| 3.13(b), (d) credit | one facet, the tint above; beat | credit = b·(1 − 2q)(1 − 20q)·n·φ; c ≤ 692454.03·φ; ratio 692784.76/692454.03 = 1.000478; (1 − 2q)(1 − 20q)(1 − 600q) ≥ 1 − 622q; beat = 0.086643, 2·beat = 0.173287 < log 2 | true | none |
| 4.14(a), (b), (d) | ι = ∅, d = 0.1, p = −0.05; K = [−1, 1]; q = δ = 10⁻⁶, p_∗ + p′_∗ = 1.5 | dab = 0.346574 < 0.693147; moment = log 2/√2 = 0.490129; s(1 − q) ≥ (1 + 10q)(1 − q) ≥ 1 + q, s(1 + q) ≤ 2, so p′_∗ ∈ (δ, 2δ) and p_∗ > 1 + 8q | true | none |
| 4.15(a), (c) | p = 2, b = (1, 2); c ≤ d·b_b ≤ log p | d ≤ 0.346574; ghost_0(y) and ghost_0(head y) differ by ≤ 1/p ≤ e^(−c); wall at core(−t): −t·q₁ ≥ −t·a on {q₁ ≤ a} | true | none |
| 4.16(a) admissible beats | b = log 2/8 at p = 2, 3, 5, 7, 11, 13, 17; b = log p/(2p²) | 2bp = 0.3466, 0.5199, 0.8664, 1.2130, 1.9062, 2.2527 against log p = 0.6931, 1.0986, 1.6094, 1.9459, 2.3979, 2.5649: admissible; 2.9459 > 2.8332 at 17; p·b ≥ 2b and p²·b = log p/2 | true | none |
| 4.17 steps and 4.17(f) | fee and cap; outside-halo piece; slack; capture at p; p = 3 | cap + Σ(fee + d) = Σ(depth·moment + d); β ≤ dep·p·minima ≤ log p so the piece of norm ≤ 1/p is below e^(−β); −2b + dep·q₁ ≥ 0 since dep·minima ≥ 2b; area(d, i) ⊆ area_p(d, i), halos ⊆ {q₁ > −d} with d ≤ 1/4, Z(j) ⊆ {q₁ > 1}; chord − air − Σ echo ∈ p·ℤ of norm ≤ 1/p; b = 0.061034, 9b = 0.549306 ≤ 1.098612, toll term (log 2)²/4 = 0.120113 | true | none |
| 4.18 | star scene; a scene without modular prices | (a) from PressureLawsAndTaggedPacketsPartIII §4.9(d); (c) from ArithmeticTensorProductFormulaPartX §4.2(a′), nonempty axes; (b) silent without modular prices | true | none |
| Conventions, valuations | ℂ_2 | ‖2‖ = 1/2 = e^(−0.693147); e^(−1) = 0.367879 < 1/2 | true | none |

Declarations and targets: one Lean declaration (Layer 3, no section variable, no instance argument; its type, `∀ (n : ℕ) {K : Set (Fin n → ℝ)}, IsCompact K → (∀ x ∈ K, toLex 0 < toLex x) → ∃ f, ∀ x ∈ K, 1 ≤ f x`, is 3.12(c)); 18 README sections with their bold targets (1.1–1.3, 2.4–2.8, 3.9–3.13, 4.14–4.18).

Headline theorems: the bank inequality at one engine 2.7(f), banks from scenes 2.8(b), the shine theorem 3.13(b) and (d), the radar 4.17, 4.17(f) and 4.18. None is statable at the pins: scenes, configurations, engines, arenas, activation problems, sectors and charts are carriers of other roadmaps, not of Mathlib or Tau Ceti (searched at the pins); the module docstring names each with what it lacks. No sorry'd data, no `set_option`, `theorem` only, four Mathlib imports and no other package.

## Verified sound

- Declarations read: 1 of 1. Targets read: 18 sections of 18, every clause, route, Check and contract line.
- Locators verified: all 11 OAI26TSF locators in the text (Proposition 8.43 on p. 203; Definition 8.44, Theorem 8.45, the rules and hM(1 − M/B) on p. 204; §8.6 from p. 205; §8.6.2 from p. 207 with s = log(p)/(2p²) there and the copy distance sp/a on p. 212, the digit bound and outer limits on p. 213; Definition 8.61 with hA(1 − A/M) and Assumption 8.62 on p. 222). Of the 68 library files cited, 17 opened at the commit and compared: Bank/API (Bank), Bank/Earn (earn_literal over a normed field, pool_bank), Bank/FromScene (from_scene, the pool of 2.8(c)), Weave/Stencil (kept, Stencil, Desk, Scores, Good, Fits, credit, cap), Chorus/Base, Prism/API, Prism/Bins, Prism/Height (three-coordinate lex-positivity and its separation), Prism/Beacon (wires, mark, parses, beat, minima, Good), Prism/Shine, Mist/Halo (tip, halo, dab, halo_settles, dab_low), Mist/Station (depth, band, area, moment_limit, desk, fits), Hoist/Bool (lit, Lit, Beam, beam, lamp, copy, at every prime), Radar/Surface (Cabin, air, In, Out, ports, Shield, Back, Shield.air), Radar/API (toll, Radar at an embedding into ℂ_2), Radar/Rate, RC/Virtual/Evaluation (A is a separation quotient). Each agrees with the section that cites it.
- Checks tested: 38 of 38 recomputed; two carry a small correction (C02, C03), none is false over the ring it is computed in, none is vacuous.
- Sibling citations checked: 43 rows of *Needs:* citations and the one Dependencies citation, all found and stating what is used; 6 downstream citations; 9 disambiguation mentions.
- Mathlib names at the pin: `toLex` and the order of `Pi.Lex` (Order/PiLex.lean); no declaration of Mathlib or Tau Ceti states the separation of 3.12(c); no sibling declares the Lean name or states the lemma.
- Ownership: the family's roadmaps and the PressureLawsAndTaggedPackets parts were searched for the objects this roadmap owns (banks, stencils, beacons, halos, taps, Amplifies, coverFee, Radar, Light); none states them; the stencil of PressureLawsAndTaggedPacketsPartVIII is another object, as the README says.
- Policy: no pull-request number, process narrative, machine path, `lemma`, `set_option` or extraction line number in the README or the Lean file.
- Filed text: 17 sections compared, with the scope, notation, "Why it matters" and source paragraphs; departures: none. Every filed statement, status and Check is carried; the filed citations follow their text to the names it has now (Part II §14(d) to ActivationOfProjectedProductsPartIII §2.18; the actions of the filed §2(b) to PressureLawsAndTaggedPacketsPartV §2.3(b); ArithmeticTensorProductFormulaPartX §§5 and 12(a) to its §§2.5 and 4.2); the filed statements at the prime 2, in ℝ³ and at the beat log 2/8 stay targets beside their general forms (4.17 beside 4.17(f), 3.12(a), (b) beside (c), (d), 3.13(a), (b) beside (c), (d), 2.8(b) beside (c)).

## Not verifiable

- The 51 library files not opened (among them the fifteen RC/Virtual files behind 2.5 other than Evaluation, Chorus/Dial to Lift, Bank/Reel, Tune, Rig, Ticket, Prism/Laser, Seek, Scale, Trace, Mist/Flux, Routing, Radar/Receiver to Charge): their declaration names in the Locators lines were not compared. The T2 statements 2.5(a)–(c) and 2.6(a)–(e) were checked for internal consistency and against their use in 2.7, not against the library's proofs.
- "Proved in the collection's Lean development": nothing was built, here or by the package; the status is the filed one.
- EllipticRank/Production.lean, named in the Locators of 4.18, was not opened.
- ActivationOfProjectedProductsPartII was read in the board's package of that roadmap (its design), the only text it has.

## Source issues

- none

## For the human reviewers

- **Licence.** The sectioning follows groups of files of the formal library (Weave, Chorus, Bank, Prism, Mist, Hoist, Radar; `sources.toml` records Apache-2.0, machine-written); the filed text, board issue 41538, fixes the same sections. Statements are reworded, none copied.
- **Merge order.** `merge-order/ORDER.txt` lists ActivationOfProjectedProductsPartV before this roadmap, and that roadmap's *Needs:* lines cite this one's sections 3.9, 3.10 and others; the dependency check reports no problem. The order is the board's to set.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "1550284fa19f49f58f059b7c7413db52ebfba1ed", "job": "RT-ActivationOfProjectedProductsPartIV~1a", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
