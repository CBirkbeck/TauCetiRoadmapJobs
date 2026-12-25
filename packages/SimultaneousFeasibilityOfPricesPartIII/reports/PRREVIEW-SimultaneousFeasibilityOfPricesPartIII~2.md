# Review of SimultaneousFeasibilityOfPricesPartIII (pull request #8736 at cd8f9a2)
**Verdict:** needs changes

**Summary.** Changes are needed for one point, which is about the plan and not the mathematics: 107 of the 119 supplier citations on the *Needs:* lines go to ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, which are neither on main, nor in an open roadmap pull request, nor in the merge order, and they are written without the section sign, in the one form in which the section check does not read them. The statements themselves hold up: the definitions and the four headlines agree with the cited openai/math declarations, every Check I recomputed is true, and the two additions beyond the filed text (4.13(f), 5.15(c)) follow from the library's own routes. There are two small corrections, both to the pull request's description, and no format note. The human reviewers decide where the base text of this family is to live.

## R01 (P2) — The 107 citations of ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices on the *Needs:* lines point at roadmaps the repository does not have, and are written so that the section check cannot see them

Re-raised: N01 of both passes of the first adversarial round on the package (the format note that the citations of the two base roadmaps carry no section sign), which the repair that followed answered as not actionable in the package.

Every one of the fifteen sections rests on these two roadmaps (traces, limiting prices and the entropy at a foot; palettes, wallets and the twelve laws). Neither is on main, in an open roadmap pull request or in the merge order: each exists only as a design on the board, and the design of SimultaneousFeasibilityOfPrices is itself under a request for changes, because the open pull request of SimultaneousFeasibilityOfPricesPartII states the same sections as its own Layer 0 (0.1–0.12, 0.21), and that roadmap is later in the merge order than this one. So an implementer who opens 1.1 today finds no text for "ActivationOfProjectedProducts 3.8", and the section ids cited (3.7(c), 4.9(b), 3.11(c), 3.12(d), …) are those of drafts that may still be renumbered. If this merges first, main holds a roadmap whose whole dependency graph is missing, and the schedule built from the *Needs:* lines treats it as depending only on the two PressureLaws roadmaps.

How I know. The fifteen *Needs:* lines and the five Dependencies paragraphs write these citations as "ActivationOfProjectedProducts 3.8", without "§" (214 occurrences on 20 lines; for instance the *Needs:* line of 1.1, line 78), while the citations of the two PressureLaws roadmaps on the same lines carry the sign. I ran the section check on the README as it is: 0 findings, and it names only PressureLawsAndTaggedPackets and its Part IV as roadmaps it read. I then restored the sign on a copy and ran it again: 107 lines "UNRESOLVED: … no roadmap has that name", one per citation, which block. The dependency check likewise reports 0 problems with 563 edges, none of them to the two bases. The clean result is produced by the spelling, not by the suppliers existing. The reason given earlier for leaving it (the sign can go back only when the two bases have texts the checks read) is true and is exactly why it cannot be left at this stage: on a pull request to the roadmap repository, the unsigned form does not postpone the question, it hides 107 unresolved edges from the check that exists to block them.

Smallest change. Write the 214 citations with their sign (`ActivationOfProjectedProducts §3.8`, lists as `§§`), so that the checks read them, and hold this pull request until both bases have roadmap pull requests; name those in the merge-order paragraph and re-resolve each cited id against their heads then. Moving the base material into this roadmap is not the repair: it would plan two roadmaps a second time. The mathematics of this roadmap needs no change for this.

## C01 — The description says that every roadmap named in the README and not on main is a consumer, but two of them are its main suppliers

"Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite", and the merge-order paragraph ends "It depends on no other author's open pull request", with neither base in its list. The README cites ActivationOfProjectedProducts on every *Needs:* line and SimultaneousFeasibilityOfPrices on eleven of them (107 items). A reader of the description cannot tell that this roadmap waits on both. Text that would be right: "The *Needs:* lines also cite ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, the first parts of the two families, which are not yet in the roadmap repository and must merge first; the other roadmaps named in the README and not on main are consumers."

## C02 — The description suggests that `Suggested.lean` states definitions and theorems, but it declares nothing

"the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" holds only vacuously: the file is a docstring and an empty namespace, and the docstring says that none of the four headlines is statable at the pins. Text that would be right: "`Suggested.lean` declares nothing: none of the four headline theorems is statable at the pins, and its docstring names what each lacks."

## Verified sound

Earlier review (same head, accepted, no finding): its corrections C01 and C02 stand unrepaired, the head being unchanged ("everything else named in the README is a consumer, not a prerequisite"; "the Lean states only real-bodied definitions and theorems"); its format note N01 is R01 above, after running the section check on both spellings.

| statement | instances tried | README side | other side (source, library, supplier) | result | change |
| --- | --- | --- | --- | --- | --- |
| 1.1 relabelling | 3-cycle r→r′→r″, rate log 2, on start{r} | (r∘π)(ω) = ω(πr) = r′; H_(start{r′})(r′@0; r′) = log 2 | base design 5.12(a): act_π(ω)(r) = ω(πr); 4.9(b) value e(r); 31 names found in LX/Relabel.lean | agrees; π⁻¹ would give r″, not based on {r′} | none |
| 1.2 thawing | step of start{r} at (r@1, 0) | H_τ(0; r) = 0 < log 2 = right side of (b) | base design 4.10(d): r@1 ≤ s∗(r@1) for s ≥ 1, appended to 0; Good.thaw, H_start, H_origin hypotheses equal | agrees, strict | none |
| 1.3 trampoline, bounce | u = 2, c = 1, ε = 0.1, e′ = 0.5, m = 3, e = 0.2 | 3.7 + (−1.0) = 2.7 = 2 + 1 + 0.3 − 0.6; err = ℓ + 3ε | LX/Trampoline.lean: seven fields equal; Bounce err loss + 3ε; joint bids u + cap + ε + (v + ε) | agrees | none |
| 2.4 machines | T ≡ 0; T = id; vol α = 1 | T ≡ 0: Active needs c ≥ vol; id: Forward at (0, 1) needs c ≥ vol | IPC/Machine.lean: Works has (1)–(11); dust ≤ 10⁻⁶ and fee(1) < 1 since M ≥ G^64 | both excluded at readiness | none |
| 2.5 expeditions, Pay | start{y}; empty coupon list | spent(start{y}) = ht(y); Pay ⇔ 0 ≤ spent(τ) | IPC/Expedition.lean spent, Pay: L·H − 2L·𝔼 H − S − fee ≤ spent | agrees | none |
| 2.6 readiness | clauses (1)–(16) one by one; err 0.1, fee 0.01 | 0.37 ≤ 0.77 ≤ 0.11·G | Ready has 16 fields; cost: E.ht(raw s) ≤ cost with E.ht = height/Z (Seat.ht); wt = (finrank ℚ K)⁻¹ | agrees | none |
| 2.7 reads, quotes | start{y}, G = 0 | p(y@(−1)) = −e(y) ≤ −e(y) + H·leak ⇔ leak ≥ 0 | Reads, Quote.fresh, Quote.realization equal clause by clause; base = q_τ(mode v, ỹ + side) | agrees | none |
| 3.8 stages | empty stage (start{y}, ∅, 0) | leak clause −e(y) ≤ −e(y) + 0·leak, equality | IPC/Stage.lean Safe, Symmetric, Linear (for t in [−1, 1]), Absorbs, Sound, State equal; OAI26TSF Def. 9.21: C(t) ≤ tr + h at t = ±1 | agrees | none |
| 3.9 supplies | one ticket at non-native t, lot of two copies; one fresh ticket on start{y} | needs 2 > stock 1; p(y + issue(x)) = 0 | Part II §0.11: Has asks non-native ports only; base design 4.9(d) spectators | agrees | none |
| 3.10 soundness under every supply (headline) | supplier slot of rate r; t = ±1, 1/2, 2 | route bound t·r + abs(t)·dust against t·r + dust: equal, dust/2 slack, dust excess | State.opens (Ready, State, Opens) : Sound; supplier stamp (rate, dust) in Part II §0.11(a) | agrees | none |
| 4.11 values | w = #T.box on the empty lot | openings S.plus(∅), S.plus({x}) give n, n + 1 | IPC/Value.lean: epsilon over openings if Enough, else 0; State.value hypotheses equal | agrees | none |
| 4.12 wallet of a stage | noop block; empty shape I | watch = foot~, value 0; wire = H(constant) = 0 | IPC/Wire.lean wallet fields; Model = (Ready, State, Opens); base design 3.7(c), 4.11(c) | agrees | none |
| 4.13(c) triangle (headline) | w ∈ ℤ/2 of rate log 2, A = 0, z = w: (x, x′) = (0, w) and (0, 0) | log 2 ≤ log 2 + 0 − log 2 = 0 fails; 0 ≤ log 2 holds | IPC/Triangle.lean: A.stamp 0 = A, G = A + tap z, Live A x, Live A y; mentions no Ready | agrees; liveness at A needed | none |
| 4.13(f) reverse estimate (headline) | φ = dust, ψ = fee(vol α); vol α = 0 | ψ + 6φ = fee + 6·dust ≤ 7·fee; 7·dust at vol 0 | Ready.trampoline uses works, forward, active only; every Mist lemma uses R.works only | (f) follows by the library's route | none |
| 5.14 cuts, deals | idle cut (∅, ∅, ∅, 0); mint with flag hero at a non-hero t | charge 0, rebate 0, spent unchanged; mint fails | IPC/Cut.lean Feasible, Sound equal; Deal.mint asks t.stamp.hero = hero and source none | agrees | none |
| 5.15 twelve laws (headline) | rate 1, err 0.1, fee 0.01; an expedition with ht(y) ≠ 0 | 2.2 − 0.9 + 0.07 = 1.37 ≤ 1.77; spent of the empty state = ht(y) | State.sound: twelve fields, the laws of Part II §0.12(d); empty_state takes no Ready; Ready.start uses y_ht | agrees | none |
| Tao10 comparison in 4.13 | X, Y, Z independent | H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y) | Tao10 Thm 1.10 (16), p. 5; rewritten so at the start of its proof, p. 8 | agrees | none |
| *Needs:* lines of 1.1–5.15 | section check on the README, and on a copy with "§" restored | 0 findings; then 107 UNRESOLVED | no roadmap of either name on main, at an open head or in the merge order | R01 | restore the sign; hold behind the bases |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs |
| 1.1 | ActivationOfProjectedProducts §2.5 | not in the repository; board design at 103f10e | yes, in that design | leads, taxes, extended increment |
| 1.1 | ActivationOfProjectedProducts §3.6 | not in the repository; board design at 103f10e | yes, in that design | (b) rows, traces, start(s), τ + s, bills |
| 1.1 | ActivationOfProjectedProducts §3.7 | not in the repository; board design at 103f10e | yes, in that design | (b) convergence, (c) retiming and value 0 at depth 0, (d) homogeneity |
| 1.1 | ActivationOfProjectedProducts §3.8 | not in the repository; board design at 103f10e | yes, in that design | (a) bids and their stitch rule, (c) appending, (d) knowledge and liveness, (e) validity and monotone values |
| 1.1 | ActivationOfProjectedProducts §4.9 | not in the repository; board design at 103f10e | yes, in that design | (b) value d·Σe(r) of roots(s, d), (c) based tests known, (d) independent parts |
| 1.1 | ActivationOfProjectedProducts §4.10 | not in the repository; board design at 103f10e | yes, in that design | (b) gap 0 at depth 0, (d) secant bound and publication |
| 1.1 | ActivationOfProjectedProducts §4.11 | not in the repository; board design at 103f10e | yes, in that design | (a) bids, (c) comparison, constants, subadditivity, (d) independent parts |
| 1.1 | ActivationOfProjectedProducts §5.12 | not in the repository; board design at 103f10e | yes, in that design | (a) action on Ω, (c) seats, (d) extension fixing a finite set |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 80c867c | yes | 1.1(o): transitivity, sums, exact(d, f) ≤ T iff T determines f at d |
| 1.2 | ActivationOfProjectedProducts §3.6 | not in the repository; board design at 103f10e | yes, in that design | (b) rows, traces, start(s), τ + s, bills |
| 1.2 | ActivationOfProjectedProducts §3.7 | not in the repository; board design at 103f10e | yes, in that design | (b) convergence, (c) retiming and value 0 at depth 0, (d) homogeneity |
| 1.2 | ActivationOfProjectedProducts §3.8 | not in the repository; board design at 103f10e | yes, in that design | (a) bids and their stitch rule, (c) appending, (d) knowledge and liveness, (e) validity and monotone values |
| 1.2 | ActivationOfProjectedProducts §4.9 | not in the repository; board design at 103f10e | yes, in that design | (b) value d·Σe(r) of roots(s, d), (c) based tests known, (d) independent parts |
| 1.2 | ActivationOfProjectedProducts §4.10 | not in the repository; board design at 103f10e | yes, in that design | (b) gap 0 at depth 0, (d) secant bound and publication |
| 1.2 | ActivationOfProjectedProducts §4.11 | not in the repository; board design at 103f10e | yes, in that design | (a) bids, (c) comparison, constants, subadditivity, (d) independent parts |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 80c867c | yes | 1.1(o): transitivity, sums, exact(d, f) ≤ T iff T determines f at d |
| 1.3 | ActivationOfProjectedProducts §2.3 | not in the repository; board design at 103f10e | yes, in that design | (d) stitched tests and the stitch inequality |
| 1.3 | ActivationOfProjectedProducts §3.7 | not in the repository; board design at 103f10e | yes, in that design | (b) convergence, (c) retiming and value 0 at depth 0, (d) homogeneity |
| 1.3 | ActivationOfProjectedProducts §3.8 | not in the repository; board design at 103f10e | yes, in that design | (a) bids and their stitch rule, (c) appending, (d) knowledge and liveness, (e) validity and monotone values |
| 1.3 | ActivationOfProjectedProducts §4.9 | not in the repository; board design at 103f10e | yes, in that design | (b) value d·Σe(r) of roots(s, d), (c) based tests known, (d) independent parts |
| 1.3 | ActivationOfProjectedProducts §4.11 | not in the repository; board design at 103f10e | yes, in that design | (a) bids, (c) comparison, constants, subadditivity, (d) independent parts |
| 1.3 | ActivationOfProjectedProducts §5.12 | not in the repository; board design at 103f10e | yes, in that design | (a) action on Ω, (c) seats, (d) extension fixing a finite set |
| 1.3 | ActivationOfProjectedProducts §5.13 | not in the repository; board design at 103f10e | yes, in that design | (c) a fresh seat at depth t adds t·rate |
| 2.4 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs |
| 2.4 | ActivationOfProjectedProducts §1.2 | not in the repository; board design at 103f10e | yes, in that design | charts; rate(d) = e(d)·D/Z |
| 2.4 | ActivationOfProjectedProducts §3.6 | not in the repository; board design at 103f10e | yes, in that design | (b) rows, traces, start(s), τ + s, bills |
| 2.4 | ActivationOfProjectedProducts §3.7 | not in the repository; board design at 103f10e | yes, in that design | (b) convergence, (c) retiming and value 0 at depth 0, (d) homogeneity |
| 2.4 | ActivationOfProjectedProducts §3.8 | not in the repository; board design at 103f10e | yes, in that design | (a) bids and their stitch rule, (c) appending, (d) knowledge and liveness, (e) validity and monotone values |
| 2.4 | ActivationOfProjectedProducts §4.9 | not in the repository; board design at 103f10e | yes, in that design | (b) value d·Σe(r) of roots(s, d), (c) based tests known, (d) independent parts |
| 2.4 | ActivationOfProjectedProducts §4.11 | not in the repository; board design at 103f10e | yes, in that design | (a) bids, (c) comparison, constants, subadditivity, (d) independent parts |
| 2.4 | ActivationOfProjectedProducts §5.12 | not in the repository; board design at 103f10e | yes, in that design | (a) action on Ω, (c) seats, (d) extension fixing a finite set |
| 2.4 | SimultaneousFeasibilityOfPrices §1.1 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.1: grids, shapes, contexts, clocks, tables, catalogs |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs |
| 2.5 | ActivationOfProjectedProducts §1.1 | not in the repository; board design at 103f10e | yes, in that design | environments, number field K, units D and Z, roots, Ω |
| 2.5 | ActivationOfProjectedProducts §2.3 | not in the repository; board design at 103f10e | yes, in that design | (d) stitched tests and the stitch inequality |
| 2.5 | ActivationOfProjectedProducts §3.6 | not in the repository; board design at 103f10e | yes, in that design | (b) rows, traces, start(s), τ + s, bills |
| 2.5 | ActivationOfProjectedProducts §3.8 | not in the repository; board design at 103f10e | yes, in that design | (a) bids and their stitch rule, (c) appending, (d) knowledge and liveness, (e) validity and monotone values |
| 2.5 | ActivationOfProjectedProducts §4.11 | not in the repository; board design at 103f10e | yes, in that design | (a) bids, (c) comparison, constants, subadditivity, (d) independent parts |
| 2.5 | ActivationOfProjectedProducts §5.12 | not in the repository; board design at 103f10e | yes, in that design | (a) action on Ω, (c) seats, (d) extension fixing a finite set |
| 2.5 | SimultaneousFeasibilityOfPrices §1.1 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.1: grids, shapes, contexts, clocks, tables, catalogs |
| 2.5 | SimultaneousFeasibilityOfPrices §1.4 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.4: blocks, bundles, entropies |
| 2.5 | SimultaneousFeasibilityOfPrices §1.5 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.5: scale, dust, fee; G^64 ≤ M |
| 2.5 | SimultaneousFeasibilityOfPrices §1.6 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.6: rolls, coupons, palettes |
| 2.6 | ActivationOfProjectedProducts §3.8 | not in the repository; board design at 103f10e | yes, in that design | (a) bids and their stitch rule, (c) appending, (d) knowledge and liveness, (e) validity and monotone values |
| 2.6 | ActivationOfProjectedProducts §4.11 | not in the repository; board design at 103f10e | yes, in that design | (a) bids, (c) comparison, constants, subadditivity, (d) independent parts |
| 2.6 | ActivationOfProjectedProducts §5.12 | not in the repository; board design at 103f10e | yes, in that design | (a) action on Ω, (c) seats, (d) extension fixing a finite set |
| 2.6 | SimultaneousFeasibilityOfPrices §1.5 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.5: scale, dust, fee; G^64 ≤ M |
| 2.6 | SimultaneousFeasibilityOfPrices §1.6 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.6: rolls, coupons, palettes |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs |
| 2.7 | ActivationOfProjectedProducts §3.7 | not in the repository; board design at 103f10e | yes, in that design | (b) convergence, (c) retiming and value 0 at depth 0, (d) homogeneity |
| 2.7 | ActivationOfProjectedProducts §4.9 | not in the repository; board design at 103f10e | yes, in that design | (b) value d·Σe(r) of roots(s, d), (c) based tests known, (d) independent parts |
| 2.7 | SimultaneousFeasibilityOfPrices §1.1 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.1: grids, shapes, contexts, clocks, tables, catalogs |
| 2.7 | SimultaneousFeasibilityOfPrices §1.2 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.2(c): token catalog and offer |
| 2.7 | SimultaneousFeasibilityOfPrices §1.4 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.4: blocks, bundles, entropies |
| 2.7 | SimultaneousFeasibilityOfPrices §1.5 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.5: scale, dust, fee; G^64 ≤ M |
| 2.7 | SimultaneousFeasibilityOfPrices §1.7 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.7: menus, fits, extras |
| 3.8 | ActivationOfProjectedProducts §3.7 | not in the repository; board design at 103f10e | yes, in that design | (b) convergence, (c) retiming and value 0 at depth 0, (d) homogeneity |
| 3.8 | ActivationOfProjectedProducts §3.8 | not in the repository; board design at 103f10e | yes, in that design | (a) bids and their stitch rule, (c) appending, (d) knowledge and liveness, (e) validity and monotone values |
| 3.8 | ActivationOfProjectedProducts §4.9 | not in the repository; board design at 103f10e | yes, in that design | (b) value d·Σe(r) of roots(s, d), (c) based tests known, (d) independent parts |
| 3.8 | ActivationOfProjectedProducts §4.11 | not in the repository; board design at 103f10e | yes, in that design | (a) bids, (c) comparison, constants, subadditivity, (d) independent parts |
| 3.8 | ActivationOfProjectedProducts §5.12 | not in the repository; board design at 103f10e | yes, in that design | (a) action on Ω, (c) seats, (d) extension fixing a finite set |
| 3.8 | SimultaneousFeasibilityOfPrices §1.1 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.1: grids, shapes, contexts, clocks, tables, catalogs |
| 3.8 | SimultaneousFeasibilityOfPrices §1.6 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.6: rolls, coupons, palettes |
| 3.8 | SimultaneousFeasibilityOfPrices §3.11 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.11: stamps, ports, W, Has, Move, Mint |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 80c867c | yes | 1.1(o): transitivity, sums, exact(d, f) ≤ T iff T determines f at d |
| 3.9 | ActivationOfProjectedProducts §3.7 | not in the repository; board design at 103f10e | yes, in that design | (b) convergence, (c) retiming and value 0 at depth 0, (d) homogeneity |
| 3.9 | ActivationOfProjectedProducts §3.8 | not in the repository; board design at 103f10e | yes, in that design | (a) bids and their stitch rule, (c) appending, (d) knowledge and liveness, (e) validity and monotone values |
| 3.9 | ActivationOfProjectedProducts §4.9 | not in the repository; board design at 103f10e | yes, in that design | (b) value d·Σe(r) of roots(s, d), (c) based tests known, (d) independent parts |
| 3.9 | ActivationOfProjectedProducts §4.10 | not in the repository; board design at 103f10e | yes, in that design | (b) gap 0 at depth 0, (d) secant bound and publication |
| 3.9 | ActivationOfProjectedProducts §4.11 | not in the repository; board design at 103f10e | yes, in that design | (a) bids, (c) comparison, constants, subadditivity, (d) independent parts |
| 3.9 | ActivationOfProjectedProducts §5.12 | not in the repository; board design at 103f10e | yes, in that design | (a) action on Ω, (c) seats, (d) extension fixing a finite set |
| 3.9 | ActivationOfProjectedProducts §5.13 | not in the repository; board design at 103f10e | yes, in that design | (c) a fresh seat at depth t adds t·rate |
| 3.9 | SimultaneousFeasibilityOfPrices §3.11 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.11: stamps, ports, W, Has, Move, Mint |
| 3.10 | ActivationOfProjectedProducts §5.12 | not in the repository; board design at 103f10e | yes, in that design | (a) action on Ω, (c) seats, (d) extension fixing a finite set |
| 3.10 | ActivationOfProjectedProducts §5.13 | not in the repository; board design at 103f10e | yes, in that design | (c) a fresh seat at depth t adds t·rate |
| 3.10 | SimultaneousFeasibilityOfPrices §3.11 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.11: stamps, ports, W, Has, Move, Mint |
| 4.11 | ActivationOfProjectedProducts §5.12 | not in the repository; board design at 103f10e | yes, in that design | (a) action on Ω, (c) seats, (d) extension fixing a finite set |
| 4.11 | SimultaneousFeasibilityOfPrices §2.9 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.9(a): reindexings preserve bags |
| 4.11 | SimultaneousFeasibilityOfPrices §3.11 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.11: stamps, ports, W, Has, Move, Mint |
| 4.12 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs |
| 4.12 | ActivationOfProjectedProducts §3.7 | not in the repository; board design at 103f10e | yes, in that design | (b) convergence, (c) retiming and value 0 at depth 0, (d) homogeneity |
| 4.12 | ActivationOfProjectedProducts §3.8 | not in the repository; board design at 103f10e | yes, in that design | (a) bids and their stitch rule, (c) appending, (d) knowledge and liveness, (e) validity and monotone values |
| 4.12 | ActivationOfProjectedProducts §4.9 | not in the repository; board design at 103f10e | yes, in that design | (b) value d·Σe(r) of roots(s, d), (c) based tests known, (d) independent parts |
| 4.12 | ActivationOfProjectedProducts §4.11 | not in the repository; board design at 103f10e | yes, in that design | (a) bids, (c) comparison, constants, subadditivity, (d) independent parts |
| 4.12 | ActivationOfProjectedProducts §5.12 | not in the repository; board design at 103f10e | yes, in that design | (a) action on Ω, (c) seats, (d) extension fixing a finite set |
| 4.12 | SimultaneousFeasibilityOfPrices §1.1 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.1: grids, shapes, contexts, clocks, tables, catalogs |
| 4.12 | SimultaneousFeasibilityOfPrices §1.3 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.3: Invariant, LocalCore |
| 4.12 | SimultaneousFeasibilityOfPrices §1.4 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.4: blocks, bundles, entropies |
| 4.12 | SimultaneousFeasibilityOfPrices §3.11 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.11: stamps, ports, W, Has, Move, Mint |
| 4.13 | PressureLawsAndTaggedPackets §1.6 | yes, open head 4300cfd | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs |
| 4.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 80c867c | yes | 1.1(o): transitivity, sums, exact(d, f) ≤ T iff T determines f at d |
| 4.13 | ActivationOfProjectedProducts §2.3 | not in the repository; board design at 103f10e | yes, in that design | (d) stitched tests and the stitch inequality |
| 4.13 | ActivationOfProjectedProducts §3.7 | not in the repository; board design at 103f10e | yes, in that design | (b) convergence, (c) retiming and value 0 at depth 0, (d) homogeneity |
| 4.13 | ActivationOfProjectedProducts §3.8 | not in the repository; board design at 103f10e | yes, in that design | (a) bids and their stitch rule, (c) appending, (d) knowledge and liveness, (e) validity and monotone values |
| 4.13 | ActivationOfProjectedProducts §4.11 | not in the repository; board design at 103f10e | yes, in that design | (a) bids, (c) comparison, constants, subadditivity, (d) independent parts |
| 4.13 | ActivationOfProjectedProducts §5.13 | not in the repository; board design at 103f10e | yes, in that design | (c) a fresh seat at depth t adds t·rate |
| 5.14 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, open head 80c867c | yes | 1.1(o): transitivity, sums, exact(d, f) ≤ T iff T determines f at d |
| 5.14 | ActivationOfProjectedProducts §3.7 | not in the repository; board design at 103f10e | yes, in that design | (b) convergence, (c) retiming and value 0 at depth 0, (d) homogeneity |
| 5.14 | ActivationOfProjectedProducts §3.8 | not in the repository; board design at 103f10e | yes, in that design | (a) bids and their stitch rule, (c) appending, (d) knowledge and liveness, (e) validity and monotone values |
| 5.14 | ActivationOfProjectedProducts §4.9 | not in the repository; board design at 103f10e | yes, in that design | (b) value d·Σe(r) of roots(s, d), (c) based tests known, (d) independent parts |
| 5.14 | ActivationOfProjectedProducts §4.10 | not in the repository; board design at 103f10e | yes, in that design | (b) gap 0 at depth 0, (d) secant bound and publication |
| 5.14 | ActivationOfProjectedProducts §4.11 | not in the repository; board design at 103f10e | yes, in that design | (a) bids, (c) comparison, constants, subadditivity, (d) independent parts |
| 5.14 | ActivationOfProjectedProducts §5.12 | not in the repository; board design at 103f10e | yes, in that design | (a) action on Ω, (c) seats, (d) extension fixing a finite set |
| 5.14 | SimultaneousFeasibilityOfPrices §3.11 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.11: stamps, ports, W, Has, Move, Mint |
| 5.15 | ActivationOfProjectedProducts §2.3 | not in the repository; board design at 103f10e | yes, in that design | (d) stitched tests and the stitch inequality |
| 5.15 | ActivationOfProjectedProducts §3.7 | not in the repository; board design at 103f10e | yes, in that design | (b) convergence, (c) retiming and value 0 at depth 0, (d) homogeneity |
| 5.15 | ActivationOfProjectedProducts §3.8 | not in the repository; board design at 103f10e | yes, in that design | (a) bids and their stitch rule, (c) appending, (d) knowledge and liveness, (e) validity and monotone values |
| 5.15 | ActivationOfProjectedProducts §4.9 | not in the repository; board design at 103f10e | yes, in that design | (b) value d·Σe(r) of roots(s, d), (c) based tests known, (d) independent parts |
| 5.15 | ActivationOfProjectedProducts §4.11 | not in the repository; board design at 103f10e | yes, in that design | (a) bids, (c) comparison, constants, subadditivity, (d) independent parts |
| 5.15 | SimultaneousFeasibilityOfPrices §1.21 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.21: stitching, pull-backs (b) |
| 5.15 | SimultaneousFeasibilityOfPrices §1.3 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.3: Invariant, LocalCore |
| 5.15 | SimultaneousFeasibilityOfPrices §1.4 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.4: blocks, bundles, entropies |
| 5.15 | SimultaneousFeasibilityOfPrices §1.5 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.5: scale, dust, fee; G^64 ≤ M |
| 5.15 | SimultaneousFeasibilityOfPrices §1.6 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.6: rolls, coupons, palettes |
| 5.15 | SimultaneousFeasibilityOfPrices §2.9 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.9(a): reindexings preserve bags |
| 5.15 | SimultaneousFeasibilityOfPrices §3.11 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.11: stamps, ports, W, Has, Move, Mint |
| 5.15 | SimultaneousFeasibilityOfPrices §3.12 | not in the repository; board design not readable here | read only as SimultaneousFeasibilityOfPricesPartII §0.x at its open head: yes there | 0.12(d): the twelve laws; (e) wallet bank |

- Downstream use: 5.15(a) (the twelve laws at a state), 7 clauses: expedition → 2.5; ready → 2.6; state → 3.8; opening → 3.8; wallet of S → 4.12; extra → 2.7; Sound(extra) → SimultaneousFeasibilityOfPrices §3.12(d), which is not in the repository (R01).
- Downstream use: 3.10 (soundness under every supply), 5 clauses: ready → 2.6; state → 3.8; supply off roots τ → 3.8; opens → 3.8; sound → 3.8, whose prices, feet and seats are ActivationOfProjectedProducts §§3.7, 4.11 and 5.12, not in the repository (R01).
- Downstream use: 4.13(f)(ii) (the reverse estimate), 8 clauses: works, Forward, Active, typed → 2.4; live, good, fuel seat, τ + {f}, H → ActivationOfProjectedProducts §§3.8(d), 3.7, 5.12(c), 3.6(b) and 4.11, not in the repository (R01). Not statable in Lean: neither pin has a trace, a palette, a wallet or an expedition (searched Mathlib and Tau Ceti at the pins for these structures: none).
- Source locators checked against the text, 13: OAI26TSF Theorem 9.9 (p. 238), Q7 (p. 239), "Realizing expressions" and Definition 9.16 (p. 240), "Linearity and repeated translation" items (1)–(3) and the score bound (pp. 240–241), the paragraph on Q7 (p. 242), Definitions 9.21 (p. 246), 9.23 with its triangle inequality (p. 248) and 9.24 (p. 249), printed numbers read on pp. 246–247; Tao10 Theorem 1.10 (16) (p. 5) and Section 2 (p. 8).
- OAI26lib at 25d68c0: 28 of the 40 files the Locators lines cite read (all 293 declaration names cited from them found); Machine, Expedition, Trampoline, Bounce, Thaw, Stage, Value, Wire, Cut, Deal.mint, Receipt, Triangle, Reverse, Mist and Stationary read as statements. The other 12 files (Box, Draw, Orbit, Observe, Beam, Fresh, Play, Through, Reflect, Sides, Mask, TestCast) were not opened.
- Library declarations opened at the pin, 2: `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean), `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean). `Suggested.lean` has no declaration: nothing to `#check` and nothing for the one-tactic probe.
- Automatic checks: all passed at this head. Rerun: "depcheck: 124 roadmaps, 563 edges, 0 problem(s)"; "sections: 0 finding(s)", reading PressureLawsAndTaggedPackets and its Part IV at their open heads; on a copy with the sign restored, "sections: 107 finding(s)". `lake env lean` on `Suggested.lean`: exit 0, no output. No change outside the folder. `metadata.toml`: math.NT, `core = true`.
- Filed text: 15 sections compared; departures: none. Statuses as filed (proved in the collection's Lean development, T1). Citations follow the board's names: Part I §n of each family → §k.n of ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices; PressureLawsAndTaggedPackets §2(a) → §1.6. 5.14(e) reads the filed "hero flag h" as the flag of the stamp of t, the wording a red-team finding settled. Beyond the filed text: 4.13(f), 5.15(c), the remark that 4.13(c) needs no readiness, the Checks, the PressureLawsAndTaggedPacketsPartIV §1.1(o) contract, Tao10.
- Overlap check: read SimultaneousFeasibilityOfPricesPartII, ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartII, PressureLawsAndTaggedPacketsPartV; nothing this roadmap owns is shared (trampoline, thawing, relabelled trace, "under every supply" occur in no other roadmap; Part II hands expeditions, stages and readiness to this one; the Shannon triangle is §1.4 of EntropyAndSourceCoding at the Part V head and only compared). The objects cited from SimultaneousFeasibilityOfPrices are stated by Part II's Layer 0 as well: R01 and the first bullet for the human reviewers.

Source independence: 22 passages compared with 3 sources (15 with OAI26lib, 5 with OAI26TSF, 2 with Tao10), none shared beyond formulas and the manuscript's paragraph titles used as names; largest share OAI26lib, 52 of about 77 locators; contents compared with the file lists of OAI26lib's IPC and LEX folders (sections group one to ten files, in dependency order) and with the order of OAI26TSF Section 9 (cited at pp. 240–241, 239, 242, 246, 249, 248 in that order): independent.

Research link: stages, readiness and the twelve laws are the formal counterpart of the hypotheses of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026), on Tate–Shafarevich groups, pp. 238–249; 4.13(c) is the price form of Ruzsa's triangle inequality in entropy form, Tao (2010), Theorem 1.10 (16). Rests on the README and on OAI26TSF and Tao10, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): openai/math at 25d68c0, unrefereed, carries the headlines (State.sound, State.opens, Ready.reverse, triangle, empty_state); 4.13(f) is Ready.reverse with dust and fee as parameters, proved by the library's route. Field: mathematics. Tao10: Combin. Probab. Comput. 19 (2010), compared only. No cited author matches CBirkbeck.

## Not verifiable

- The design of SimultaneousFeasibilityOfPrices could not be opened here; its sections were read only as SimultaneousFeasibilityOfPricesPartII restates them in its Layer 0 at its open head (0.1–0.7, 0.9, 0.11, 0.12, 0.21).
- ActivationOfProjectedProducts was read as a board design (103f10e), which is not an accepted text; its ids may change.
- Twelve of the forty cited library files were not opened (listed above); their sections were checked through the files that state the results.
- The LICENSE file of openai/math was not opened; the filed text records Apache-2.0.

## Source issues

- none

## For the human reviewers

- The objects cited from SimultaneousFeasibilityOfPrices §§1.1–3.12 exist today only in a board design under a request for changes and, restated, as Layer 0 of the open SimultaneousFeasibilityOfPricesPartII, which is later in the merge order. Which text owns them decides where this roadmap's citations point.
- The README restates in prose declarations of 40 files of openai/math at 25d68c0, which the filed text records as Apache-2.0; no Lean text is reused (`Suggested.lean` declares nothing).
