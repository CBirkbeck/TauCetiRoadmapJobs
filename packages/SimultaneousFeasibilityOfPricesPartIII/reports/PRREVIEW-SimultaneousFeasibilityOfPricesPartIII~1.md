# Review of SimultaneousFeasibilityOfPricesPartIII (pull request #8736 at cd8f9a2)
**Verdict:** accepted

**Summary.** Accepted: no finding. The definitions of machines, expeditions, readiness, stages, wallets and cuts, and the statements of all fifteen sections, agree clause by clause with the cited openai/math declarations. The two additions beyond the filed text, the reverse estimate for every working machine (4.13(f)) and the empty state of every expedition (5.15(c)), follow from the library's own routes. Every supplier citation resolves to a section that states what is used. There are two small corrections, both to the pull request's description, and one format note. The human reviewers decide one sequencing question: the two Part I suppliers are still board designs.

## C01 — The description calls every roadmap named in the README that is not on main a consumer, but two of them are the main suppliers.

The description says "Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite." Every section's *Needs:* line cites ActivationOfProjectedProducts (75 citations in all) and SimultaneousFeasibilityOfPrices (32). Neither is on main or in an open roadmap pull request, and the merge-order paragraph names neither, so a reader of the description cannot tell that this roadmap waits on them. Suggested wording: "The *Needs:* lines also cite ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, Part I of each family, which are not yet in the roadmap repository and must merge first; the other roadmaps named in the README and not on main are consumers."

## C02 — The description suggests that `Suggested.lean` states something, but it declares nothing.

"the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" is true only vacuously: the file is an empty namespace, and its docstring explains that none of the four headlines is statable, since the pins have no traces, prices, palettes or wallets. Suggested wording: "`Suggested.lean` declares nothing: none of the four headline theorems is statable at the pins, and its docstring names what each lacks."

## N01 — Supplier ids on the *Needs:* lines and in the Dependencies paragraphs carry no section sign.

The ids are written as "ActivationOfProjectedProducts 3.8" rather than "ActivationOfProjectedProducts §3.8". The repository's parser reads every one correctly: in a test copy of the repository holding the two Part I designs, all 176 *Needs:* references resolved to the named roadmap and none to this one. While those two roadmaps are absent, the section check refuses the signed form. Once they are in the repository, would you add the `§`?

## Verified sound

| statement | instances tried | README side | other side (source, library, supplier) | result | change |
| --- | --- | --- | --- | --- | --- |
| 1.1 relabelling | 3-cycle r→r′→r″ of rate log 2 on start{r}; transposition inside s | H_(start{r′})(r′@0; r∘π = r′) = log 2 = H_(start{r})(r@0; r); start(s) fixed | APP §5.12(a): sym_r∘act_π = sym_(πr); LX/Relabel.lean has all 31 names | agrees; π⁻¹ convention would give r″, not live | none |
| 1.2 thawing | step of start{r} at (r@1, 0); τ = start(s) | H_τ(0; r) = 0 < log 2 (strict); start trace: equal sides | APP §4.10(d) publication; Good.thaw/H_start/H_origin hypotheses identical | agrees | none |
| 1.3 trampoline, bounce | u=2, c=1, ε=0.1, e′=0.5, m=3, e=0.2 | 3.7 + (−1.0) = 2.7 = 2+1+0.3−0.6; err = ℓ + 3ε | LX/Trampoline.lean six fields, Bounce err loss + 3ε; joint bids u+cap+ε+(v+ε) | agrees | none |
| 2.4 machines | T ≡ 0; T = id; vol α = 1 | Active(α,c) RHS = c; id: Active(α,0) holds, Forward(0,1) needs c ≥ vol α | IPC/Machine.lean Works fields = (1)–(11); dust, fee(1) < 1 | both translators excluded at readiness | none |
| 2.5 expeditions, Pay | start{y}; empty coupon list | spent = ht(y); Pay ⇔ spent(τ) ≥ 0 | IPC/Expedition.lean Pay: L·H − 2L·𝔼 − S − fee ≤ spent | agrees | none |
| 2.6 readiness | sixteen clauses one by one; err 0.1, fee 0.01 | 0.37 ≤ 0.77 ≤ 0.11·G (G > 7) | Ready: 16 fields match; wt = (finrank ℚ K)⁻¹; OAI26TSF pp. 240–241 items (1)–(3) | agrees | none |
| 2.7 reads, quotes | start{y}, G = 0 | −e(y) ≤ −e(y) + H·leak ⇔ leak ≥ 0 | Reads, Quote.fresh/realization identical; OAI26TSF Q7 p. 239, p. 242 restrictions | agrees | none |
| 3.8 stages | empty stage (start{y}, ∅, 0) | p(y@(−1)) = −e(y) ≤ −e(y) + 0·leak: state | IPC/Stage.lean Safe/Symmetric/Linear/Absorbs/Sound/State; Def 9.21 p. 246, 9.24 p. 249 | agrees | none |
| 3.9 supplies (headline route) | one ticket at non-native t, lot of two copies; one fresh ticket on start{y} | needs 2 > stock 1; spectator price 0 = 0 | SFP §3.11(b) needs/Has; Spectate.lean Supply.good/p/q/H hypotheses equal | agrees | none |
| 3.10 soundness under every supply (headline) | supplier slot of rate r, t = ±1, 1/2, 2 | t·r + |t|·dust vs t·r + dust: equal; slack dust/2; excess dust | State.opens (R, State, Opens) : Sound; stamp of supplier (rate, dust) SFP §3.11(a) | agrees | none |
| 4.11 values | w = #T.box, empty lot | openings give n, n+1: not coherent | Value.lean: ε-choice if Enough else 0; State.value hypotheses equal | agrees | none |
| 4.12 wallet of a stage | noop block; empty shape | watch = foot~, value 0; wire = H(constant) = 0 | SFP §1.3(c) zero law; APP §4.11(c) | agrees | none |
| 4.13(c) triangle (headline) | w ∈ ℤ/2 rate log 2, A = 0, z = w, x = 0, x′ = w; x = x′ = 0 | LHS log 2 > RHS 0 (x′ not live at A); 0 ≤ log 2 | IPC/Triangle.lean triangle: A@0 = A, G = A + z, x, y live at A | agrees, hypothesis needed | none |
| 4.13(f) reverse estimate (headline) | φ = dust, ψ = fee(vol α); vol α = 0 | ψ + 6φ = fee + 6 dust ≤ 7 fee; equal 7·dust at vol 0 | Ready.trampoline uses only works, forward, active; Mist lemmas only works | (f) holds with parameters | none |
| 5.14 cuts, deals | idle cut (∅, ∅, ∅, 0); hero mint at non-hero t | charge 0, rebate 0, spent unchanged; mint fails | SFP §3.11(c) Mint asks the port's flag; Σ ht(prop) = 0 gives spent − rebate | agrees | none |
| 5.15 twelve laws (headline) | rate 1, err 0.1, fee 0.01; every expedition | 2.2 − 0.9 + 0.07 = 1.37 ≤ 1.77 ≤ 1 + 0.11·G; spent ht(y) | State.sound has the twelve fields of SFP §3.12(d); empty_state needs no readiness | agrees | none |
| Tao10 comparison | Z independent of (X, Y) | H(Z) + H(X−Y) ≤ H(X−Z) + H(Z−Y) | Tao10 Thm 1.10 (16) p. 5, proof p. 8; EntropyAndSourceCoding §1.4 at PLTP Part V head (Y↔Z) | agrees | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤ with T ≤ T, S ≤ S + T, pull-backs |
| 1.1 | ActivationOfProjectedProducts §2.5 | yes, board design head 103f10e | yes | leads, taxes, extended increment |
| 1.1 | ActivationOfProjectedProducts §3.6 | yes, board design head 103f10e | yes | rows, traces, start(s), τ + s, bills (3.6(b)) |
| 1.1 | ActivationOfProjectedProducts §3.7 | yes, board design head 103f10e | yes | test values, valid tests, feet; (b) convergence, (c) depth 0, (d) homogeneity |
| 1.1 | ActivationOfProjectedProducts §3.8 | yes, board design head 103f10e | yes | bids, discounts, appending at a fee, knowledge, liveness (a)–(e) |
| 1.1 | ActivationOfProjectedProducts §4.9 | yes, board design head 103f10e | yes | ρ(s, d) and its value (b), based tests known (c), independent parts (d) |
| 1.1 | ActivationOfProjectedProducts §4.10 | yes, board design head 103f10e | yes | ready pairs, steps, secant bound, publication (d); gap at depth 0 (b) |
| 1.1 | ActivationOfProjectedProducts §4.11 | yes, board design head 103f10e | yes | H at a foot: bids (a)–(b), comparison and subadditivity (c), independent parts (d) |
| 1.1 | ActivationOfProjectedProducts §5.12 | yes, board design head 103f10e | yes | permutations and act (a)–(b), codes and seats (c), extension off a finite set (d) |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 80c867c | yes | order calculus (1.1(o)): transitivity, sums, exact(d, f) ≤ T iff determined |
| 1.2 | ActivationOfProjectedProducts §3.6 | yes, board design head 103f10e | yes | rows, traces, start(s), τ + s, bills (3.6(b)) |
| 1.2 | ActivationOfProjectedProducts §3.7 | yes, board design head 103f10e | yes | test values, valid tests, feet; (b) convergence, (c) depth 0, (d) homogeneity |
| 1.2 | ActivationOfProjectedProducts §3.8 | yes, board design head 103f10e | yes | bids, discounts, appending at a fee, knowledge, liveness (a)–(e) |
| 1.2 | ActivationOfProjectedProducts §4.9 | yes, board design head 103f10e | yes | ρ(s, d) and its value (b), based tests known (c), independent parts (d) |
| 1.2 | ActivationOfProjectedProducts §4.10 | yes, board design head 103f10e | yes | ready pairs, steps, secant bound, publication (d); gap at depth 0 (b) |
| 1.2 | ActivationOfProjectedProducts §4.11 | yes, board design head 103f10e | yes | H at a foot: bids (a)–(b), comparison and subadditivity (c), independent parts (d) |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤ with T ≤ T, S ≤ S + T, pull-backs |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 80c867c | yes | order calculus (1.1(o)): transitivity, sums, exact(d, f) ≤ T iff determined |
| 1.3 | ActivationOfProjectedProducts §2.3 | yes, board design head 103f10e | yes | stitched tests and stitch inequality (2.3(d)) |
| 1.3 | ActivationOfProjectedProducts §3.7 | yes, board design head 103f10e | yes | test values, valid tests, feet; (b) convergence, (c) depth 0, (d) homogeneity |
| 1.3 | ActivationOfProjectedProducts §3.8 | yes, board design head 103f10e | yes | bids, discounts, appending at a fee, knowledge, liveness (a)–(e) |
| 1.3 | ActivationOfProjectedProducts §4.9 | yes, board design head 103f10e | yes | ρ(s, d) and its value (b), based tests known (c), independent parts (d) |
| 1.3 | ActivationOfProjectedProducts §4.11 | yes, board design head 103f10e | yes | H at a foot: bids (a)–(b), comparison and subadditivity (c), independent parts (d) |
| 1.3 | ActivationOfProjectedProducts §5.12 | yes, board design head 103f10e | yes | permutations and act (a)–(b), codes and seats (c), extension off a finite set (d) |
| 1.3 | ActivationOfProjectedProducts §5.13 | yes, board design head 103f10e | yes | fresh seat at depth t adds t·rate (c) |
| 2.4 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤ with T ≤ T, S ≤ S + T, pull-backs |
| 2.4 | ActivationOfProjectedProducts §1.2 | yes, board design head 103f10e | yes | charts; rate(d) = e(d)·D/Z; root height ht/Z (1.2(a)) |
| 2.4 | ActivationOfProjectedProducts §3.6 | yes, board design head 103f10e | yes | rows, traces, start(s), τ + s, bills (3.6(b)) |
| 2.4 | ActivationOfProjectedProducts §3.7 | yes, board design head 103f10e | yes | test values, valid tests, feet; (b) convergence, (c) depth 0, (d) homogeneity |
| 2.4 | ActivationOfProjectedProducts §3.8 | yes, board design head 103f10e | yes | bids, discounts, appending at a fee, knowledge, liveness (a)–(e) |
| 2.4 | ActivationOfProjectedProducts §4.9 | yes, board design head 103f10e | yes | ρ(s, d) and its value (b), based tests known (c), independent parts (d) |
| 2.4 | ActivationOfProjectedProducts §4.11 | yes, board design head 103f10e | yes | H at a foot: bids (a)–(b), comparison and subadditivity (c), independent parts (d) |
| 2.4 | ActivationOfProjectedProducts §5.12 | yes, board design head 103f10e | yes | permutations and act (a)–(b), codes and seats (c), extension off a finite set (d) |
| 2.4 | SimultaneousFeasibilityOfPrices §1.1 | yes, board design head ccc271d | yes | grids, shapes, vol, contexts, clocks with wt, tables, catalogs |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤ with T ≤ T, S ≤ S + T, pull-backs |
| 2.5 | ActivationOfProjectedProducts §1.1 | yes, board design head 103f10e | yes | environments: number field K, units D, Z, roots, Ω (1.1(a)–(c)) |
| 2.5 | ActivationOfProjectedProducts §2.3 | yes, board design head 103f10e | yes | stitched tests and stitch inequality (2.3(d)) |
| 2.5 | ActivationOfProjectedProducts §3.6 | yes, board design head 103f10e | yes | rows, traces, start(s), τ + s, bills (3.6(b)) |
| 2.5 | ActivationOfProjectedProducts §3.8 | yes, board design head 103f10e | yes | bids, discounts, appending at a fee, knowledge, liveness (a)–(e) |
| 2.5 | ActivationOfProjectedProducts §4.11 | yes, board design head 103f10e | yes | H at a foot: bids (a)–(b), comparison and subadditivity (c), independent parts (d) |
| 2.5 | ActivationOfProjectedProducts §5.12 | yes, board design head 103f10e | yes | permutations and act (a)–(b), codes and seats (c), extension off a finite set (d) |
| 2.5 | SimultaneousFeasibilityOfPrices §1.1 | yes, board design head ccc271d | yes | grids, shapes, vol, contexts, clocks with wt, tables, catalogs |
| 2.5 | SimultaneousFeasibilityOfPrices §1.4 | yes, board design head ccc271d | yes | blocks, bundles, full/diff/proj/minusK/minusI |
| 2.5 | SimultaneousFeasibilityOfPrices §1.5 | yes, board design head ccc271d | yes | scale, dust, fee, H; consequences (1.5(b)) |
| 2.5 | SimultaneousFeasibilityOfPrices §1.6 | yes, board design head ccc271d | yes | rolls, coupons, product coupon, palettes, accept |
| 2.6 | ActivationOfProjectedProducts §3.8 | yes, board design head 103f10e | yes | bids, discounts, appending at a fee, knowledge, liveness (a)–(e) |
| 2.6 | ActivationOfProjectedProducts §4.11 | yes, board design head 103f10e | yes | H at a foot: bids (a)–(b), comparison and subadditivity (c), independent parts (d) |
| 2.6 | ActivationOfProjectedProducts §5.12 | yes, board design head 103f10e | yes | permutations and act (a)–(b), codes and seats (c), extension off a finite set (d) |
| 2.6 | SimultaneousFeasibilityOfPrices §1.5 | yes, board design head ccc271d | yes | scale, dust, fee, H; consequences (1.5(b)) |
| 2.6 | SimultaneousFeasibilityOfPrices §1.6 | yes, board design head ccc271d | yes | rolls, coupons, product coupon, palettes, accept |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤ with T ≤ T, S ≤ S + T, pull-backs |
| 2.7 | ActivationOfProjectedProducts §3.7 | yes, board design head 103f10e | yes | test values, valid tests, feet; (b) convergence, (c) depth 0, (d) homogeneity |
| 2.7 | ActivationOfProjectedProducts §4.9 | yes, board design head 103f10e | yes | ρ(s, d) and its value (b), based tests known (c), independent parts (d) |
| 2.7 | SimultaneousFeasibilityOfPrices §1.1 | yes, board design head ccc271d | yes | grids, shapes, vol, contexts, clocks with wt, tables, catalogs |
| 2.7 | SimultaneousFeasibilityOfPrices §1.2 | yes, board design head ccc271d | yes | token catalog and offer (1.2(c)) |
| 2.7 | SimultaneousFeasibilityOfPrices §1.4 | yes, board design head ccc271d | yes | blocks, bundles, full/diff/proj/minusK/minusI |
| 2.7 | SimultaneousFeasibilityOfPrices §1.5 | yes, board design head ccc271d | yes | scale, dust, fee, H; consequences (1.5(b)) |
| 2.7 | SimultaneousFeasibilityOfPrices §1.7 | yes, board design head ccc271d | yes | menus, fitting lists, extras (1.7(a), (c)) |
| 3.8 | ActivationOfProjectedProducts §3.7 | yes, board design head 103f10e | yes | test values, valid tests, feet; (b) convergence, (c) depth 0, (d) homogeneity |
| 3.8 | ActivationOfProjectedProducts §3.8 | yes, board design head 103f10e | yes | bids, discounts, appending at a fee, knowledge, liveness (a)–(e) |
| 3.8 | ActivationOfProjectedProducts §4.9 | yes, board design head 103f10e | yes | ρ(s, d) and its value (b), based tests known (c), independent parts (d) |
| 3.8 | ActivationOfProjectedProducts §4.11 | yes, board design head 103f10e | yes | H at a foot: bids (a)–(b), comparison and subadditivity (c), independent parts (d) |
| 3.8 | ActivationOfProjectedProducts §5.12 | yes, board design head 103f10e | yes | permutations and act (a)–(b), codes and seats (c), extension off a finite set (d) |
| 3.8 | SimultaneousFeasibilityOfPrices §1.1 | yes, board design head ccc271d | yes | grids, shapes, vol, contexts, clocks with wt, tables, catalogs |
| 3.8 | SimultaneousFeasibilityOfPrices §1.6 | yes, board design head ccc271d | yes | rolls, coupons, product coupon, palettes, accept |
| 3.8 | SimultaneousFeasibilityOfPrices §3.11 | yes, board design head ccc271d | yes | stamps, ports, W, supply, wrate/werr/toll, needs/Has, Move, Mint, masks, warm-ups, quotes |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 80c867c | yes | order calculus (1.1(o)): transitivity, sums, exact(d, f) ≤ T iff determined |
| 3.9 | ActivationOfProjectedProducts §3.7 | yes, board design head 103f10e | yes | test values, valid tests, feet; (b) convergence, (c) depth 0, (d) homogeneity |
| 3.9 | ActivationOfProjectedProducts §3.8 | yes, board design head 103f10e | yes | bids, discounts, appending at a fee, knowledge, liveness (a)–(e) |
| 3.9 | ActivationOfProjectedProducts §4.9 | yes, board design head 103f10e | yes | ρ(s, d) and its value (b), based tests known (c), independent parts (d) |
| 3.9 | ActivationOfProjectedProducts §4.10 | yes, board design head 103f10e | yes | ready pairs, steps, secant bound, publication (d); gap at depth 0 (b) |
| 3.9 | ActivationOfProjectedProducts §4.11 | yes, board design head 103f10e | yes | H at a foot: bids (a)–(b), comparison and subadditivity (c), independent parts (d) |
| 3.9 | ActivationOfProjectedProducts §5.12 | yes, board design head 103f10e | yes | permutations and act (a)–(b), codes and seats (c), extension off a finite set (d) |
| 3.9 | ActivationOfProjectedProducts §5.13 | yes, board design head 103f10e | yes | fresh seat at depth t adds t·rate (c) |
| 3.9 | SimultaneousFeasibilityOfPrices §3.11 | yes, board design head ccc271d | yes | stamps, ports, W, supply, wrate/werr/toll, needs/Has, Move, Mint, masks, warm-ups, quotes |
| 3.10 | ActivationOfProjectedProducts §5.12 | yes, board design head 103f10e | yes | permutations and act (a)–(b), codes and seats (c), extension off a finite set (d) |
| 3.10 | ActivationOfProjectedProducts §5.13 | yes, board design head 103f10e | yes | fresh seat at depth t adds t·rate (c) |
| 3.10 | SimultaneousFeasibilityOfPrices §3.11 | yes, board design head ccc271d | yes | stamps, ports, W, supply, wrate/werr/toll, needs/Has, Move, Mint, masks, warm-ups, quotes |
| 4.11 | ActivationOfProjectedProducts §5.12 | yes, board design head 103f10e | yes | permutations and act (a)–(b), codes and seats (c), extension off a finite set (d) |
| 4.11 | SimultaneousFeasibilityOfPrices §2.9 | yes, board design head ccc271d | yes | reindexings preserve bags (2.9(a)) |
| 4.11 | SimultaneousFeasibilityOfPrices §3.11 | yes, board design head ccc271d | yes | stamps, ports, W, supply, wrate/werr/toll, needs/Has, Move, Mint, masks, warm-ups, quotes |
| 4.12 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤ with T ≤ T, S ≤ S + T, pull-backs |
| 4.12 | ActivationOfProjectedProducts §3.7 | yes, board design head 103f10e | yes | test values, valid tests, feet; (b) convergence, (c) depth 0, (d) homogeneity |
| 4.12 | ActivationOfProjectedProducts §3.8 | yes, board design head 103f10e | yes | bids, discounts, appending at a fee, knowledge, liveness (a)–(e) |
| 4.12 | ActivationOfProjectedProducts §4.9 | yes, board design head 103f10e | yes | ρ(s, d) and its value (b), based tests known (c), independent parts (d) |
| 4.12 | ActivationOfProjectedProducts §4.11 | yes, board design head 103f10e | yes | H at a foot: bids (a)–(b), comparison and subadditivity (c), independent parts (d) |
| 4.12 | ActivationOfProjectedProducts §5.12 | yes, board design head 103f10e | yes | permutations and act (a)–(b), codes and seats (c), extension off a finite set (d) |
| 4.12 | SimultaneousFeasibilityOfPrices §1.1 | yes, board design head ccc271d | yes | grids, shapes, vol, contexts, clocks with wt, tables, catalogs |
| 4.12 | SimultaneousFeasibilityOfPrices §1.3 | yes, board design head ccc271d | yes | Invariant and LocalCore (1.3(b)–(c)) |
| 4.12 | SimultaneousFeasibilityOfPrices §1.4 | yes, board design head ccc271d | yes | blocks, bundles, full/diff/proj/minusK/minusI |
| 4.12 | SimultaneousFeasibilityOfPrices §3.11 | yes, board design head ccc271d | yes | stamps, ports, W, supply, wrate/werr/toll, needs/Has, Move, Mint, masks, warm-ups, quotes |
| 4.13 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤ with T ≤ T, S ≤ S + T, pull-backs |
| 4.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 80c867c | yes | order calculus (1.1(o)): transitivity, sums, exact(d, f) ≤ T iff determined |
| 4.13 | ActivationOfProjectedProducts §2.3 | yes, board design head 103f10e | yes | stitched tests and stitch inequality (2.3(d)) |
| 4.13 | ActivationOfProjectedProducts §3.7 | yes, board design head 103f10e | yes | test values, valid tests, feet; (b) convergence, (c) depth 0, (d) homogeneity |
| 4.13 | ActivationOfProjectedProducts §3.8 | yes, board design head 103f10e | yes | bids, discounts, appending at a fee, knowledge, liveness (a)–(e) |
| 4.13 | ActivationOfProjectedProducts §4.11 | yes, board design head 103f10e | yes | H at a foot: bids (a)–(b), comparison and subadditivity (c), independent parts (d) |
| 4.13 | ActivationOfProjectedProducts §5.13 | yes, board design head 103f10e | yes | fresh seat at depth t adds t·rate (c) |
| 5.14 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 80c867c | yes | order calculus (1.1(o)): transitivity, sums, exact(d, f) ≤ T iff determined |
| 5.14 | ActivationOfProjectedProducts §3.7 | yes, board design head 103f10e | yes | test values, valid tests, feet; (b) convergence, (c) depth 0, (d) homogeneity |
| 5.14 | ActivationOfProjectedProducts §3.8 | yes, board design head 103f10e | yes | bids, discounts, appending at a fee, knowledge, liveness (a)–(e) |
| 5.14 | ActivationOfProjectedProducts §4.9 | yes, board design head 103f10e | yes | ρ(s, d) and its value (b), based tests known (c), independent parts (d) |
| 5.14 | ActivationOfProjectedProducts §4.10 | yes, board design head 103f10e | yes | ready pairs, steps, secant bound, publication (d); gap at depth 0 (b) |
| 5.14 | ActivationOfProjectedProducts §4.11 | yes, board design head 103f10e | yes | H at a foot: bids (a)–(b), comparison and subadditivity (c), independent parts (d) |
| 5.14 | ActivationOfProjectedProducts §5.12 | yes, board design head 103f10e | yes | permutations and act (a)–(b), codes and seats (c), extension off a finite set (d) |
| 5.14 | SimultaneousFeasibilityOfPrices §3.11 | yes, board design head ccc271d | yes | stamps, ports, W, supply, wrate/werr/toll, needs/Has, Move, Mint, masks, warm-ups, quotes |
| 5.15 | ActivationOfProjectedProducts §2.3 | yes, board design head 103f10e | yes | stitched tests and stitch inequality (2.3(d)) |
| 5.15 | ActivationOfProjectedProducts §3.7 | yes, board design head 103f10e | yes | test values, valid tests, feet; (b) convergence, (c) depth 0, (d) homogeneity |
| 5.15 | ActivationOfProjectedProducts §3.8 | yes, board design head 103f10e | yes | bids, discounts, appending at a fee, knowledge, liveness (a)–(e) |
| 5.15 | ActivationOfProjectedProducts §4.9 | yes, board design head 103f10e | yes | ρ(s, d) and its value (b), based tests known (c), independent parts (d) |
| 5.15 | ActivationOfProjectedProducts §4.11 | yes, board design head 103f10e | yes | H at a foot: bids (a)–(b), comparison and subadditivity (c), independent parts (d) |
| 5.15 | SimultaneousFeasibilityOfPrices §1.21 | yes, board design head ccc271d | yes | stitching of tests on contexts, pull-backs (b) |
| 5.15 | SimultaneousFeasibilityOfPrices §1.3 | yes, board design head ccc271d | yes | Invariant and LocalCore (1.3(b)–(c)) |
| 5.15 | SimultaneousFeasibilityOfPrices §1.4 | yes, board design head ccc271d | yes | blocks, bundles, full/diff/proj/minusK/minusI |
| 5.15 | SimultaneousFeasibilityOfPrices §1.5 | yes, board design head ccc271d | yes | scale, dust, fee, H; consequences (1.5(b)) |
| 5.15 | SimultaneousFeasibilityOfPrices §1.6 | yes, board design head ccc271d | yes | rolls, coupons, product coupon, palettes, accept |
| 5.15 | SimultaneousFeasibilityOfPrices §2.9 | yes, board design head ccc271d | yes | reindexings preserve bags (2.9(a)) |
| 5.15 | SimultaneousFeasibilityOfPrices §3.11 | yes, board design head ccc271d | yes | stamps, ports, W, supply, wrate/werr/toll, needs/Has, Move, Mint, masks, warm-ups, quotes |
| 5.15 | SimultaneousFeasibilityOfPrices §3.12 | yes, board design head ccc271d | yes | twelve laws Sound (3.12(d)), wallet bank (3.12(e)) |

- Downstream use: 5.15(a) (twelve laws at a state), 7 clauses: expedition → 2.5; ready → 2.6; state → 3.8; opening → 3.8; wallet of S → 4.12; extra → 2.7; Sound(extra) → SimultaneousFeasibilityOfPrices §3.12(d) (design head ccc271d).
- Downstream use: 3.10 (soundness under every supply), 5 clauses: ready → 2.6; state → 3.8; supply off roots τ → 3.8 with ActivationOfProjectedProducts §5.12(c); opens → 3.8; sound → 3.8.
- Downstream use: 4.13(f)(ii) (reverse estimate), 8 clauses: works, Forward, Active, typed → 2.4; live → ActivationOfProjectedProducts §3.8(d); good → §3.7; fuel seat → §5.12(c); τ + {f} → §3.6(b); H → §4.11. Not statable in Lean: the pins have no structure Expedition/Trampoline/Wallet/Palette or a trace type (grep of Mathlib and TauCeti at the pins), and roadmap modules cannot be imported.
- Source locators checked against the text: OAI26TSF Theorem 9.9 p. 238, Q7 p. 239, pp. 240–241 (decorations, Definition 9.16 and capacity, items (1)–(3), score bound), p. 242, Definitions 9.21 p. 246, 9.23 p. 248, 9.24 p. 249 (printed = marker); Tao10 Theorem 1.10 (16) p. 5, Section 2 p. 8; venue of Tao10 confirmed from its DOI record (Combin. Probab. Comput. 19(4), 2010, 603–639).
- OAI26lib: every declaration name of the 15 Locators lines (52 file locators) found in the cached files at 25d68c0, the DeskTheory weight `wt = (finrank ℚ K)⁻¹` included; statements of Machine, Expedition (Pay, Ready, Reads, Quote), Stage, Trampoline, Bounce, Thaw, Triangle, Value, Orbit, Spectate, Split, Reverse, Mist, Stationary read in full.
- Library declarations opened at the pin: `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean), `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean). `Suggested.lean` has no declaration, so there was nothing to `#check` or probe with one tactic.
- Cross-roadmap citations: 119 *Needs:* items resolved (table above); PressureLawsAndTaggedPacketsPartV's EntropyAndSourceCoding §1.4 (comparison only), SimultaneousArithmeticRealizationPartIV §1.1(e) (cites 4.13(c) for its triangle), SimultaneousFeasibilityOfPricesPartII (hands expeditions, stages and readiness to this roadmap) read. Parser probe: with the two Part I designs added to a test copy of the repository, 176 *Needs:* references resolve, none misread, none unresolved.
- Automatic checks: all passed at this head. Dependency check rerun: "depcheck: 124 roadmaps, 563 edges, 0 problem(s)". Section check rerun: "0 finding(s)", citations of PressureLawsAndTaggedPackets and its Part IV read at their open heads. `lake env lean` on `Suggested.lean`: exit 0, no output. The two Part I suppliers are not in the merge order; by their own suppliers (PressureLawsAndTaggedPackets, its Parts II and IV, ConvexAnalysisAndDuality) they fall before this roadmap, so no edge is upward. No change outside the folder, no hidden characters, no TeX, no process words. `metadata.toml`: math.NT, `core = true`, as in Part II.
- Filed text: 15 sections compared; departures: none. Statuses are carried as filed: proved in the collection's Lean development, T1. Citations follow the board's ids: ActivationOfProjectedProducts Part I §n → §k.n, Part I §n → SimultaneousFeasibilityOfPrices §k.n, and PressureLawsAndTaggedPackets §2(a) → §1.6, its id at its open head. 5.14(e) carries the corrected mint flag (the flag of the stamp of t), which was fixed after an earlier red-team finding; the filed "hero flag h", free of t, is false, since a mint with flag hero at a non-hero port fails SimultaneousFeasibilityOfPrices §3.11(c). Beyond the filed text: 4.13(f), 5.15(c), the note that 4.13(c) holds at every trace, the Checks and witnesses, the PressureLawsAndTaggedPacketsPartIV §1.1(o) contract, and the Tao10 classification.
- Overlap check: read SimultaneousFeasibilityOfPricesPartII, ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartV. Shared objects: expeditions and readiness are named by Part II and owned here; the Shannon triangle is owned by PressureLawsAndTaggedPacketsPartV (its addition to EntropyAndSourceCoding Layer 1) and only compared here; the start-trace triangle of SimultaneousArithmeticRealizationPartIV is that roadmap's instance of 4.13(c), which it cites. Searches for trampoline, relabelled trace, thaw, reverse estimate, soundness under every supply and twelve laws found no other owner.

Source independence: whole README scanned for shared 8-word runs against 3 sources (OAI26TSF, Tao10 and 111 cached OAI26lib Lean files), and 19 passages read beside their locators (the comparisons of 2.6, 2.7, 3.8 and 4.13, and the definitions of 1.1–1.3, 2.4–2.7, 3.8, 4.11, 4.13 and 5.15); none shared beyond titles and formulas (longest run 17 words, the manuscript's title and path in References); largest share OAI26lib, 52 of about 66 locators; contents compared with OAI26lib's IPC/LEX files (each section groups one to nine files, in dependency order) and with OAI26TSF Section 9: independent.

Research link: the stages, readiness and twelve laws are the formal counterpart of the hypotheses and stage argument behind Theorem 9.9 (simultaneous feasibility) of OpenAI (2026) on Tate–Shafarevich groups, pp. 238–249; 4.13(c) is the price form of Ruzsa's triangle inequality in entropy form, Tao (2010), Theorem 1.10 (16). Rests on the README and on OAI26TSF and Tao10, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): openai/math at 25d68c0 (OAI26lib IPC/LEX, OAI26TSF, unrefereed) carries every headline and notion (State.sound, State.opens, Ready.reverse, triangle, empty_state); 4.13(f) is Ready.reverse with dust and fee left as parameters, by the library's own route. Field: mathematics. No cited author matches CBirkbeck.

## Not verifiable

- ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices were read at their current board design heads (103f10e, ccc271d). Neither design is accepted yet, so their section ids may still change.
- The LICENSE file of openai/math was not opened; its licence is taken from the filed text and the sources manifest.

## Source issues

- none

## For the human reviewers

- The two Part I suppliers exist only as board design pull requests (heads 103f10e and ccc271d), not in the merge order. Their 107 *Needs:* edges are invisible to the dependency and section checks, so merging this first leaves those citations pointing at roadmaps the repository lacks.
- The README restates in prose, section by section, declarations from 52 cited files of openai/math at 25d68c0. The filed text records the repository as Apache-2.0, and no Lean text is reused (`Suggested.lean` declares nothing).
