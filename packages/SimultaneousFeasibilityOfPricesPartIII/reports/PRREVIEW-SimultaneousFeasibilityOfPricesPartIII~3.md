# Review of SimultaneousFeasibilityOfPricesPartIII (pull request #8736 at cd8f9a2)
**Verdict:** needs changes

**Summary.** Changes are needed for one point, unchanged from the previous review because the head is unchanged: 107 of the 119 supplier citations on the *Needs:* lines go to ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, which are not on main, in no open roadmap pull request and not in the merge order, and they are written without the section sign, the one spelling in which the section check passes over them. The mathematics holds: the definitions and the four headlines agree with the openai/math declarations I opened, every Check I recomputed is true, and the additions 4.13(f) and 5.15(c) follow from the routes written. There are two small corrections, both to the pull request's description, and no format note. The human reviewers decide where the base text of the family is to live.

## R01 (P2) — The 107 citations of ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices on the *Needs:* lines point at roadmaps the repository does not have, and their spelling hides them from the section check

Re-raised: N01 of both passes of the first adversarial round on the package (the citations of the two base roadmaps carry no section sign), answered then as not actionable in the package.

Every one of the fifteen sections rests on these two roadmaps: traces, limiting prices and the entropy at a foot come from the first, palettes, wallets and the twelve laws from the second. An implementer who opens 1.1 finds no text anywhere in the repository for "ActivationOfProjectedProducts 3.8", and the ids cited (3.7(c), 4.9(b), 3.11(c), 3.12(d), …) are those of drafts that can still be renumbered. If this merges as it is, main holds a roadmap none of whose base sections can be read, and the schedule built from the *Needs:* lines sees it as depending only on the two PressureLaws roadmaps.

How I know. Neither name is a folder on main, a roadmap of an open pull request, or a line of the merge order; the only open text that states the objects cited from SimultaneousFeasibilityOfPrices is Layer 0 (0.1–0.12, 0.21) of SimultaneousFeasibilityOfPricesPartII, which the merge order places after this roadmap. The fifteen *Needs:* lines and the five Dependencies paragraphs write these citations as "ActivationOfProjectedProducts 3.8", without "§" (214 occurrences on 20 lines, for instance the *Needs:* line of 1.1, line 78), while "PressureLawsAndTaggedPackets §1.6" on the same lines carries the sign. I ran the section check on the README as it stands: 0 findings, and the only roadmaps it reports reading are PressureLawsAndTaggedPackets and its Part IV. On a copy with the sign restored it reports 107 lines "UNRESOLVED: … no roadmap has that name", which block. The dependency check likewise reports 0 problems and has no edge to either base. So the clean result comes from the spelling, not from the suppliers. The reason given earlier for leaving the citations unsigned (the sign can return only when the two bases have texts the checks read) is correct as a description and is the reason the finding stands on a pull request to the roadmap repository: the unsigned form does not defer the question, it removes 107 unresolved edges from the one check that exists to block them.

Smallest change. Write the citations with their sign (`ActivationOfProjectedProducts §3.8`; a list as `§§`), hold this pull request until both bases have roadmap pull requests, name those in the merge-order paragraph, and re-resolve each cited id against their heads then. Moving the base material into this roadmap is not the repair: it would plan two roadmaps a second time. No statement of this roadmap changes.

## C01 — The description says every roadmap named in the README and not on main is a consumer, but two of them are its main suppliers

"Roadmaps on main are cited by name; everything else named in the README is a consumer, not a prerequisite", and the list of pull requests that must merge first names only the two PressureLaws roadmaps. The README cites ActivationOfProjectedProducts on every *Needs:* line and SimultaneousFeasibilityOfPrices on eleven (107 items). A reader of the description cannot tell that this roadmap waits on both. Text that would be right: "The *Needs:* lines also cite ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, the first parts of the two families, which are not yet in the roadmap repository and must merge first; the other roadmaps named in the README and not on main are consumers."

## C02 — The description suggests that `Suggested.lean` states definitions and theorems, but it declares nothing

"the Lean states only real-bodied definitions and theorems statable against the pinned Mathlib and Tau Ceti" is true only vacuously: the file is a module docstring and an empty namespace, and the docstring says that none of the four headlines is statable at the pins. Text that would be right: "`Suggested.lean` declares nothing: none of the four headline theorems is statable at the pins, and its docstring names what each lacks."

## Verified sound

Previous review (same head; one finding, two small corrections). R01, quoted "ActivationOfProjectedProducts 2.5; ActivationOfProjectedProducts 3.6; …" on the *Needs:* line of 1.1: not repaired, the folder has no changed line; it is R01 above, after my own run of the section check on both spellings. C01, "everything else named in the README is a consumer, not a prerequisite": not repaired. C02, "the Lean states only real-bodied definitions and theorems": not repaired.

| statement | instances tried | README side | other side (source, library, supplier) | result | change |
| --- | --- | --- | --- | --- | --- |
| 1.1 relabelling | 3-cycle r→r′→r″ on start{r}, rate log 2 | (r∘π)(ω) = ω(πr), so r∘π = r′; H(r′@0; r′) = log 2 | LX/Relabel.lean: perm pushes roots, H_perm with A.pull π.act and f∘π.act; perm_mul (πρ) = perm ρ then π | agrees; π⁻¹ would give r″ | none |
| 1.2 thawing | step of start{r} at (r@1, 0) | left 0, right log 2: strict | LX/Thaw.lean: Good.thaw, H_start, H_origin with s ⊆ roots and liveness on start(s) | agrees | none |
| 1.3 trampoline, bounce | u = 2, c = 1, ε = 0.1, e′ = 0.5, m = 3, e = 0.2 | 3.7 − 1.0 = 2.7 = 2 + 1 + 0.3 − 0.6; err ℓ + 3ε | LX/Trampoline.lean: seven fields equal; Bounce.lean: joint bids u + cap + ε + (v + ε), bounce loss + 3ε | agrees | none |
| 2.4 machines | T ≡ 0; T = id at t = 0, b = 1 | T ≡ 0 needs c ≥ vol in Active; id needs c ≥ vol in Forward | IPC/Machine.lean: Works has the eleven clauses; Forward fee (abs t + abs b)·fee; Active on start{f, z} | agrees | none |
| 2.5 expeditions, Pay | empty coupon list; start{y} | Pay ⇔ 0 ≤ spent(τ); spent(start{y}) = ht(y) | Ready.cash calls Pay τ (y + side) (Coupon.pi l) (total fee); Ready.start uses y_ht | agrees | none |
| 2.6 readiness | sixteen clauses one by one; err 0.1, fee 0.01 | 0.37 ≤ 0.77 ≤ 0.11·G | IPC/Expedition.lean Ready: 16 fields; cost is E.ht(raw s) ≤ cost, and Seat.ht gives root height = E.ht d with the division by Z inside | agrees | none |
| 2.7 reads, quotes | start{y}, G = 0 | p(y@(−1)) = −e(y) ≤ −e(y) + H·leak ⇔ leak ≥ 0 | Reads in IPC/Expedition.lean has the same arguments (τ, p, v, side, base, c, x); Quote not reopened | agrees on Reads | none |
| 3.8 stages | empty stage (start{y}, ∅, 0) | leak clause −e(y) ≤ −e(y) + 0 | IPC/Stage.lean: Safe, Symmetric, Linear (abs t ≤ 1), Absorbs, Sound, Stored, State equal; OAI26TSF Def. 9.21: C(t) ≤ tr + h at t = ±1 | agrees | none |
| 3.9 supplies | one ticket at a non-native port, lot of two; one fresh ticket on start{y} | 2 > 1, no opening has the draw; price 0 at depth 0 | Supply: fresh, injective locations, disjoint from r; plus adds sites, box, #a to the ink | agrees | none |
| 3.10 soundness under every supply (headline) | t = ±1, 1/2, 2 at a supplier slot of rate r | t·r + abs(t)·dust against t·r + dust: equal, slack dust/2, excess dust | IPC/Symmetry.lean State.opens (Ready, State, Opens) : Sound; first step: no old ticket shares a slot with a fresh one | agrees | none |
| 4.11 values | w = #T.box on the empty lot | openings give n and n + 1 | IPC/Value.lean: epsilon over openings if Enough, else 0; Coherent stable and equal; State.value hypotheses equal | agrees | none |
| 4.12 wallet of a stage | empty shape I | wire = H(constant) = 0 | IPC/Wire.lean: wallet fields shelf, ink, spent, q, wire as values; Has ⇔ Enough; wireAt = H on the fuelled trace of y − T x | agrees | none |
| 4.13(c) triangle (headline) | w in ℤ/2 of rate log 2, A = 0, z = w; (x, x′) = (0, w) and (0, 0) | log 2 ≤ log 2 + 0 − log 2 = 0 fails; 0 ≤ log 2 holds | IPC/Triangle.lean: A.stamp 0 = A, G = A + tap z, Live A x, Live A y, no Ready | agrees; liveness at A needed | none |
| 4.13(f) reverse estimate (headline) | (t, b) = (1, b), (1, 0), (−1, −b); φ = dust, ψ = fee(vol α); vol α = 0 | fees (1 + abs b)φ, φ, (1 + abs b)φ, all ≤ 2φ; err ψ + 3·2φ; 7·dust at vol 0 | IPC/Reverse.lean: trampoline uses R.works, R.forward, R.active only, ε = 2·dust; reverse at b = 0 gives 7·fee | (f) follows by the library's route | none |
| 5.14 cuts, deals | idle cut (∅, ∅, ∅, 0); a give ticket at a non-hero port, mint with flag hero | charge 0, rebate 0, spent unchanged; mint fails | IPC/Cut.lean Feasible (9 fields), Sound (4 more) equal; Deal.mint takes t.stamp.source = none and t.stamp.hero = hero, 0 < n ≤ stock | agrees | none |
| 5.15 twelve laws (headline) | rate 1, err 0.1, fee 0.01; ht(y) ≠ 0 | 2.2 − 0.9 + 0.07 = 1.37 ≤ 1.77; spent of the empty state = ht(y) | IPC/Stationary.lean: State.sound has twelve fields; empty_state takes no Ready; Ready.start uses y_ht | agrees | none |
| Comparison with the manuscript in 2.6 | items (1)–(3) of "Linearity and repeated translation" | (11) of 2.4; (3) of 2.6 with the reverse estimate derived; (15) one sign, no tiers | OAI26TSF pp. 240–241: linearity up to a free defect; cost τ(abs b + abs t), reverse estimate required; Y ± TX at two tiers | agrees | none |
| Tao10 comparison in 4.13 | X, Y, Z independent | H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y) | Tao10 Thm 1.10 (16), p. 5; rewritten so at the start of its proof, p. 8 | agrees | none |
| *Needs:* lines of 1.1–5.15 | section check on the README and on a copy with "§" restored | 0 findings; 107 UNRESOLVED | no roadmap of either name on main, at an open head or in the merge order | R01 | restore the sign; hold behind the bases |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of the open pull request that adds it | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs; opened |
| 1.1 | ActivationOfProjectedProducts §2.5 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.1 | ActivationOfProjectedProducts §3.6 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.1 | ActivationOfProjectedProducts §3.7 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.1 | ActivationOfProjectedProducts §3.8 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.1 | ActivationOfProjectedProducts §4.9 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.1 | ActivationOfProjectedProducts §4.10 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.1 | ActivationOfProjectedProducts §4.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.1 | ActivationOfProjectedProducts §5.12 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at the head of the open pull request that adds it | yes | clause (o): transitivity, sums, exact(d, f) ≤ T iff T determines f at d; opened |
| 1.2 | ActivationOfProjectedProducts §3.6 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.2 | ActivationOfProjectedProducts §3.7 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.2 | ActivationOfProjectedProducts §3.8 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.2 | ActivationOfProjectedProducts §4.9 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.2 | ActivationOfProjectedProducts §4.10 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.2 | ActivationOfProjectedProducts §4.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of the open pull request that adds it | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs; opened |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at the head of the open pull request that adds it | yes | clause (o): transitivity, sums, exact(d, f) ≤ T iff T determines f at d; opened |
| 1.3 | ActivationOfProjectedProducts §2.3 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.3 | ActivationOfProjectedProducts §3.7 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.3 | ActivationOfProjectedProducts §3.8 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.3 | ActivationOfProjectedProducts §4.9 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.3 | ActivationOfProjectedProducts §4.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.3 | ActivationOfProjectedProducts §5.12 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 1.3 | ActivationOfProjectedProducts §5.13 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.4 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of the open pull request that adds it | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs; opened |
| 2.4 | ActivationOfProjectedProducts §1.2 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.4 | ActivationOfProjectedProducts §3.6 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.4 | ActivationOfProjectedProducts §3.7 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.4 | ActivationOfProjectedProducts §3.8 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.4 | ActivationOfProjectedProducts §4.9 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.4 | ActivationOfProjectedProducts §4.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.4 | ActivationOfProjectedProducts §5.12 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.4 | SimultaneousFeasibilityOfPrices §1.1 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of the open pull request that adds it | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs; opened |
| 2.5 | ActivationOfProjectedProducts §1.1 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.5 | ActivationOfProjectedProducts §2.3 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.5 | ActivationOfProjectedProducts §3.6 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.5 | ActivationOfProjectedProducts §3.8 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.5 | ActivationOfProjectedProducts §4.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.5 | ActivationOfProjectedProducts §5.12 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.5 | SimultaneousFeasibilityOfPrices §1.1 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.5 | SimultaneousFeasibilityOfPrices §1.4 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.5 | SimultaneousFeasibilityOfPrices §1.5 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.5 | SimultaneousFeasibilityOfPrices §1.6 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.6 | ActivationOfProjectedProducts §3.8 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.6 | ActivationOfProjectedProducts §4.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.6 | ActivationOfProjectedProducts §5.12 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.6 | SimultaneousFeasibilityOfPrices §1.5 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.6 | SimultaneousFeasibilityOfPrices §1.6 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of the open pull request that adds it | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs; opened |
| 2.7 | ActivationOfProjectedProducts §3.7 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.7 | ActivationOfProjectedProducts §4.9 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.7 | SimultaneousFeasibilityOfPrices §1.1 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.7 | SimultaneousFeasibilityOfPrices §1.2 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.7 | SimultaneousFeasibilityOfPrices §1.4 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.7 | SimultaneousFeasibilityOfPrices §1.5 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 2.7 | SimultaneousFeasibilityOfPrices §1.7 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.8 | ActivationOfProjectedProducts §3.7 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.8 | ActivationOfProjectedProducts §3.8 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.8 | ActivationOfProjectedProducts §4.9 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.8 | ActivationOfProjectedProducts §4.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.8 | ActivationOfProjectedProducts §5.12 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.8 | SimultaneousFeasibilityOfPrices §1.1 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.8 | SimultaneousFeasibilityOfPrices §1.6 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.8 | SimultaneousFeasibilityOfPrices §3.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at the head of the open pull request that adds it | yes | clause (o): transitivity, sums, exact(d, f) ≤ T iff T determines f at d; opened |
| 3.9 | ActivationOfProjectedProducts §3.7 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.9 | ActivationOfProjectedProducts §3.8 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.9 | ActivationOfProjectedProducts §4.9 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.9 | ActivationOfProjectedProducts §4.10 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.9 | ActivationOfProjectedProducts §4.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.9 | ActivationOfProjectedProducts §5.12 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.9 | ActivationOfProjectedProducts §5.13 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.9 | SimultaneousFeasibilityOfPrices §3.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.10 | ActivationOfProjectedProducts §5.12 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.10 | ActivationOfProjectedProducts §5.13 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 3.10 | SimultaneousFeasibilityOfPrices §3.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.11 | ActivationOfProjectedProducts §5.12 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.11 | SimultaneousFeasibilityOfPrices §2.9 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.11 | SimultaneousFeasibilityOfPrices §3.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.12 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of the open pull request that adds it | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs; opened |
| 4.12 | ActivationOfProjectedProducts §3.7 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.12 | ActivationOfProjectedProducts §3.8 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.12 | ActivationOfProjectedProducts §4.9 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.12 | ActivationOfProjectedProducts §4.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.12 | ActivationOfProjectedProducts §5.12 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.12 | SimultaneousFeasibilityOfPrices §1.1 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.12 | SimultaneousFeasibilityOfPrices §1.3 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.12 | SimultaneousFeasibilityOfPrices §1.4 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.12 | SimultaneousFeasibilityOfPrices §3.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.13 | PressureLawsAndTaggedPackets §1.6 | yes, at the head of the open pull request that adds it | yes | reads, tests, determines, Can, ≤; T ≤ T, S ≤ S + T, pull-backs; opened |
| 4.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at the head of the open pull request that adds it | yes | clause (o): transitivity, sums, exact(d, f) ≤ T iff T determines f at d; opened |
| 4.13 | ActivationOfProjectedProducts §2.3 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.13 | ActivationOfProjectedProducts §3.7 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.13 | ActivationOfProjectedProducts §3.8 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.13 | ActivationOfProjectedProducts §4.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 4.13 | ActivationOfProjectedProducts §5.13 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.14 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes, at the head of the open pull request that adds it | yes | clause (o): transitivity, sums, exact(d, f) ≤ T iff T determines f at d; opened |
| 5.14 | ActivationOfProjectedProducts §3.7 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.14 | ActivationOfProjectedProducts §3.8 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.14 | ActivationOfProjectedProducts §4.9 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.14 | ActivationOfProjectedProducts §4.10 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.14 | ActivationOfProjectedProducts §4.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.14 | ActivationOfProjectedProducts §5.12 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.14 | SimultaneousFeasibilityOfPrices §3.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.15 | ActivationOfProjectedProducts §2.3 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.15 | ActivationOfProjectedProducts §3.7 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.15 | ActivationOfProjectedProducts §3.8 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.15 | ActivationOfProjectedProducts §4.9 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.15 | ActivationOfProjectedProducts §4.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.15 | SimultaneousFeasibilityOfPrices §1.21 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.15 | SimultaneousFeasibilityOfPrices §1.3 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.15 | SimultaneousFeasibilityOfPrices §1.4 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.15 | SimultaneousFeasibilityOfPrices §1.5 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.15 | SimultaneousFeasibilityOfPrices §1.6 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.15 | SimultaneousFeasibilityOfPrices §2.9 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.15 | SimultaneousFeasibilityOfPrices §3.11 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |
| 5.15 | SimultaneousFeasibilityOfPrices §3.12 | no: no roadmap of this name on main, at an open head or in the merge order | not answerable: no text in the repository | written without the sign; R01 |

- Downstream use: 5.15(a) (the twelve laws at a state), 7 clauses: expedition → 2.5; ready → 2.6; state → 3.8; opening → 3.8; wallet of S → 4.12; extra → 2.7; Sound(extra) → SimultaneousFeasibilityOfPrices §3.12(d), which the repository does not have (R01).
- Downstream use: 3.10 (soundness under every supply), 5 clauses: ready → 2.6; state → 3.8; supply off roots τ → 3.8; opens → 3.8; sound → 3.8, whose prices, feet and seats are ActivationOfProjectedProducts §§3.7, 4.11 and 5.12, which the repository does not have (R01).
- Downstream use: 4.13(f)(ii) (the reverse estimate), 8 clauses: works, Forward, Active, typed → 2.4; live, good, fuel seat, τ + {f}, H → ActivationOfProjectedProducts §§3.8(d), 3.7, 5.12(c), 3.6(b) and 4.11 (R01). Not statable in Lean: neither pin has a structure for a trace, a palette, a wallet or an expedition (searched both at the pins: none), so no probe statement could be written.
- Source locators checked against the text, 12: OAI26TSF Theorem 9.9 (p. 238), Q7 (p. 239), "Realizing expressions" and Definition 9.16 with the capacity requirement (p. 240), "Linearity and repeated translation" items (1)–(3) and the score bound (pp. 240–241), the paragraph on Q7 (p. 242), Definitions 9.21 (p. 246), 9.23 with its triangle inequality (p. 248) and 9.24 (p. 249), printed numbers read on pp. 241 and 247; Tao10 Theorem 1.10 (16) (p. 5) and Section 2 (p. 8).
- OAI26lib at 25d68c0, 16 of the 40 cited files opened and compared as statements: Relabel, Thaw, Trampoline, Bounce, Machine, Expedition (Ready, Reads), Stage, Symmetry (State.opens), Value, Wire, Reverse, Triangle, Cut, Deal, Stationary, and LEX/Seat for the height of a seat's root.
- Library declarations opened at the pin, 2: `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean), `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean). `Suggested.lean` has no declaration: nothing to `#check` and nothing for the one-tactic probe; `lake env lean` on it exits 0 with no output.
- Automatic checks: all passed at this head. Rerun: "depcheck: 127 roadmaps, 596 edges, 0 problem(s)"; "sections: 0 finding(s)", reading PressureLawsAndTaggedPackets and PressureLawsAndTaggedPacketsPartIV at the heads of the open pull requests that add them; on a copy with the sign restored, "sections: 107 finding(s)". No change outside the folder. `metadata.toml`: math.NT, `core = true`.
- Filed text: 15 sections compared (all fifteen headings and clause labels; the statements of §§4, 6, 9(d), 13(b)–(e), 14 and 15 of board issue 41542 clause by clause); departures: none. The filed citations "ActivationOfProjectedProducts Part I §n" and "Part I §n" follow the board's names to ActivationOfProjectedProducts §k.n and SimultaneousFeasibilityOfPrices §k.n. Beyond the filed text: 4.13(f), 5.15(c), the sentence that 4.13(c) needs no readiness, the Checks, the PressureLawsAndTaggedPacketsPartIV §1.1(o) contract, Tao10.
- Overlap check: read SimultaneousFeasibilityOfPricesPartII, SimultaneousArithmeticRealizationPartIV, ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartIV; nothing this roadmap owns is shared (Part II hands expeditions, stages and readiness to this roadmap; SimultaneousArithmeticRealizationPartIV cites §4.13(c) for its triangle at a start trace; ActivationOfProjectedProductsPartV names none of trampoline, thawing, expedition). The objects cited from SimultaneousFeasibilityOfPrices are stated in Part II's Layer 0: R01 and the first bullet for the human reviewers.

Source independence: 23 passages compared with 3 sources (16 with OAI26lib, 5 with OAI26TSF, 2 with Tao10), none shared beyond formulas and declaration names; largest share OAI26lib, all 15 Locators lines against 13 places of OAI26TSF; contents compared with the file lists of OAI26lib's LEX and IPC folders (a section groups one to ten files, ordered by its needs) and with OAI26TSF Section 9 (cited at pp. 240–241, 239, 242, 246, 249, 248 in the roadmap's order): independent.

Research link: stages, readiness and the twelve laws are the formal counterpart of the hypotheses of Theorem 9.9 (simultaneous feasibility) of OpenAI (2026), on Tate–Shafarevich groups, pp. 238–249; 4.13(c) is the price form of Ruzsa's triangle inequality in entropy form, Tao (2010), Theorem 1.10 (16). Rests on the README and on OAI26TSF and Tao10, both read.

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): openai/math at 25d68c0, unrefereed, carries the headlines (State.sound, State.opens, Ready.reverse, triangle, empty_state); 4.13(f) is Ready.reverse with dust and fee as parameters. Field: mathematics. Tao10: Combin. Probab. Comput. 19 (2010), compared only. No cited author matches CBirkbeck.

## Not verifiable

- ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices have no text in the roadmap repository; whether their sections state what the 107 citations use could not be read here. The objects of the second were read only as SimultaneousFeasibilityOfPricesPartII restates them (0.11, 0.12).
- 24 of the 40 cited library files were not opened (among them Box, Draw, Stock, Opens, Spectate, Cargo, Orbit, Observe, Beam, Entropy, Mist, Split, Diagonal, Through, Reflect, Sides, Draft, Receipt, Redeem, Honor, Mask); their sections were checked through the Checks and through the files that state the results.
- The LICENSE file of openai/math was not opened; the filed text records Apache-2.0.

## Source issues

- none

## For the human reviewers

- The objects cited from SimultaneousFeasibilityOfPrices §§1.1–3.12 have no roadmap text; the open SimultaneousFeasibilityOfPricesPartII restates them as its Layer 0 and is later in the merge order. Which text owns them decides where this roadmap's citations point.
- The README restates in prose declarations of 40 files of openai/math at 25d68c0, which the filed text records as Apache-2.0; no Lean text is reused (`Suggested.lean` declares nothing).
