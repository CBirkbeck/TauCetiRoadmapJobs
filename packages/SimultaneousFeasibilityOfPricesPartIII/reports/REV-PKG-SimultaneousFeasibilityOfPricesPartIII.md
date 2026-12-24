<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/44916#issuecomment-8047066354 -->
Review (claude) of 3dedf3c

Verdict: accepted

**Source independence:** 16 passages compared with 3 sources, none shared beyond five consecutive words; largest share OAI26lib, 15 of 29 locators (13 of OAI26TSF, 1 of Tao10); contents compared with OAI26lib (two folders of modules, no table of contents): independent.

**Research link:** by the README and OAI26TSF: the roadmap states readiness and the wallet laws that stand behind Theorem 9.9, "Simultaneous feasibility", of OpenAI (2026), used by that collection's formal proofs on Tate–Shafarevich groups and ranks of elliptic curves; 4.13(c) is a price analogue of Ruzsa's triangle inequality in entropy form (Tao, 2010, Theorem 1.10).

**Scope:** in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of importance for openai/math, which carries the notions and the headlines (4.13(f) generalises its Ready.reverse by the README's route). Field: mathematics. No cited author matches the pull request's. Tao10: Combin. Probab. Comput. 19 (2010), read on arXiv, compared only.

**For the human reviewers:** this review raises 4 questions that a human decides (the scope of the roadmap, or a licence). They are in the section of that name at the end and do not change the verdict.

**Summary.** The package is accepted: no statement, Check or route was found false, every one of the 405 library declarations named in its Locators lines exists in the file named, the manuscript and Tao locators hold at the printed pages, the fifteen filed sections are carried without departure, and `Suggested.lean` elaborates with no message (it states nothing, since no headline is statable at the pins). There are two small corrections and two format notes, none blocking. One matter is for the humans who approve: the two base roadmaps cited in every section exist only as board designs whose reviews ask for changes, so the port has to wait for them.

## C01 — The Check of 3.10 is titled "Fresh tickets are linear only for |t| ≤ 1", but what it computes is that the route's bound stops implying linearity beyond |t| = 1

A reader takes from the title that a fresh ticket fails the linear bound at t = 2. The Check (line 377) computes the upper bound of the route, t·r + |t|·dust, and compares it with t·wrate + werr = t·r + dust: equal at t = ±1, smaller by dust/2 at t = 1/2, larger by dust at t = 2. An upper bound that exceeds the target does not show that the price itself exceeds it, so the title says more than the computation. Reword the title to what is shown, for instance "The bound of the route gives linearity only for |t| ≤ 1"; the three computed values stand.

## C02 — The route of 4.13(c) uses that being good depends only on the depth-0 reads, a fact of ActivationOfProjectedProducts §3.7(c) that the needs line of 4.13 does not list

In the route of (c) (line 490), "A + z@(−1) has the depth-0 reads of G, so τ is good for it" is the retiming clause of ActivationOfProjectedProducts §3.7(c) (feet survive every retiming of depths); the route of 3.9(e) cites that clause for the same step, and 4.13(f)(ii) uses it again for G@0 + x. The needs line of 4.13 (line 497) lists ActivationOfProjectedProducts 2.3, 3.8, 4.11 and 5.13 and not 3.7, so an implementer scheduling 4.13 from its needs line reaches 3.7 only through 3.9. Add ActivationOfProjectedProducts 3.7 to the needs line and to the Dependencies sentence of Layer 4, and cite §3.7(c) at that step.

## N01 — The citations of the two base roadmaps on the needs lines and in the Dependencies paragraphs carry no section sign

They read "ActivationOfProjectedProducts 3.8", not "ActivationOfProjectedProducts §3.8" (20 lines: the fifteen needs lines and the five Dependencies paragraphs). I rewrote them with the sign on a copy and ran the section check on both: as written it reports no line and does not list either base among the roadmaps it read; with the sign it reports one unresolved citation for each of them ("no roadmap has that name"). So in the present form the check does not read these citations at all. The sign goes back when the two bases have a text in the roadmap repository; the port cannot pass before then in either form (see the last section).

## N02 — The manifest's locator for the formal library names only the folder EllipticRank, while 2.6 cites a file outside it

The Locators line of 2.6 cites lean/OAI/NumberTheory/RankCircuits/DeskTheory/API.lean for the weight (the declaration wt is there: the inverse of the degree of K over ℚ; OAI26lib, that file, line 44 of its text). The `locator` of the entry OAI26lib in `sources.toml` lists files under EllipticRank/LEX and EllipticRank/IPC only. Add that file to the locator.

## Verified sound

**Principles.** No route-specific shortcut (4.13(f) and 5.15(c) are the general forms; the ready forms follow), no re-planned roadmap, no computational algorithm, no copied passage, no `set_option`, no sorried data, no machine path, no pull-request number or date in the README, the Lean file or the manifest. The package commit changes only files of `packages/SimultaneousFeasibilityOfPricesPartIII/`; `additions.json` is empty and the plan declares no supplier statement.

**Sources (all fifteen sampled sections).**
- OAI26lib, read as text at commit 25d68c0. Definitions compared field by field with the README: Trampoline and Bounce (LX/Trampoline.lean, 7 clauses; 1.3); Machine, Works (11 clauses), Forward, Active (IPC/Machine.lean; 2.4); Expedition, mode, spent, Fresh, label, Pay, Ready (16 clauses), Reads, type, Quote, extra (IPC/Expedition.lean; 2.5–2.7); Tag, Ticket, tray, sites, owned, typed, buy, Supply, Stage, base, foot, plus, Opens, shelf, Safe, Symmetric, slide, Linear, Absorbs, Sound, State (IPC/Stage.lean; 3.8); value, Coherent (IPC/Value.lean; 4.11); Cut, keep, hold, foyer, tape, charge, rebate, post, Feasible, Sound (IPC/Cut.lean), Draft, Deal, blanks, Receipt (5.14). Statements compared: Good.thaw, Good.H_start, Good.H_origin (1.2); rootsTest_pull, perm (1.1, direction of the action); Ready.trampoline, Ready.reverse, Ready.reverse_diff with the constant 7·fee (4.13(b)); triangle, which takes no hypothesis on D (4.13(c)); Stage.State.sound with its twelve fields, empty_state without readiness, Ready.start (5.15). All agree with the README.
- Every declaration name in the fifteen Locators lines was matched against the text of its file: 405 names in 40 files, all present (three of them, in IPC/Reverse.lean, under the namespace Ready).
- Clause (7) of 2.6: the library writes E.ht (raw s) ≤ cost(s); E.ht of a station is the height of a seat's root (LX/Seat.lean, the lemma ht), which is ht(station)/Z by ActivationOfProjectedProducts §1.2(a), so the README's "ht(raw s)/Z ≤ cost(s)" is the same statement.
- OAI26TSF: Theorem 9.9 on p. 238 (line 11824); Q7 on p. 239 (line 11889); "Realizing expressions on the chosen inputs", Definition 9.16 and the capacity requirement after it on p. 240 (lines 11939–11959); "Linearity and repeated translation" with items (1)–(3) on pp. 240–241 (lines 11960–11983), the reverse estimate a hypothesis of item (2), as 2.6 says; the score bound on p. 241 (line 11984); the paragraph on Q7 on p. 242 with its two restrictions (lines 12017–12030); Definition 9.21 on p. 246 (line 12263); Definition 9.23 and the triangle inequality after it on p. 248 (line 12333); Definition 9.24 on p. 249 (line 12391). Printed page numbers equal the page positions on these pages.
- Tao10: Theorem 1.10 with inequality (16) on the page printed 5 (line 218), proof in Section 2, pp. 8–9 (line 374).

**Library declarations at the pin.** `Equiv.Perm.exists_extending_pair`, Mathlib/Logic/Equiv/Fintype.lean: finite α, injective f, g : α → β, a permutation σ of β with σ(f a) = g a, as the contract says. `Finset.expect`, Mathlib/Algebra/BigOperators/Expect.lean. Neither pinned library has a trace, a palette, an expedition or a trampoline (searched by object), so none of the four headlines is statable and nothing of this roadmap is already in Tau Ceti.

**Elaboration.** `lake env lean` on `Suggested.lean`: no output, no warning (the file declares nothing, so there is no `sorry`). The one-tactic probe and the `#check` comparison have no declaration to run on.

**Headline theorems.** Four, from the Summary: the twelve laws at a state with the empty state (5.15(a)–(c)); soundness under every supply (3.10); the reverse estimate for every working machine (4.13(f)(ii)); the triangle (4.13(c)). Each is named in the module docstring as not statable, with the missing carriers; the reasons hold (traces, prices, palettes and wallets are in no pinned library and in no roadmap on main). No stand-in is stated. No backticked name of the README is presented as this roadmap's own: the only two are the Mathlib names above.

**Adversarial pass.**

| statement | instance | values computed | result | change |
| --- | --- | --- | --- | --- |
| 1.1(b), direction of the action | 3-cycle r ↦ r′ ↦ r″, rate log 2 | sym_r∘act_π = sym_(πr) (base §5.12(a), library rootsTest_pull), so foot r@0 ↦ r′@0 and H = log 2 ≈ 0.693147 on both sides; with π⁻¹ on tests the signal is r″, not based on {r′} | Check true, tells the two conventions apart | none |
| 1.1(d) | τ = start(s), π a transposition inside s | π·τ = start(πs) = start(s) | true | none |
| 1.2(b) | τ = step of start{r} at (r@1, 0), X = 0, f = r | left: r@1 ≤ s∗(r@1) for s ≥ 1, appended to 0 at fee 0, so H_τ(0; r) = 0; right: e(r) = log 2 | 0 ≤ 0.693147, strict; reverse false | none |
| 1.3(b) bounce | u = 2, c = 1, ε = 0.1, e′ = 0.5, m = 3, e = 0.2 | (2 + 1 + 0.1 + 0.5 + 0.1) + (−0.6 − 0.5 + 0.1) = 3.7 − 1.0 = 2.7 = u + c + 3ε − m·e; with H ≥ c − ℓ: err = ℓ + 3ε | true | none |
| 1.3, second stitch | all m, b | 1 ≤ 1 + 0; 0 ≤ 1 − 1; 0 ≤ m − m; 1 ≤ (2 + b) − (1 + b) | equalities | none |
| 2.4, zero translator | T ≡ 0 | Active: vol α ≤ 0 + c, fails for c < vol α; Forward(α, 0) holds (a constant is below every test) | excluded by Active | none |
| 2.4, identity translator | T = x, t = 0, b = 1, x = z on start{z, f} | Active(α, 0): H(z + f; z) = rate(dummy α) = vol α; Forward would bid z@0 + f@delay + z@1 at delay·rate(fuel) + c against the value vol α + delay·rate(fuel) | fails for c < vol α; excluded by Forward | none |
| 2.5, Pay at the empty list | d = product of no coupon, c = 0, x constant | L·0 − 2L·0 − 0 − 0 ≤ spent(τ) | Pay ⟺ spent(τ) ≥ 0 | none |
| 2.5, spent | τ = start{y} | Σ ht = ht(y), earnings 0 | spent = ht(y) | none |
| 2.6, scale | err = 0.1, fee = 0.01; G ≥ (10^6)^1024 | 3·0.1 + 7·0.01 = 0.37 ≤ 7·0.11 = 0.77 ≤ G·0.11; fee(u) − dust = u/G^64 ≥ 0 | true | none |
| 2.6 (13) at t = 0 | t = 0 | fee |0|·dust = 0, already given by (12) | Check true | none |
| 2.7, cold bound | τ = start{y}, G = 0 | p(y@(−1)) = −e(y) ≤ −e(y) + H·leak ⟺ leak ≥ 0 | true | none |
| 3.8, empty stage | (start{y}, ∅, 0) | foot y@0 good; stress price −e(y) ≤ −e(y) + 0·leak; ticket clauses vacuous | a state for every D | none |
| 3.9(a), availability | one ticket at non-native t, lot of two copies of key t | needs 2 > stock 1; a supply adds tickets at supplier (native) slots only | no draw in any opening; iff holds | none |
| 3.9(c), spectator | S = (start{y}, ∅, 0), one fresh ticket | p(y + issue(x)) = p_start{y}(y@0) = 0 | true | none |
| 3.10, leak clause | S.ink, #c | −e(y) + S.ink·leak + #c·leak = −e(y) + (S.ink + #c)·leak = −e(y) + T.ink·leak | true | none |
| 3.10, fresh linearity | t = ±1, 1/2, 2 | route bound t·r + |t|·dust against t·r + dust: equal; slack dust/2; excess dust | values true; title overstates | C01 |
| 4.11, coherence | w(T, x) = #T.box, empty lot | openings S.plus(∅) and S.plus({x}) give n and n + 1 | value depends on the choice; (c) fails without coherence | none |
| 4.11, junk value | context the wallet lacks | core, noop, rate, cap, diag, cash, honors ask availability (base §3.12(d)); invariant compares one context, or two with one bag (base §§1.3(b), 2.9(a)) | 0 ≤ 0 and 0 = 0 | none |
| 4.12, wire into the empty shape | I empty | labels(I) one point, H of a constant = 0 | wire = 0 | none |
| 4.13(c), triangle, both directions | A = 0, z = w (ℤ/2, rate log 2), x = 0; x′ = w, then x′ = 0 | x′ = w (live at G, not at A): left log 2, right log 2 + 0 − log 2 = 0, fails; x′ = 0: 0 ≤ log 2 + log 2 − log 2 | the hypothesis "live at A" is needed and is stated | none |
| 4.13(f)(i), trampoline | b with |b| ≤ 1, φ ≥ 0 | copy (1 − 0)·vol α; forward (1 + |b|)φ ≤ 2φ; up φ ≤ 2φ; down at (−1, −b): depth −1 − b, fuel at −delay·b = −m, fee (1 + |b|)φ ≤ 2φ; activation c = vol α, ℓ = ψ | a trampoline with ε = 2φ | none |
| 4.13(f)(ii), (b) | φ = dust, ψ = fee(vol α); vol α = 0 | ψ + 3·2φ = ψ + 6φ; fee + 6·dust ≤ 7·fee; at vol 0: 7·dust = 7·dust | (b) is the case of (f); constant 7 as in the library | none |
| 4.13(e) | empty index set | left 0 (wire into the empty shape), right empty sum 0 | true | none |
| 5.14, idle cut | (∅, ∅, ∅, 0) at a safe T | hold = foot, charge = p_τ(foot) = 0, gap(s∗foot) = gap(foot) = 0 so rebate 0, spent(post) = spent(τ) | true | none |
| 5.14(f), ink | port t without source | not native (base §3.11(d)), owned, blanks(t) = 0: v.ink ≤ w.ink + blanks(l) + blanks(m) | true | none |
| 5.15, diag | rate 1, err 0.1, fee 0.01 | 2(1.1) + (−1 + 0.1) + 0.07 = 1.37 ≤ 1 + 7·0.11 = 1.77 ≤ 1 + G·0.11; needs vol ≤ M ≤ H for 4.13(d), A = base({x₂}), A@0 = A, x₀, x₁ live at A | true; matches the law diag of base §3.12(d) | none |
| 5.15(a), the twelve laws | count | spent, ink, invariant, core, noop, rate, cap, diag, wire_nil, wire_pi, cash, honors: 12 in base §3.12(d), 12 in the route, 12 fields in the library's theorem | complete | none |
| 5.15(b), (c) | ht(y) = 0 and ht(y) ≠ 0 | spent = ht(y); 0 exactly under (5) of 2.6 | (c) needs no readiness, (b) does | none |

**Duplication audit.** By object, over main, the open roadmap heads and the pinned libraries: trampolines and relabelled traces occur nowhere else; expeditions occur only in SimultaneousFeasibilityOfPricesPartII, whose scope leaves "the expeditions, their stages and laws, and readiness of an expedition" to this roadmap; the twelve laws are defined by the base (its §3.12(d)) and by Layer 0 of Part II, and are cited here, not restated; "reverse estimate" elsewhere names unrelated objects. Mathlib's permutation extension and finite mean are cited. No id this roadmap cites is dropped by an open pull request, no other open pull request changes this roadmap, and it is not a second copy of a roadmap on main.

Overlap check: read SimultaneousFeasibilityOfPricesPartII, ActivationOfProjectedProductsPartV, PressureLawsAndTaggedPacketsPartIV, PressureLawsAndTaggedPacketsPartII and PressureLawsAndTaggedPacketsPartV; nothing shared (expeditions, stages and readiness of an expedition: this roadmap, by the scope of Part II; the wallet laws: SimultaneousFeasibilityOfPrices; tests and their order: PressureLawsAndTaggedPackets and its Part IV).

**Supplier order.** The dependency check prints:

    depcheck: 122 roadmaps, 553 edges, 0 problem(s)

The section check prints (pull-request numbers written out):

    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: PressureLawsAndTaggedPackets (pull request 7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIV (pull request 8422 at 80c867c)
    sections: 0 finding(s) against 8edf5ddce8e4 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

No upward citation and no cycle among sections: every own need points to a smaller minor id (checked on the fifteen needs lines). PressureLawsAndTaggedPackets and its Part IV are earlier in the merge order; PressureLawsAndTaggedPacketsPartV, later in the order, and EntropyAndSourceCoding are compared only, on no needs line. The two bases are in no merge order; the earlier round settled that point as not actionable in this package and it is passed on below.

Supplier citations, each opened: ActivationOfProjectedProducts at its board design (commit 6339092), SimultaneousFeasibilityOfPrices at its board design (commit f0f96a5), the two PressureLaws roadmaps at their open heads.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 1.1 | PressureLawsAndTaggedPackets §1.6 | yes | yes | reads, tests, pull-backs, ≤ |
| 1.1 | ActivationOfProjectedProducts §2.5 | yes | yes | leads, taxes, extended increment |
| 1.1 | ActivationOfProjectedProducts §3.6 | yes | yes | (b): rows, traces, start(s), τ + s, bills |
| 1.1 | ActivationOfProjectedProducts §3.7 | yes | yes | limits, test values, valid tests, feet; (b) convergence, (c) retiming, (d) homogeneity |
| 1.1 | ActivationOfProjectedProducts §3.8 | yes | yes | bids with the stitch rule (a), discounts, appending (c), knowledge and liveness (d), validity (e) |
| 1.1 | ActivationOfProjectedProducts §4.9 | yes | yes | (b) values of ρ(s, d); (c) knowledge of based tests; (d) independent parts, spectators |
| 1.1 | ActivationOfProjectedProducts §4.10 | yes | yes | ready pairs, steps, charge, gain; (d) secant bound, publication |
| 1.1 | ActivationOfProjectedProducts §4.11 | yes | yes | H at a foot; (a) bids, (b) furnishing, (c) comparison and subadditivity, (d) independent parts |
| 1.1 | ActivationOfProjectedProducts §5.12 | yes | yes | (a) action on Ω, sym_r∘act_π = sym_(πr); (b) charts; (c) seats, e(root) = rate, ht(root) = ht/Z; (d) extension of injections |
| 1.2 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | (o): the order calculus on tests |
| 1.2 | ActivationOfProjectedProducts §3.6 | yes | yes | as above |
| 1.2 | ActivationOfProjectedProducts §3.7 | yes | yes | as above |
| 1.2 | ActivationOfProjectedProducts §3.8 | yes | yes | as above |
| 1.2 | ActivationOfProjectedProducts §4.9 | yes | yes | as above |
| 1.2 | ActivationOfProjectedProducts §4.10 | yes | yes | as above |
| 1.2 | ActivationOfProjectedProducts §4.11 | yes | yes | as above |
| 1.3 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | as above |
| 1.3 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as above |
| 1.3 | ActivationOfProjectedProducts §2.3 | yes | yes | (d): the stitched class and the stitch inequality |
| 1.3 | ActivationOfProjectedProducts §3.7 | yes | yes | as above |
| 1.3 | ActivationOfProjectedProducts §3.8 | yes | yes | as above |
| 1.3 | ActivationOfProjectedProducts §4.9 | yes | yes | as above |
| 1.3 | ActivationOfProjectedProducts §4.11 | yes | yes | as above |
| 1.3 | ActivationOfProjectedProducts §5.12 | yes | yes | as above |
| 1.3 | ActivationOfProjectedProducts §5.13 | yes | yes | (c): a fresh seat at depth t adds t·rate |
| 2.4 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as above |
| 2.4 | ActivationOfProjectedProducts §1.2 | yes | yes | charts; rate(d) = e(d)·D/Z; ht(root) = ht(station)/Z |
| 2.4 | ActivationOfProjectedProducts §3.6 | yes | yes | as above |
| 2.4 | ActivationOfProjectedProducts §3.7 | yes | yes | as above |
| 2.4 | ActivationOfProjectedProducts §3.8 | yes | yes | as above |
| 2.4 | ActivationOfProjectedProducts §4.9 | yes | yes | as above |
| 2.4 | ActivationOfProjectedProducts §4.11 | yes | yes | as above |
| 2.4 | ActivationOfProjectedProducts §5.12 | yes | yes | as above |
| 2.4 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | grids, shapes, labels, volume, contexts, clocks, tables, catalogs |
| 2.5 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as above |
| 2.5 | ActivationOfProjectedProducts §1.1 | yes | yes | environments with a number field, D, Z > 0, roots, Ω |
| 2.5 | ActivationOfProjectedProducts §2.3 | yes | yes | as above |
| 2.5 | ActivationOfProjectedProducts §3.6 | yes | yes | as above |
| 2.5 | ActivationOfProjectedProducts §3.8 | yes | yes | as above |
| 2.5 | ActivationOfProjectedProducts §4.11 | yes | yes | as above |
| 2.5 | ActivationOfProjectedProducts §5.12 | yes | yes | as above |
| 2.5 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | as above |
| 2.5 | SimultaneousFeasibilityOfPrices §1.4 | yes | yes | blocks, noop, bundles, full, diff, proj, minusK, minusI |
| 2.5 | SimultaneousFeasibilityOfPrices §1.5 | yes | yes | scale: dust = 1/H, fee(v) = dust + v/G^64, l^32 ≤ L, L^32 ≤ G |
| 2.5 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | rolls, coupons with S, product coupons (S summed), palettes |
| 2.6 | ActivationOfProjectedProducts §3.8 | yes | yes | as above |
| 2.6 | ActivationOfProjectedProducts §4.11 | yes | yes | as above |
| 2.6 | ActivationOfProjectedProducts §5.12 | yes | yes | as above |
| 2.6 | SimultaneousFeasibilityOfPrices §1.5 | yes | yes | as above |
| 2.6 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | as above |
| 2.7 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as above |
| 2.7 | ActivationOfProjectedProducts §3.7 | yes | yes | as above |
| 2.7 | ActivationOfProjectedProducts §4.9 | yes | yes | as above |
| 2.7 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | as above |
| 2.7 | SimultaneousFeasibilityOfPrices §1.2 | yes | yes | tokens; (c) offer |
| 2.7 | SimultaneousFeasibilityOfPrices §1.4 | yes | yes | as above |
| 2.7 | SimultaneousFeasibilityOfPrices §1.5 | yes | yes | as above |
| 2.7 | SimultaneousFeasibilityOfPrices §1.7 | yes | yes | menus, fitting lists, extras; (c) Prices, (d) Cut, (h) the contract |
| 3.8 | ActivationOfProjectedProducts §3.7 | yes | yes | as above |
| 3.8 | ActivationOfProjectedProducts §3.8 | yes | yes | as above |
| 3.8 | ActivationOfProjectedProducts §4.9 | yes | yes | as above |
| 3.8 | ActivationOfProjectedProducts §4.11 | yes | yes | as above |
| 3.8 | ActivationOfProjectedProducts §5.12 | yes | yes | as above |
| 3.8 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | as above |
| 3.8 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | as above |
| 3.8 | SimultaneousFeasibilityOfPrices §3.11 | yes | yes | stamps, ports, W, native = supplier, wrate, werr, toll, needs, Has, Move, Mint |
| 3.9 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | as above |
| 3.9 | ActivationOfProjectedProducts §3.7 | yes | yes | as above |
| 3.9 | ActivationOfProjectedProducts §3.8 | yes | yes | as above |
| 3.9 | ActivationOfProjectedProducts §4.9 | yes | yes | as above |
| 3.9 | ActivationOfProjectedProducts §4.10 | yes | yes | as above |
| 3.9 | ActivationOfProjectedProducts §4.11 | yes | yes | as above |
| 3.9 | ActivationOfProjectedProducts §5.12 | yes | yes | as above |
| 3.9 | ActivationOfProjectedProducts §5.13 | yes | yes | as above |
| 3.9 | SimultaneousFeasibilityOfPrices §3.11 | yes | yes | as above |
| 3.10 | ActivationOfProjectedProducts §5.12 | yes | yes | as above |
| 3.10 | ActivationOfProjectedProducts §5.13 | yes | yes | as above |
| 3.10 | SimultaneousFeasibilityOfPrices §3.11 | yes | yes | as above |
| 4.11 | ActivationOfProjectedProducts §5.12 | yes | yes | as above |
| 4.11 | SimultaneousFeasibilityOfPrices §2.9 | yes | yes | reindexings preserve bags; Same |
| 4.11 | SimultaneousFeasibilityOfPrices §3.11 | yes | yes | as above |
| 4.12 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as above |
| 4.12 | ActivationOfProjectedProducts §3.7 | yes | yes | as above |
| 4.12 | ActivationOfProjectedProducts §3.8 | yes | yes | as above |
| 4.12 | ActivationOfProjectedProducts §4.9 | yes | yes | as above |
| 4.12 | ActivationOfProjectedProducts §4.11 | yes | yes | as above |
| 4.12 | ActivationOfProjectedProducts §5.12 | yes | yes | as above |
| 4.12 | SimultaneousFeasibilityOfPrices §1.1 | yes | yes | as above |
| 4.12 | SimultaneousFeasibilityOfPrices §1.3 | yes | yes | Invariant, LocalCore |
| 4.12 | SimultaneousFeasibilityOfPrices §1.4 | yes | yes | as above |
| 4.12 | SimultaneousFeasibilityOfPrices §3.11 | yes | yes | as above |
| 4.13 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | as above |
| 4.13 | PressureLawsAndTaggedPackets §1.6 | yes | yes | as above |
| 4.13 | ActivationOfProjectedProducts §2.3 | yes | yes | as above |
| 4.13 | ActivationOfProjectedProducts §3.8 | yes | yes | as above |
| 4.13 | ActivationOfProjectedProducts §4.11 | yes | yes | as above |
| 4.13 | ActivationOfProjectedProducts §5.13 | yes | yes | as above |
| 5.14 | PressureLawsAndTaggedPacketsPartIV §1.1 | yes | yes | as above |
| 5.14 | ActivationOfProjectedProducts §3.7 | yes | yes | as above |
| 5.14 | ActivationOfProjectedProducts §3.8 | yes | yes | as above |
| 5.14 | ActivationOfProjectedProducts §4.9 | yes | yes | as above |
| 5.14 | ActivationOfProjectedProducts §4.10 | yes | yes | as above |
| 5.14 | ActivationOfProjectedProducts §4.11 | yes | yes | as above |
| 5.14 | ActivationOfProjectedProducts §5.12 | yes | yes | as above |
| 5.14 | SimultaneousFeasibilityOfPrices §3.11 | yes | yes | as above |
| 5.15 | ActivationOfProjectedProducts §2.3 | yes | yes | as above |
| 5.15 | ActivationOfProjectedProducts §3.7 | yes | yes | as above |
| 5.15 | ActivationOfProjectedProducts §3.8 | yes | yes | as above |
| 5.15 | ActivationOfProjectedProducts §4.9 | yes | yes | as above |
| 5.15 | ActivationOfProjectedProducts §4.11 | yes | yes | as above |
| 5.15 | SimultaneousFeasibilityOfPrices §1.21 | yes | yes | stitching of tests on the symbols of a context |
| 5.15 | SimultaneousFeasibilityOfPrices §1.3 | yes | yes | as above |
| 5.15 | SimultaneousFeasibilityOfPrices §1.4 | yes | yes | as above |
| 5.15 | SimultaneousFeasibilityOfPrices §1.5 | yes | yes | as above |
| 5.15 | SimultaneousFeasibilityOfPrices §1.6 | yes | yes | as above |
| 5.15 | SimultaneousFeasibilityOfPrices §2.9 | yes | yes | as above |
| 5.15 | SimultaneousFeasibilityOfPrices §3.11 | yes | yes | as above |
| 5.15 | SimultaneousFeasibilityOfPrices §3.12 | yes | yes | (d) the twelve laws; (e) the wallet bank |

Each of the 118 citations names a section that exists and states what the citing section uses. The section numbers of the two designs are the ones the README cites, including SimultaneousFeasibilityOfPrices §1.21 between its §1.2 and §1.3.

**Completeness.** Every section has its hypotheses in the statement, a needs line, a Locators line and a status; every layer ends with Examples and Dependencies; the 30 Checks are true and each tests something (a convention, a negative control, a junk value or an arithmetic of constants): 27 were recomputed (table above), and the three others (capacity at equal depths in 2.4, absorption of distinct tickets in 3.8, the noop block in 4.12) were read against the base sections they cite. The organisation is by what the laws of 5.15 need, worked backwards, and the dependency lines force the order of the layers (3.8 needs 2.4–2.6; 4.11 needs 3.10; 5.15 needs 4.13 and 5.14). `metadata.toml` has topic math.NT with `core = true`, as PressureLawsAndTaggedPackets and its Part IV have.

**Downstream use.** Statements taken from the Summary and the Downstream consumers: the three that SimultaneousFeasibilityOfPricesPartIV and SimultaneousArithmeticRealizationPartV are said to use.
- Downstream use: the twelve laws at a state (5.15(a), with the start clause 5.15(b)), 7 clauses: environment E → ActivationOfProjectedProducts §1.1(a); palette P → SimultaneousFeasibilityOfPrices §1.6(c); expedition D → 2.5 on 2.4; D ready → 2.6; S a state → 3.8; the wallet of S, a wallet in the sense of the base (shelf, ink, spent, table on W, wire) → 4.12 on 4.11; Sound(extra) → SimultaneousFeasibilityOfPrices §3.12(d) with extra → 2.7, an extra in the sense of its §1.7(a).
- Downstream use: readiness as the hypothesis of the wallet bank of a ready expedition, 16 clauses: (1) → the weights of the clock, SimultaneousFeasibilityOfPrices §1.1, and the field K of ActivationOfProjectedProducts §1.1(a); (2)–(4) → 2.4 with dust, fee, H → SimultaneousFeasibilityOfPrices §1.5; (5)–(8) → 2.5 with cost and rate of the palette (§1.6(c)) and ht/Z → ActivationOfProjectedProducts §5.12(c); (9)–(14) → 2.5 with typed → 2.4, liveness and appending → ActivationOfProjectedProducts §3.8; (15) → H at a foot, ActivationOfProjectedProducts §4.11, and T → 2.4; (16) → Pay, 2.5, accepted and product coupons → SimultaneousFeasibilityOfPrices §1.6(b), (c).
- Downstream use: a deal gives a state and a receipt (5.14(e)), 6 clauses: cut C → 5.14; S Model T → 4.12; draw x of l → 3.8; C sound at T → 5.14; post a state → 5.14(b) on 3.10; receipt → 5.14 on Move of SimultaneousFeasibilityOfPrices §3.11(c).
In Lean: none of the three can be written at the pins (no carrier for traces, palettes or wallets in Mathlib or Tau Ceti, and no roadmap on main declares one), so no trial statement could be written; the docstring's reasons are right as the suppliers are now.

**Copyright and reuse.** Compared: the comparison lines of 2.6, 2.7, 3.8 and 4.13 with OAI26TSF at lines 11939–11959, 11960–11983, 11984–12000, 12017–12030, 12263–12265, 12333–12342 and 12391–12397; the definitions of 1.3, 2.4, 2.5, 2.6, 3.8 and 5.14 and the docstring of `Suggested.lean` with the docstrings of the library's Trampoline, Machine, Expedition, Stage and Cut files; the Classification of 4.13 with Tao10 at lines 218–221 and 374. The longest shared run is five words ("at two strictly increasing tiers"), in a line that names the manuscript's hypothesis. The library has no table of contents: its 40 modules cited here are regrouped into fifteen sections, and eight modules (Split, Stock, Core, Cargo, Symmetry, Entropy, Diagonal, Redeem) are divided between two or three sections. No table, figure or list is taken over. `Suggested.lean` declares nothing, so there is no declaration to compare with the formalisation.

Source independence: 16 passages compared with 3 sources, none shared beyond five consecutive words; largest share OAI26lib, 15 of 29 locators (13 of OAI26TSF, 1 of Tao10); contents compared with OAI26lib (two folders of modules, no table of contents): independent.

Research link: by the README and OAI26TSF: the roadmap states readiness and the wallet laws that stand behind Theorem 9.9, "Simultaneous feasibility", of OpenAI (2026), used by that collection's formal proofs on Tate–Shafarevich groups and ranks of elliptic curves; 4.13(c) is a price analogue of Ruzsa's triangle inequality in entropy form (Tao, 2010, Theorem 1.10).

Scope: in scope by a maintainers' decision — decision 1 ("Roadmaps whose headline targets and central notions are carried by one of two formal Lean developments"): it meets the tests of published and personal mathematics and of importance for openai/math, which carries the notions and the headlines (4.13(f) generalises its Ready.reverse by the README's route). Field: mathematics. No cited author matches the pull request's. Tao10: Combin. Probab. Comput. 19 (2010), read on arXiv, compared only.

Filed text: 15 sections compared; departures: none. Each of §§1–15 of the filed text (board issue 41542) is carried under the minor id of its number with its clauses, constants and status; §13 keeps "let D be ready" for (a)–(e) and gains (f); §15 gains (c) beside the filed (b); the filed citations of PressureLawsAndTaggedPackets §2(a), of ActivationOfProjectedProducts Part I and of Part I of this family follow those texts to their present ids (§1.6; the ids of the two designs); the Shannon statement of the filed §13 is cited by the title of the section that PressureLawsAndTaggedPacketsPartV adds, where it is the particular case of the first statement. The end goal of the filed "Why it matters" opens the Summary.

## Not verifiable

- Nothing was built from the formal library: "proved in the collection's Lean development" was checked by reading the files (a declaration with a proof term), not by compiling them.
- The two base roadmaps were read at the design commits I could open on the board (6339092 and f0f96a5). Both designs are under repair; a later head of either was not available to me, so whether a repair has moved a cited id since was not checked.
- The sentence of 4.13 and of the Downstream consumers that the triangle of SimultaneousArithmeticRealizationPartIV is the instance τ = start(s ∪ t), A = ρ(t, 0) of 4.13(c): that roadmap has only a filed text; its filed §1(e) has the same three-term shape, but the identification needs its notion of a covering signal, which no roadmap text states yet.
- The venue of Tao10 was taken from the manifest and the arXiv record, not from the publisher's page.

Automatic checks set aside as false positives: the two citations reported as found nowhere (ActivationOfProjectedProducts §§1.1 and SimultaneousFeasibilityOfPrices §1.21) are sections of the two board designs; both exist there.

## Source issues

- none

## For the human reviewers

- **Order.** ActivationOfProjectedProducts and SimultaneousFeasibilityOfPrices, cited on every needs line, are board designs whose latest reviews ask for changes; neither is in the merge order or the roadmap repository. This roadmap stands in the order after PressureLawsAndTaggedPacketsPartIV only.
- **Order.** With the section sign restored on a copy of the README, the section check reports every citation of the two bases as unresolved; a port before both bases have a text there cannot pass that check.
- **Licence.** openai/math is Apache-2.0 with the copyright placeholder unfilled; the manifest records both OpenAI entries as author-page copies; the README restates the library's definitions in prose and names its declarations in the Locators lines.
- **Not carried by the library.** 4.13(f), a headline of the Summary, is proved by the README's route; the library states only the ready forms (IPC/Reverse.lean, Ready.reverse).

<!-- tauceti-roadmap-review {"agent": "claude", "head": "3dedf3ccce7fd19e56a2e559587a819733a47991", "job": "REV-PKG-SimultaneousFeasibilityOfPricesPartIII", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x27"} -->
