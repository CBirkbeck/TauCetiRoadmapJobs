<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44916#issuecomment-8047963499 -->
Red team round 1 pass b (claude) of 3dedf3c

Verdict: needs_changes

**Source independence:** 19 passages compared with 3 sources (eight of OAI26TSF at the lines above beside the comparison lines of 2.6, 2.7, 3.8 and 4.13; two of Tao10 beside the Classification of 4.13; the docstrings and field lists of nine files of OAI26lib beside 2.4–2.7, 3.8, 4.11, 5.14 and 5.15), none shared beyond five consecutive words ("at two strictly increasing tiers", OAI26TSF line 11979); largest share OAI26lib, 15 of 27 locators in the layers (11 of OAI26TSF, 1 of Tao10); contents compared with OAI26lib (a folder of modules, no table of contents): independent, the order of the layers being forced by the needs 2.5 → 2.4, 2.6 → 2.5, 3.8 → 2.6, 4.12 → 4.11 → 3.10, 5.15 → 5.14.

**Research link:** the README and OAI26TSF: readiness and the twelve laws are the hypotheses and the wallet laws behind Theorem 9.9 ("Simultaneous feasibility") of the OpenAI manuscript (2026), used by that collection's formal proofs on Ш and on ranks; 4.13(c) is a price analogue of Ruzsa's triangle inequality in entropy form (Tao, 2010, Theorem 1.10), which the manuscript itself adapts (p. 248).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of importance for openai/math, whose files carry 3.10, 4.13(b), (c) and 5.15 (opened at commit 25d68c0); 4.13(f) restates the library's ready form with two parameters. Field: mathematics. No source author matches the pull request's. Tao10 (Combin. Probab. Comput. 19, 2010, venue from the manifest) is compared only.

**For the human reviewers:** this review raises 3 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

1. **F01** (P2) In 5.14(e) the hero flag h of the mint is quantified freely, but a mint at t with flag h holds only when h is the hero flag of the stamp of t

   An implementer who states 5.14(e) as written ("for a port t without source, a hero flag h and 0 < n ≤ stock(give, key t), the wallet of S mints n copies at t with flag h", `packages/SimultaneousFeasibilityOfPricesPartIII/README.md` line 541) states a false theorem: take a deal whose give box has a ticket at a port t without source whose stamp is not a hero, and h = hero. A mint from w to w′ at t with flag h asks, besides "t has no source", "shelf_w(t) = 0" and "n ≤ shelf_w′(t)", that the hero flag of the stamp of t equals h: this is the second field of the library's `Mint` (OAI26lib, lean/OAI/NumberTheory/EllipticRank/Inv/Wallet.lean, the structure Mint, opened at commit 25d68c0), and the only other text of the definition I could open, SimultaneousFeasibilityOfPricesPartII §0.11(c) at its open head, says the same ("the port t has no source and the given hero flag"). The library's theorem behind 5.14(e) carries the hypothesis (IPC/Deal.lean, `mint`: `t.stamp.hero = hero`). The filed text (§14(e), board issue 41542) reads "for a port t without source, hero flag h", where h is an attribute of t; the rewording made it a free parameter. Smallest change: "for a port t without source whose stamp has hero flag h, and 0 < n ≤ stock(give, key t), …". On the instance above the hypothesis then fails, as it must.

**Summary.** One finding (P2), three small corrections and one format note. The statements and Checks of the fifteen sections were tested on the instances of the table below and hold, with one exception; that finding is a hypothesis lost in the rewording of the mint clause of 5.14(e). The two base roadmaps that every section cites exist only as board designs; that was settled at the design stage as not actionable in the package and is passed to the human reviewers again, with one new fact.

## C01 — Three Needs lines omit sections of this roadmap that their statements use

4.12 defines the wallet's spent as spent(τ) and reads tests at mode(v), both of 2.5, and its "S Model T" is readiness of 2.6; its Needs line (line 448) lists neither. 4.11(c) assumes D ready (2.6), not on its Needs line (line 409). 5.14 states spent(post), the rebate Σ_v wt(v)·gain at place(v) (2.5) and typed give tickets and T(f, ·, x′) (2.4); its Needs line (line 553) lists neither. All three are reached through 3.8, so no order is wrong, but a reader who builds 4.12 or 5.14 from its Needs line does not find spent. Adding 2.5 and 2.6 to 4.12, 2.6 to 4.11, and 2.4 and 2.5 to 5.14 (and to the Dependencies sentences) would close it; none creates a cycle.

## C02 — The junk-value Check of 4.11 says every law other than invariant reads the table only at contexts it asks to be available; the cash law reads it at a context it does not ask for

In the Check "The junk value" (line 418) the sentence "Every other law reads the table, if at all, only at contexts it asks to be available" is not what the cash law does: it asks the target to be available, and its ask term reads the table at the target juxtaposed with the supplied noise slots (5.15, cash; 4.12(d)). That context is available, because supplier slots need nothing (3.9, Checks: "any number of copies of a supplier slot"), so the conclusion of the Check stands; the sentence would be exact as "only at contexts that are available under its hypotheses".

## C03 — The Summary and the Downstream list state in the present tense what four roadmaps without a text do

"SimultaneousArithmeticRealizationPartIV states a triangle inequality …", "SimultaneousArithmeticRealizationPartII builds …", "SimultaneousArithmeticRealizationPartV builds … and proves it ready", "SimultaneousFeasibilityOfPricesPartIV peels, produces and executes …" (lines 613–616, and line 493 for the triangle): these four are filed targets on the board with no roadmap text yet, so a reader who looks for the sections finds nothing. The instance claimed for the triangle (τ = start(s ∪ t), A = ρ(t, 0)) I could check only against the filed statement of that part (its §1(e), H₀(t, x + y) ≤ H₀(s ∪ t, z + x) + H₀(s ∪ t, z − y) − H₀(s, z)), where it holds after replacing x by −x and identifying the foot ρ(t, 0) + z with ρ(s ∪ t, 0) for a covering z. "is to build", "is to state" (the wording the base design uses for its planned consumers) would say what is the case.

## N01 — The citations of ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices on the Needs lines and in the Dependencies paragraphs carry no section sign

`ActivationOfProjectedProducts 3.8` (for example line 78) where the prose has `ActivationOfProjectedProducts §3.8`. With the sign the section check answers "no roadmap has that name" for each of them (tried on a copy); without it the check is silent. The sign goes back when the two bases have a text in the roadmap repository; see the first bullet for the human reviewers.

## Adversarial pass

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| Conventions, scale inequalities | J = l = 10^6, L = l^32, G = L^32 | G = 10^6144 > 7; M ≥ G^64 ≥ 1, H = M^(J^4) ≥ M; dust = 1/H ∈ (0, 1); fee(0) = dust | hold | none |
| Conventions, action of π | 3-cycle r ↦ r′ ↦ r″ | sym_r∘act_π = sym_(πr) = sym_r′ (base design 5.12(a)); r∘π⁻¹ = r″ | consistent with 1.1(b) and its Check | none |
| Conventions, p(y@(−1)) on start{y} | d = −1 in q_start(s)(roots(s, d)) = d·Σ e(r) | −e(y) | holds | none |
| 1.1(d) and Check | s = {r, r′}, π = (r r′); s = {r}, π = (r r″) | start(πs) = start(s) though π moves r; start{r″} ≠ start{r} | hold | none |
| 1.2(b) | τ = step of start{r} at (r@1, 0), e(r) = log 2 | left: r@1 appended to 0 at fee 0, so H ≤ 0, and H ≥ 0; right: log 2 | 0 ≤ 0.693147, strict; reverse false | none |
| 1.2(c) | τ = start(s) + t | H_(start(s)+t)(ρ(s,0) + ρ(t,0); f) = H_start(s)(ρ(s,0); f) by base design 4.11(d) | holds | none |
| 1.3(a) | fees u, c, ε, v; depths | copy on M + z (contains (x+z)@0): u + c; forward: + ε; up on v: + ε; stitches 1 ≤ 1+0, 1 ≤ 0+1, m ≤ m+0, 2+b ≤ (1+b)+1 | u + c + ε + v + ε | none |
| 1.3(b) | u = 2, c = 1, ε = 0.1, e′ = 0.5, m = 3, e = 0.2 | 3.7 + (−1.0) = 2.7 = 2 + 1 + 0.3 − 0.6; with H ≥ c − ℓ: p_τ(A + x@1) + m·e ≤ p_ρ(M) + ℓ + 3ε | err = ℓ + 3ε | none |
| 2.4 Checks | T ≡ 0; T = identity, t = 0, b = 1 | Active: vol α ≤ 0 + c; Forward: bid delay·rate(fuel) + c against value vol α + delay·rate(fuel) | each fails for c < vol α; dust, fee(1) < 1 | none |
| 2.5, Pay; spent | empty coupon list; τ = start{y} | L·0 − 2L·0 − 0 − 0 ≤ spent(τ); spent(start{y}) = ht(y) − 0 | Pay ⇔ spent ≥ 0; matches OAI26lib line 62–69 and 50–51 | none |
| 2.6 (1)–(16) | the sixteen fields of Ready, OAI26lib lines 72–106 | one to one; (7): E.ht(raw s) is the station height over Z (LEX/Seat.lean, ht), so "ht(raw s)/Z ≤ cost(s)" is right | match | none |
| 2.6 Checks | err = 0.1, fee = 0.01; t = 0 | 0.37 ≤ 0.77 ≤ G·0.11; fee |0|·dust = 0 follows from (12) | hold | none |
| 2.7 | Reads, Quote, extra against OAI26lib lines 109–142; τ = start{y}, G = 0 | fresh: cold clause G@0 = G, good y + G, p ≤ −e(y) + H·leak; check: −e(y) ≤ −e(y) + H·leak ⇔ leak ≥ 0 | match | none |
| 3.8 definitions | IPC/Stage.lean: owned, buy, Supply, plus, shelf, Safe, Symmetric, slide, Linear, Absorbs, Sound, State | plus: ink + #a; Linear for \|t\| ≤ 1; absorb for distinct tickets at a non-hero port; leak clause −e(y) + ink·leak | match | none |
| 3.8 Check, empty stage | (start{y}, ∅, 0) | foot y@0 good; p(y@(−1)) = −e(y) ≤ −e(y) + 0 | a state, no readiness | none |
| 3.9(a) | S.plus(a).plus(b); one ticket at non-native t, lot of 2 | ink + #a + #b = ink + #(a ∪ b), a and b disjoint by sites; needs 2 > stock 1, fresh tickets only at native ports | transitive; no draw | none |
| 3.9(c) Check | S = (start{y}, ∅, 0), one fresh ticket | p(y + issue_s(x)) = p(y@0) = 0 | holds | none |
| 3.10, fresh linearity | t = 1, −1, 1/2, 2 | t·r + \|t\|·dust against t·r + dust: equal, equal, slack dust/2, excess dust | needs \|t\| ≤ 1; supplier stamp (rate, dust) as in SimultaneousFeasibilityOfPricesPartII §0.11(a) | none |
| 4.11 value, coherence | w = #T.box, empty lot | values n and n + 1 at S.plus(∅), S.plus({x}) | not coherent; value depends on the choice; definition matches IPC/Value.lean | none |
| 4.11 junk value | context the wallet lacks; cash law | 0 ≤ 0, 0 = 0; cash reads at target ⊔ supply(noise), available | conclusion holds; one sentence inexact | C02 |
| 4.12 Checks | noop block; empty shape | film = tray(box x), watch = foot, value 0; H(constant) = 0 | hold | none |
| 4.13(c) | A = 0, z = w (rate log 2), (x, x′) = (0, w), then (0, 0) | log 2 against log 2 + 0 − log 2 = 0 (x′ not live at A); 0 ≤ log 2 | hypothesis needed; statement matches IPC/Triangle.lean, which has no hypothesis on D | none |
| 4.13(c) route | stitch of J from L and R | A ≤ L, A@0 = A ≤ R; x − x′: 1 ≤ 1 + 0; z − x: 0 ≤ 1 − 1; A@(−1) ≤ A | sum H + H + p | none |
| 4.13(f)(i) | Forward(α, φ) at (1, b), (1, 0), (−1, −b), \|b\| ≤ 1 | fees (1 + \|b\|)φ ≤ 2φ, φ ≤ 2φ, (1 + \|b\|)φ ≤ 2φ; fuel depth delay·(−b) = −m; copy (1 − 0)·vol α | a trampoline with ε = 2φ, ℓ = ψ | none |
| 4.13(f)(ii)–(iv) | b = 0; φ = dust, ψ = fee(vol α); vol α = 0 | err = ψ + 3·2φ; fee + 6·dust ≤ 7·fee; 7·dust = 7·dust; (iv): p_(τ+{f})(A + f + z@(−1)) = p_τ(A + z@(−1)) | (b), (d) are the case; (b) matches IPC/Reverse.lean | none |
| 4.13 Classification | Tao10 (16) with (X, Y, Z) ↦ (x, z, x′) | H(X − Z) ≤ H(X − Y) + H(Y − Z) − H(Y); p_τ(A + z@(−1)) in the place of −H(Y) | signs agree | none |
| 5.14 definitions | IPC/Cut.lean: Cut, hold, foyer, tape, charge, rebate, post, Feasible, Sound | charge = p_foyer(freeze + hold), hold at depth 0, so it is the charge of the step | match | none |
| 5.14(e), mint | t without source, not hero, h = hero | Mint asks hero(t) = h: false | hypothesis missing | R01 |
| 5.14 Checks | idle cut; composed receipts | charge 0, rebate 0 (gap of a depth-0 foot is 0); blanks(t) = 0, ink ≤ w.ink + blanks(l ⊔ m) ≤ w.ink + size(l ⊔ m) | hold | none |
| 5.15(a) | the twelve laws as in SimultaneousFeasibilityOfPricesPartII §0.12(d); IPC/Stationary.lean | cash and honors carry ink ≤ H; the library's proof discards it for cash and uses it for honors | route agrees | none |
| 5.15 diag | rate 1, err 0.1, fee 0.01 | 2.2 − 0.9 + 0.07 = 1.37 ≤ 1.77 ≤ 1 + G·0.11 | holds | none |
| 5.15(b), (c) | every D; D ready | empty_state has no readiness hypothesis; spent = ht(y); 0 under (5) | match (IPC/Stationary.lean) | none |

Declarations of `Suggested.lean`: none (0 definitions, 0 theorems; one import, one module docstring, an empty namespace). Bold targets of the README: 15 sections (1.1–5.15), all in the table.

## Supplier citations

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | open head | yes | reads, tests, ≤, pull-backs |
| 1.1 | ActivationOfProjectedProducts 2.5 | board design only | yes, in that design | leads, taxes, extended increment |
| 1.1 | ActivationOfProjectedProducts 3.6 | board design only | yes, in that design | rows, traces, start(s), τ + s, bills |
| 1.1 | ActivationOfProjectedProducts 3.7 | board design only | yes, in that design | test values, valid tests, feet, (b)–(d) |
| 1.1 | ActivationOfProjectedProducts 3.8 | board design only | yes, in that design | bids, discounts, appending, knowledge, liveness |
| 1.1 | ActivationOfProjectedProducts 4.9 | board design only | yes, in that design | ρ(s, d), based tests known, independent parts |
| 1.1 | ActivationOfProjectedProducts 4.10 | board design only | yes, in that design | savings, ready pairs, steps, secant bound |
| 1.1 | ActivationOfProjectedProducts 4.11 | board design only | yes, in that design | H at a foot, (a)–(d) |
| 1.1 | ActivationOfProjectedProducts 5.12 | board design only | yes, in that design | permutations of roots, codes, seats, batches |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes, clause (o) | order calculus on tests |
| 1.2 | ActivationOfProjectedProducts 3.6 | board design only | yes, in that design | rows, traces, start(s), τ + s, bills |
| 1.2 | ActivationOfProjectedProducts 3.7 | board design only | yes, in that design | test values, valid tests, feet, (b)–(d) |
| 1.2 | ActivationOfProjectedProducts 3.8 | board design only | yes, in that design | bids, discounts, appending, knowledge, liveness |
| 1.2 | ActivationOfProjectedProducts 4.9 | board design only | yes, in that design | ρ(s, d), based tests known, independent parts |
| 1.2 | ActivationOfProjectedProducts 4.10 | board design only | yes, in that design | savings, ready pairs, steps, secant bound |
| 1.2 | ActivationOfProjectedProducts 4.11 | board design only | yes, in that design | H at a foot, (a)–(d) |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | open head | yes | reads, tests, ≤, pull-backs |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes, clause (o) | order calculus on tests |
| 1.3 | ActivationOfProjectedProducts 2.3 | board design only | yes, in that design | stitched tests, clause (d) |
| 1.3 | ActivationOfProjectedProducts 3.7 | board design only | yes, in that design | test values, valid tests, feet, (b)–(d) |
| 1.3 | ActivationOfProjectedProducts 3.8 | board design only | yes, in that design | bids, discounts, appending, knowledge, liveness |
| 1.3 | ActivationOfProjectedProducts 4.9 | board design only | yes, in that design | ρ(s, d), based tests known, independent parts |
| 1.3 | ActivationOfProjectedProducts 4.11 | board design only | yes, in that design | H at a foot, (a)–(d) |
| 1.3 | ActivationOfProjectedProducts 5.12 | board design only | yes, in that design | permutations of roots, codes, seats, batches |
| 1.3 | ActivationOfProjectedProducts 5.13 | board design only | yes, in that design | fresh seat at depth t, clause (c) |
| 2.4 | PressureLawsAndTaggedPackets §1.6 | open head | yes | reads, tests, ≤, pull-backs |
| 2.4 | ActivationOfProjectedProducts 1.2 | board design only | yes, in that design | charts, rate(d), ht(r) |
| 2.4 | ActivationOfProjectedProducts 3.6 | board design only | yes, in that design | rows, traces, start(s), τ + s, bills |
| 2.4 | ActivationOfProjectedProducts 3.7 | board design only | yes, in that design | test values, valid tests, feet, (b)–(d) |
| 2.4 | ActivationOfProjectedProducts 3.8 | board design only | yes, in that design | bids, discounts, appending, knowledge, liveness |
| 2.4 | ActivationOfProjectedProducts 4.9 | board design only | yes, in that design | ρ(s, d), based tests known, independent parts |
| 2.4 | ActivationOfProjectedProducts 4.11 | board design only | yes, in that design | H at a foot, (a)–(d) |
| 2.4 | ActivationOfProjectedProducts 5.12 | board design only | yes, in that design | permutations of roots, codes, seats, batches |
| 2.4 | SimultaneousFeasibilityOfPrices 1.1 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.1 (open head) | grids, shapes, contexts, clocks, tables, catalogs |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | open head | yes | reads, tests, ≤, pull-backs |
| 2.5 | ActivationOfProjectedProducts 1.1 | board design only | yes, in that design | environments, roots, Ω |
| 2.5 | ActivationOfProjectedProducts 2.3 | board design only | yes, in that design | stitched tests, clause (d) |
| 2.5 | ActivationOfProjectedProducts 3.6 | board design only | yes, in that design | rows, traces, start(s), τ + s, bills |
| 2.5 | ActivationOfProjectedProducts 3.8 | board design only | yes, in that design | bids, discounts, appending, knowledge, liveness |
| 2.5 | ActivationOfProjectedProducts 4.11 | board design only | yes, in that design | H at a foot, (a)–(d) |
| 2.5 | ActivationOfProjectedProducts 5.12 | board design only | yes, in that design | permutations of roots, codes, seats, batches |
| 2.5 | SimultaneousFeasibilityOfPrices 1.1 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.1 (open head) | grids, shapes, contexts, clocks, tables, catalogs |
| 2.5 | SimultaneousFeasibilityOfPrices 1.4 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.4 (open head) | blocks, bundles |
| 2.5 | SimultaneousFeasibilityOfPrices 1.5 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.5 (open head) | the scale, dust, fee |
| 2.5 | SimultaneousFeasibilityOfPrices 1.6 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.6 (open head) | rolls, coupons, palettes |
| 2.6 | ActivationOfProjectedProducts 3.8 | board design only | yes, in that design | bids, discounts, appending, knowledge, liveness |
| 2.6 | ActivationOfProjectedProducts 4.11 | board design only | yes, in that design | H at a foot, (a)–(d) |
| 2.6 | ActivationOfProjectedProducts 5.12 | board design only | yes, in that design | permutations of roots, codes, seats, batches |
| 2.6 | SimultaneousFeasibilityOfPrices 1.5 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.5 (open head) | the scale, dust, fee |
| 2.6 | SimultaneousFeasibilityOfPrices 1.6 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.6 (open head) | rolls, coupons, palettes |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | open head | yes | reads, tests, ≤, pull-backs |
| 2.7 | ActivationOfProjectedProducts 3.7 | board design only | yes, in that design | test values, valid tests, feet, (b)–(d) |
| 2.7 | ActivationOfProjectedProducts 4.9 | board design only | yes, in that design | ρ(s, d), based tests known, independent parts |
| 2.7 | SimultaneousFeasibilityOfPrices 1.1 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.1 (open head) | grids, shapes, contexts, clocks, tables, catalogs |
| 2.7 | SimultaneousFeasibilityOfPrices 1.2 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.2 (open head) | tokens, offer |
| 2.7 | SimultaneousFeasibilityOfPrices 1.4 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.4 (open head) | blocks, bundles |
| 2.7 | SimultaneousFeasibilityOfPrices 1.5 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.5 (open head) | the scale, dust, fee |
| 2.7 | SimultaneousFeasibilityOfPrices 1.7 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.7 (open head) | menus, fits, extras |
| 3.8 | ActivationOfProjectedProducts 3.7 | board design only | yes, in that design | test values, valid tests, feet, (b)–(d) |
| 3.8 | ActivationOfProjectedProducts 3.8 | board design only | yes, in that design | bids, discounts, appending, knowledge, liveness |
| 3.8 | ActivationOfProjectedProducts 4.9 | board design only | yes, in that design | ρ(s, d), based tests known, independent parts |
| 3.8 | ActivationOfProjectedProducts 4.11 | board design only | yes, in that design | H at a foot, (a)–(d) |
| 3.8 | ActivationOfProjectedProducts 5.12 | board design only | yes, in that design | permutations of roots, codes, seats, batches |
| 3.8 | SimultaneousFeasibilityOfPrices 1.1 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.1 (open head) | grids, shapes, contexts, clocks, tables, catalogs |
| 3.8 | SimultaneousFeasibilityOfPrices 1.6 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.6 (open head) | rolls, coupons, palettes |
| 3.8 | SimultaneousFeasibilityOfPrices 3.11 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.11 (open head) | stamps, ports, W, wallets, Has, moves, mints |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes, clause (o) | order calculus on tests |
| 3.9 | ActivationOfProjectedProducts 3.7 | board design only | yes, in that design | test values, valid tests, feet, (b)–(d) |
| 3.9 | ActivationOfProjectedProducts 3.8 | board design only | yes, in that design | bids, discounts, appending, knowledge, liveness |
| 3.9 | ActivationOfProjectedProducts 4.9 | board design only | yes, in that design | ρ(s, d), based tests known, independent parts |
| 3.9 | ActivationOfProjectedProducts 4.10 | board design only | yes, in that design | savings, ready pairs, steps, secant bound |
| 3.9 | ActivationOfProjectedProducts 4.11 | board design only | yes, in that design | H at a foot, (a)–(d) |
| 3.9 | ActivationOfProjectedProducts 5.12 | board design only | yes, in that design | permutations of roots, codes, seats, batches |
| 3.9 | ActivationOfProjectedProducts 5.13 | board design only | yes, in that design | fresh seat at depth t, clause (c) |
| 3.9 | SimultaneousFeasibilityOfPrices 3.11 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.11 (open head) | stamps, ports, W, wallets, Has, moves, mints |
| 3.10 | ActivationOfProjectedProducts 5.12 | board design only | yes, in that design | permutations of roots, codes, seats, batches |
| 3.10 | ActivationOfProjectedProducts 5.13 | board design only | yes, in that design | fresh seat at depth t, clause (c) |
| 3.10 | SimultaneousFeasibilityOfPrices 3.11 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.11 (open head) | stamps, ports, W, wallets, Has, moves, mints |
| 4.11 | ActivationOfProjectedProducts 5.12 | board design only | yes, in that design | permutations of roots, codes, seats, batches |
| 4.11 | SimultaneousFeasibilityOfPrices 2.9 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.9 (open head) | reindexings, Same |
| 4.11 | SimultaneousFeasibilityOfPrices 3.11 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.11 (open head) | stamps, ports, W, wallets, Has, moves, mints |
| 4.12 | PressureLawsAndTaggedPackets §1.6 | open head | yes | reads, tests, ≤, pull-backs |
| 4.12 | ActivationOfProjectedProducts 3.7 | board design only | yes, in that design | test values, valid tests, feet, (b)–(d) |
| 4.12 | ActivationOfProjectedProducts 3.8 | board design only | yes, in that design | bids, discounts, appending, knowledge, liveness |
| 4.12 | ActivationOfProjectedProducts 4.9 | board design only | yes, in that design | ρ(s, d), based tests known, independent parts |
| 4.12 | ActivationOfProjectedProducts 4.11 | board design only | yes, in that design | H at a foot, (a)–(d) |
| 4.12 | ActivationOfProjectedProducts 5.12 | board design only | yes, in that design | permutations of roots, codes, seats, batches |
| 4.12 | SimultaneousFeasibilityOfPrices 1.1 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.1 (open head) | grids, shapes, contexts, clocks, tables, catalogs |
| 4.12 | SimultaneousFeasibilityOfPrices 1.3 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.3 (open head) | Invariant, LocalCore |
| 4.12 | SimultaneousFeasibilityOfPrices 1.4 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.4 (open head) | blocks, bundles |
| 4.12 | SimultaneousFeasibilityOfPrices 3.11 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.11 (open head) | stamps, ports, W, wallets, Has, moves, mints |
| 4.13 | PressureLawsAndTaggedPackets §1.6 | open head | yes | reads, tests, ≤, pull-backs |
| 4.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes, clause (o) | order calculus on tests |
| 4.13 | ActivationOfProjectedProducts 2.3 | board design only | yes, in that design | stitched tests, clause (d) |
| 4.13 | ActivationOfProjectedProducts 3.8 | board design only | yes, in that design | bids, discounts, appending, knowledge, liveness |
| 4.13 | ActivationOfProjectedProducts 4.11 | board design only | yes, in that design | H at a foot, (a)–(d) |
| 4.13 | ActivationOfProjectedProducts 5.13 | board design only | yes, in that design | fresh seat at depth t, clause (c) |
| 5.14 | PressureLawsAndTaggedPacketsPartIV §1.1 | open head | yes, clause (o) | order calculus on tests |
| 5.14 | ActivationOfProjectedProducts 3.7 | board design only | yes, in that design | test values, valid tests, feet, (b)–(d) |
| 5.14 | ActivationOfProjectedProducts 3.8 | board design only | yes, in that design | bids, discounts, appending, knowledge, liveness |
| 5.14 | ActivationOfProjectedProducts 4.9 | board design only | yes, in that design | ρ(s, d), based tests known, independent parts |
| 5.14 | ActivationOfProjectedProducts 4.10 | board design only | yes, in that design | savings, ready pairs, steps, secant bound |
| 5.14 | ActivationOfProjectedProducts 4.11 | board design only | yes, in that design | H at a foot, (a)–(d) |
| 5.14 | ActivationOfProjectedProducts 5.12 | board design only | yes, in that design | permutations of roots, codes, seats, batches |
| 5.14 | SimultaneousFeasibilityOfPrices 3.11 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.11 (open head) | stamps, ports, W, wallets, Has, moves, mints |
| 5.15 | ActivationOfProjectedProducts 2.3 | board design only | yes, in that design | stitched tests, clause (d) |
| 5.15 | ActivationOfProjectedProducts 3.7 | board design only | yes, in that design | test values, valid tests, feet, (b)–(d) |
| 5.15 | ActivationOfProjectedProducts 3.8 | board design only | yes, in that design | bids, discounts, appending, knowledge, liveness |
| 5.15 | ActivationOfProjectedProducts 4.9 | board design only | yes, in that design | ρ(s, d), based tests known, independent parts |
| 5.15 | ActivationOfProjectedProducts 4.11 | board design only | yes, in that design | H at a foot, (a)–(d) |
| 5.15 | SimultaneousFeasibilityOfPrices 1.21 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.21 (open head) | stitching of tests |
| 5.15 | SimultaneousFeasibilityOfPrices 1.3 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.3 (open head) | Invariant, LocalCore |
| 5.15 | SimultaneousFeasibilityOfPrices 1.4 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.4 (open head) | blocks, bundles |
| 5.15 | SimultaneousFeasibilityOfPrices 1.5 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.5 (open head) | the scale, dust, fee |
| 5.15 | SimultaneousFeasibilityOfPrices 1.6 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.6 (open head) | rolls, coupons, palettes |
| 5.15 | SimultaneousFeasibilityOfPrices 2.9 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.9 (open head) | reindexings, Same |
| 5.15 | SimultaneousFeasibilityOfPrices 3.11 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.11 (open head) | stamps, ports, W, wallets, Has, moves, mints |
| 5.15 | SimultaneousFeasibilityOfPrices 3.12 | base text not readable | read only as SimultaneousFeasibilityOfPricesPartII §0.12 (open head) | the twelve laws, wallet bank |

PressureLawsAndTaggedPackets §1.6 and PressureLawsAndTaggedPacketsPartIV §1.1 were opened at their open heads: §1.6 has reads, tests, "determines", Can, ≤, T ≤ T, S ≤ S + T, pull-backs and the lower-depth rule; §1.1(o) has transitivity, 0 ≤ T, T ≤ S + T, the sum rule, shifts, exact(d, f) ≤ T ⇔ T determines f at depth d, and constants. For ActivationOfProjectedProducts I read sections 1.1, 1.2, 2.3, 2.5, 3.6–3.8, 4.9–4.11, 5.12 and 5.13 of its design on the board and found every clause letter the README cites (2.3(d), 3.6(b), 3.7(b)–(d), 3.8(a), (c)–(e), 4.9(b)–(d), 4.10(b), (d), 4.11(a)–(d), 5.12(a)–(d), 5.13(c)) stating what is used. The text of the SimultaneousFeasibilityOfPrices design was not available to me; the statements used were read where an open pull request states them, SimultaneousFeasibilityOfPricesPartII Layer 0 (§§0.1–0.12 and 0.21), under other ids.

## Verified sound

- Read: every line of `README.md` (686 lines) and of `Suggested.lean` (48 lines); 0 declarations, 15 targets, 33 Checks and convention witnesses recomputed (table above); the filed text whole.
- `Suggested.lean`: no declaration, no `sorry`, no `set_option`, no padding. The four headlines (5.15(a)–(c), 3.10, 4.13(f)(ii) with 4.13(b), 4.13(c)) are named in the module docstring with the carriers each lacks; neither pinned library has a trace, a palette or an expedition (searched `structure Expedition`, `Trampoline`, `structure Palette` in the pinned Mathlib and Tau Ceti: no hit), so none is statable and nothing stands in for one.
- Pins: `Equiv.Perm.exists_extending_pair` (Mathlib/Logic/Equiv/Fintype.lean) and `Finset.expect` (Mathlib/Algebra/BigOperators/Expect.lean) exist with the statements the contract gives.
- Locators verified, 22: OAI26TSF Theorem 9.9 (p. 238, line 11824), Q7 (p. 239, line 11889), "Realizing expressions on the chosen inputs" (p. 240, line 11939), Definition 9.16 and the capacity requirement (p. 240, lines 11953–11959), "Linearity and repeated translation" items (1)–(3) (pp. 240–241, lines 11960–11983), the score bound (p. 241, lines 11984–12001), the paragraph on Q7 (p. 242, lines 12017–12030), Definition 9.21 (p. 246, line 12263), Definition 9.23 and the triangle inequality (p. 248, lines 12333–12342), Definition 9.24 and interchangeable copies (p. 249, lines 12381–12397); printed page numbers read in the running heads of pp. 238, 240, 241, 242, 247, 248, 249. Tao10 Theorem 1.10, (16) (p. 5, lines 218–221) and its proof (pp. 8–9, lines 374–382). OAI26lib: IPC/Expedition.lean whole (lines 22–142), and, opened at the same commit, IPC/Machine.lean, IPC/Stage.lean, IPC/Value.lean, IPC/Cut.lean, IPC/Deal.lean (mint, receipt), IPC/Triangle.lean, IPC/Reverse.lean, IPC/Stationary.lean, Inv/Wallet.lean, LEX/Seat.lean (ht) and RankCircuits/DeskTheory/API.lean (wt): every declaration name the README gives for these files is there, and the definitions of 2.4–2.7, 3.8, 4.11(b), 5.14 and the statements 4.13(b), (c), 5.15 agree with them, except R01.
- Sibling citations checked: 118 Needs items (table), the comparison with EntropyAndSourceCoding §1.1 (on main, "Joint labels and submodularity") and with the section *Entropy of products of independent labels in groups* that PressureLawsAndTaggedPacketsPartV adds to EntropyAndSourceCoding Layer 1 (its first statement and its particular case H(Y) + H(X·Z⁻¹) ≤ H(X·Y⁻¹) + H(Y·Z⁻¹) are there, as the README says), and the homonyms of the Conventions in PressureLawsAndTaggedPacketsPartIV §2.2, PartV, PartXI and PartXII.
- Ownership: expeditions, stages, tickets, trampolines and the relabelling of traces are stated in no roadmap on main and in no open pull request; SimultaneousFeasibilityOfPricesPartII leaves "the expeditions, their stages and laws, and readiness of an expedition" to this roadmap in its Scope. Ownership against the open pull requests was checked through the roadmaps' search and the five closest roadmaps.
- Policy: no pull-request number, process word, `lemma`, machine path or source line number in the README or the Lean file; the pull request changes only the package folder; `additions.json` is empty and the README has no gap.
- Settled earlier: the place of the two base roadmaps in the merge order was answered "not actionable in this package" in the last repair of the design, and the reason given (neither base is in the merge order or in the roadmap repository) is still true; it is not raised again as a finding.
- The dependency check: `depcheck: 122 roadmaps, 553 edges, 0 problem(s)` (no UPWARD, CYCLE or moved line). The section check: `sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (#8422 at 80c867c)` and `sections: 0 finding(s) against df5fb9848654 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`.
- `#check` comparison of elaborated signatures: nothing to compare, the file declares nothing; no Lean was run.

Filed text: 15 sections compared (and the scope and conventions paragraphs); departures: R01.

Source independence: 19 passages compared with 3 sources (eight of OAI26TSF at the lines above beside the comparison lines of 2.6, 2.7, 3.8 and 4.13; two of Tao10 beside the Classification of 4.13; the docstrings and field lists of nine files of OAI26lib beside 2.4–2.7, 3.8, 4.11, 5.14 and 5.15), none shared beyond five consecutive words ("at two strictly increasing tiers", OAI26TSF line 11979); largest share OAI26lib, 15 of 27 locators in the layers (11 of OAI26TSF, 1 of Tao10); contents compared with OAI26lib (a folder of modules, no table of contents): independent, the order of the layers being forced by the needs 2.5 → 2.4, 2.6 → 2.5, 3.8 → 2.6, 4.12 → 4.11 → 3.10, 5.15 → 5.14.

Research link: the README and OAI26TSF: readiness and the twelve laws are the hypotheses and the wallet laws behind Theorem 9.9 ("Simultaneous feasibility") of the OpenAI manuscript (2026), used by that collection's formal proofs on Ш and on ranks; 4.13(c) is a price analogue of Ruzsa's triangle inequality in entropy form (Tao, 2010, Theorem 1.10), which the manuscript itself adapts (p. 248).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of importance for openai/math, whose files carry 3.10, 4.13(b), (c) and 5.15 (opened at commit 25d68c0); 4.13(f) restates the library's ready form with two parameters. Field: mathematics. No source author matches the pull request's. Tao10 (Combin. Probab. Comput. 19, 2010, venue from the manifest) is compared only.

## Not verifiable

- The design of SimultaneousFeasibilityOfPrices: its text was not available to me, so the ids §§1.1–1.7, 1.21, 2.9, 3.11, 3.12 and their clause letters were not resolved in it; the statements were read in SimultaneousFeasibilityOfPricesPartII Layer 0 and in Inv/Wallet.lean instead.
- The design of ActivationOfProjectedProducts is not an accepted text; its ids can still move.
- The other 29 library files named on the Locators lines (LX/Relabel, Thaw, Trampoline, Bounce; IPC/TestCast, Box, Draw, Stock, Opens, Spectate, Cargo, Symmetry, Orbit, Observe, Beam, Wire, Entropy, Core, Fresh, Play, Redeem, Split, Mist, Diagonal, Through, Reflect, Sides, Draft, Receipt, Honor, Mask) were not opened; the library was read as text, not built.
- The sentence of the Downstream list that SimultaneousFeasibilityOfPrices names readiness and the triangle in its comparisons (line 617): that text was not available.
- The venue of Tao10 was not read on the publisher's page.

## Source issues

- none

## For the human reviewers

- Order: ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, cited by 106 of the 118 Needs items, are not on main, in no open pull request and not in the merge order; the port cannot resolve them until both exist.
- Ownership: SimultaneousFeasibilityOfPricesPartII (open, later in the merge order) states the base's wallets and twelve laws as its own §§0.11–0.12, saying their home is the base; this README cites the same statements as SimultaneousFeasibilityOfPrices §§3.11–3.12.
- Licence: openai/math is Apache-2.0 with the copyright placeholder unfilled (filed text); the README restates its definitions in prose and cites its file and declaration names; `Suggested.lean` declares nothing.

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3dedf3ccce7fd19e56a2e559587a819733a47991", "job": "RT-SimultaneousFeasibilityOfPricesPartIII~1b", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x29"} -->
