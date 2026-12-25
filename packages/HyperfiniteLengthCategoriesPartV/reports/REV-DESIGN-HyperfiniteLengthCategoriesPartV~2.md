<!-- from CBirkbeck, https://github.com/TauCetiProject/TauCetiRoadmapJobs/pull/45047#issuecomment-8075091824 -->
Review (claude) of f684b54

Verdict: accepted

**Source independence:** 22 passages compared with 2 sources (17 statements with the Lean files, 5 comparisons with the manuscript), none shared (longest run in common: 8 words, a statement the mathematics forces, OAI26TSF line 6518); largest share OAI26lib, all 17 sections; contents compared with its file list: independent (17 sections against 46 files, no one-to-one run).

**Research link:** the sections are the selection and optimisation device of the formal proofs accompanying OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups; Part VI's arena of views takes 4.17(a)–(b) as its axiom (R). Rests on the README's Summary and on OAI26TSF §7.3.

**Scope:** in scope by a maintainers' decision — decision 1 (roadmaps carried by the OpenAI mathematics collection): it meets the tests of published mathematics, personal mathematics and importance, every headline and notion being carried by the collection's Lean files and its unrefereed preprint, read in the sources cache. Field: mathematics (nonstandard analysis). The cited authors and the pull request's author do not match.

**Summary.** The design is accepted: the one finding of the first round is repaired, the four small corrections that could be applied were applied correctly, and the adversarial pass over every passage the repair changed, and over the seventeen sampled sections read again against the collection's Lean files, found no false statement. There is no finding. Two small corrections remain, neither blocking: the supplier citations of the needs lines still carry no section sign (carried from the first round; it cannot be repaired while Parts I–IV are unreadable by name), and three Checks cite supplier sections that their needs lines do not list. No format note.

## The first round, finding by finding

- **F01 (P2), the rack Check of 3.13 is false for an empty A: repaired.** The Check now reads "For a nonempty index type I and one nonempty internal type A of the probes' level, let α(i) = A for every i … The rack is a mint exactly when every legal family into A over every internal J of the probes' level is internal (for the forward direction take f constant at one point of I) … Both nonemptiness hypotheses are needed: for A empty, T = A is no rack, as (a) asks T nonempty; for I empty, the only internal maps into I have empty domain, so every rack is a mint whatever the legal families into A are." I recomputed both degenerate cases against the definition (`RankCircuits/Rich/Tokens.lean`, TokenRack with the field `ne : Nonempty T`, TokenMint with `lift` quantified over the J that carry an internal f : J → I); rows below.
- **C01, no section sign on the supplier citations: not actionable, and the reason holds.** I restored the sign on the 21 needs and dependency lines of a copy and ran the section check: 82 lines, each "no roadmap has that name" (for example `HyperfiniteLengthCategoriesPartIV §12: no roadmap has that name`). With the bare form the check reports 0. It stays as C01 below for the day the four parts can be read by name.
- **C02, the fallback used as if it always existed: repaired.** The Check of 1.4 now uses "evaluation at blank, an observer with fullness False (Check of 1.2)", and the first Example of Layer 1 and the second of Layer 2 open "If ready fails, …".
- **C03, "mesh measure" for Part IV's line(−b, b): repaired.** The route of 4.16(c) reads "against line(−b, b) (HyperfiniteLengthCategoriesPartIV §5(b)), the mesh measure of step 1/H on (−b, b], by the formula for cross of HyperfiniteLengthCategoriesPartIV §6(a) on the interval (−b, b] and the integral over (−b, b] of HyperfiniteLengthCategoriesPartIV §5(e)"; the Conventions, the scope and the supplier contract follow. The filed text of Part IV has all three at those places (§5(b): line(a, b) is the transfer of the mesh measure with e = 1/H; §5(e): ∫_(a,b] f = ∫ᴿ f d line(a, b); §6(a): the formula).
- **C04, "the dimension" of a flag in the first Example of Layer 4: repaired.** It now names tr, over, d₁ and pair, "chart-small for v(i) (HyperfiniteLengthCategoriesPartIV §12(c))", which is what that clause states for flags on the carrier fitting g.
- **C05, the Summary's fourth headline without "petit": repaired.** "of subobjects of a petit family of objects", as `twoway_dim` and `twoway_leak` of `RankCircuits/Rich/Zone.lean` require (`hx : Petit X`).
- **The question on the Checks of Part I §3.8 and Part II §§2 and 6:** answered by the repair from the sibling designs; see Not verifiable.

## C01 — The needs lines cite Parts I–IV without the section sign (carried from round 1)

On every `*Needs:*` line and in the four Dependencies paragraphs a section of another part is written with the roadmap's full name and a bare number ("HyperfiniteLengthCategoriesPartII 6"), so the section check reads none of the 82 supplier edges and a schedule built from these lines sees no dependency on Parts I–IV. The repair's reason for leaving it is right: with the signs restored the check refuses all 82, because HyperfiniteLengthCategories and its Parts II–IV are texts on the board that no tool resolves by name. Every bare id does repeat the roadmap's name, so no id is read as this roadmap's own. When the four parts are readable by name: restore the signs (`HyperfiniteLengthCategories §§1.1, 2.4, 2.5, 3.6, 3.7 and 3.8`; `HyperfiniteLengthCategoriesPartII §§1 and 2`), and re-map the citations of Parts II–IV, which follow the filed numbers §n(x), to the ids their designs give.

## C02 — Three Checks cite supplier sections that their needs lines do not list

A reader who schedules from the needs lines does not learn that these Checks rest on another part. The Check "A family that is no reward" of 2.5 uses the index idx and overspill (HyperfiniteLengthCategories §§3.6(e) and 4.13(c)), while the needs line of 2.5 names no section of HyperfiniteLengthCategories; the Check "The zero arrow" of 4.15 uses the axiom (Z) of HyperfiniteLengthCategoriesPartIII §4, which the needs line of 4.15 lacks (it is reached only through 3.14); the Check of 4.16 uses HyperfiniteLengthCategoriesPartIII §8(a), and the needs line of 4.16 names no section of Part III. The supplier contract lists §8(a) under 4.15, where nothing uses it. Add the three citations to the needs lines (and to the matching Dependencies sentences), and move §8(a) in the contract to 4.16. The facts cited are right: the filed text of Part I has idx with std(n) < idx at §6(e) and overspill at §13(c); that of Part III has (Z) in §4 and D(U, U) = 0 at §8(a).

## Adversarial table

Rows for the passages the repair changed or added, the patterns of the repaired slips elsewhere, the sampled sections and the headlines.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.13 rack Check (repaired), A | A = ∅; A = {a} | ∅: T = A has no element, TokenRack.ne fails; {a}: get = id is onto, j ↦ t(j) internal, hence legal, live in the one-point space | true as repaired | none |
| 3.13 rack Check (repaired), I | I = ∅; I = {i₀}; I arbitrary nonempty | ∅: an internal f : J → ∅ forces J = ∅, lift asks only the empty family = empty internal map, so every rack is a mint; nonempty: the constant map at i₀ is internal on every J, so lift asks every legal x : J → A to be internal, and conversely t = x | "exactly when" holds for I ≠ ∅ and fails to be forced for I = ∅, as the text says | none |
| 3.13 other Check | α(i₀) = ∅ | no surjection from a nonempty T; (c) has no x(i₀) | true | none |
| 1.4(d) Check (repaired) | t = {a}, f = −1 at blank, 0 elsewhere; triple (1, 2, 4) and the collection's | blank = ∅ ⊉ t, so f ≥ 0 on every w ⊇ t; evaluation at blank gives −1 < 0; it is an observer with fullness False for every triple (σ = evaluation, support on all worlds: f ≥ 0 everywhere gives f(blank) ≥ 0) | conclusion of (d) fails without full; no use of ready | none |
| 1.2 Check | evaluation at w₀, fullness True, t = {a}, a ∉ w₀, s = {f} | σ(f) = f(w₀) = −1 against support on {w : card w ≤ ν, a ∈ w}, which gives σ(f) ≥ 0; if that set of worlds is empty, σ(−1) ≥ 0 against σ(−1) = −1 | no observer, for every ν | none |
| Layer 1 Example 1, Layer 2 Example 2 (repaired) | ready false; ready true | false: 1.3(c) gives the fallback, eval g = g(blank) for all g, so 2.6(c) covers every viable menu; true: the fallback is no observer of fullness True (row above) | the condition "If ready fails" is needed and sufficient | none |
| 4.16(c) route (repaired) | b = 3; `cross_repr` of Lift.lean | Part IV §6(a) at a = −3, b = 3: res(−3)f(⊤,⊤) − res(3)f(⊥,⊥) + ∫_(−3,3]; Lift.lean: `G.res (-b) * f i ⊤ ⊤ - G.res b * f i ⊥ ⊥ + reval (G.line (-b) b …)` | identical | none |
| 4.16(c) on a constant flag | x = z = const_c, 0 < c < b, f(u, y) = dim u | cut_t = ⊤ for t ≤ c, ⊥ after: res(−b)·dim ⊤ − 0 + (res c + res b)·dim ⊤ = res(c)·dim ⊤ = lift(const_c, dim) by Part IV §6(b) | consistent | none |
| Conventions, homonyms (repaired) | line(a, b) of Part IV §5(b); mesh(a, b) of Part II §9(b) | line: a measure, support in (a, b], mass =ₐ max(b − a, 0); mesh(a, b)(i) = a + dial(i)(b − a), a map from [horizonN] taking every value of [a, b] for a ≤ b | two objects, as now written | none |
| Layer 4 Example 1 (repaired) | X = Y; general X, Y fitting g | d₁(X, X) = 0, read 0 = 0; tr, over, d₁, pair chart-small by Part IV §12(c), two-way at G by 4.16(d) (wealth), read two-way in R_g by 4.17(c) (`twoway_read`: Petit v, TwoWay x, Small) | true | none |
| Summary headline 4 (repaired) | zones; subobjects; flags | zones: `Zone.twoway_dim` needs only Richly U; subobjects: `Obj.Sub.twoway_dim`, `twoway_leak` need Petit X; flags: richness contains Petit v (`petit_ambient`) | hypotheses as stated | none |
| Summary headline 1; 1.3(c) | ρ = 10, γ = 100, blank values 0 and 5, ε = 0.01 | selector value ≥ 4.99, so 5; Wins(5, 0): 5 ≤ 10.1; Wins(0, 5): 10 ≤ 5.05 false; in general ρ − p ≤ ρ − f + ε ≤ (1 + ε)(ρ − f) as ρ − f > 1; only ρ > 0 is used | holds for every parameter triple | none |
| 1.1(c)–(d) | ρ = 10, γ = 100; precision = 2 | window (−90, 9); Wins(9, 5): 1 ≤ 5.05; Wins(5, 9): 5 ≤ 1.01 false; e² ≈ 7.389 ≥ 4; min of exp x − 2x is 2 − 2 log 2 ≈ 0.614 | as stated; `precision_ge`, `ceiling_ge` | none |
| 1.2(d) ready on a general triple | (ν, ρ, γ) = (1, 2, 4), t of two tickets | no world has card ≤ 1 and contains t; support on the empty set forces σ(−1) ≥ 0 | ready fails there, so the fallback is a real instance | none |
| 2.5 Checks | scale not low; family 1 on standard i < idx | safe ⇒ f(w) = ω.eval f for all w, constant; single(constant val x) offers x; [idx] testable (idx ≤ horizonN), r(i) > 1/2 internal and true exactly at the standard i, against overspill | true | C02 (needs line) |
| 2.6(a) for a general triple | s = max(2, max(x, 0)), s′ = max(2, \|x\|) | ρ > s² ≥ s + 2 > x + 1; γ > s′² ≥ 2\|x\| so ρ − x < ρ + γ/2 ≤ γ; y = −ρ⁴, x = y − ρ²: ρ + ρ⁴ + ρ² ≤ ρ + ρ⁴ + ρ⁻¹ + ρ², y − x = ρ² not tiny | only γ ≥ 2ρ used; y moderate is needed | none |
| 2.7 Checks | I = ∅; triple (1, 2, 4) | empty internal maps give r and m; v(G) ≥ 2 (Part II §2(b)), so ρ = 2 > v(G) fails: no low scale | true | none |
| 2.8 | reward f, g = −1; G ≤ G′ | g·f = −f, a penalty by definition; `Reward.coarsen`: G′ not low ⇒ global ⇒ reward at G; low ⇒ G low, same menus | as stated | none |
| 2.8(d) for a general triple | G low, G″ > G not low | ρ ≤ v(G″)^k, so ρ below the horizon; G < of(ρ); K strictly between has v(K)^n < ρ | holds with ρ ≥ 2 alone | none |
| 2.9 Checks | δ_a; zero measure; I = ∅ | blend(δ_a, r) = r(a), mix = m(a) (constant r reaches every member); mix(0, m) = {0}, 0 is safe and offers 0 | true | none |
| 2.10(f) | `pow_add_mul_le_add_pow` at a = x, b = y − x, exponent n + 1; slope x at x = 2, y = 1 | hypothesis 2x + (y − x) = x + y ≥ 0; conclusion x^(n+1) + (n+1)xⁿ(y − x) ≤ y^(n+1), no truncated subtraction at exponent n + 1; 4 − 2 = 2 > 1 | matches the pinned statement; the wrong slope is excluded | none |
| 2.10(g) | x = −4, y = −1; bounds of z | −2 + ¼·3 = −1.25 ≤ −1; val g ≥ −v(G)^n − tiny > −v(G′), z ≤ e < 0, so z ∈ [res(−v(G′)), e] where s = 1/(2√(−x)) is defined | as in `low_bounded` | none |
| 3.11 Check | identity on the naturals below H^H | a kernel is an internal injection into a probe: H^H ≤ H^n | not knotted | none |
| 3.12 Check | "constant" as liveness, two values across q | constant on ISub(q) and ISub(¬q), not constant on I | splitting fails; excluded | none |
| 3.14(a) | O = default (true of all, `rplot := fun _ => True`) | (probe): every family of zones of legal wires over a probe is legal; (length): dim two-way for every such family | a condition on C | none |
| 4.15 Checks | zero arrows; V = U | (Z): image ⊥, kernel U; leakage dim U − dim(U ⊓ U) = 0 | true | C02 (needs line) |
| 4.17 Checks | unit 1; I = ∅ | rel(x) = x, read = res_g of the representative; empty family petit, lively | true | none |

## Duplication and ownership

No pinned library and no roadmap, on main or open, states an object of this roadmap: a search of the open roadmaps and of main for token racks and for a selection oracle finds nothing, and no open roadmap cites HyperfiniteLengthCategoriesPartV. The cited declarations exist at the pins: `exists_lt_of_lt_csSup`, `le_csSup` (Mathlib/Order/ConditionallyCompleteLattice/Basic.lean), `Real.add_one_le_exp`, `Real.exp` (Mathlib/Analysis/Complex/Exponential.lean), `Real.log` (Mathlib/Analysis/SpecialFunctions/Log/Basic.lean), `pow_add_mul_le_add_pow` (Mathlib/Algebra/Order/Ring/Pow.lean, with `[LinearOrder R] [IsOrderedRing R] [ExistsAddOfLE R]`), `Finset.card_union_le`, `Finset.card_image_le` (Mathlib/Data/Finset/Card.lean), `LinearMap.proj` (Mathlib/Algebra/Module/Pi.lean), `Filter`, `Filter.NeBot` (Mathlib/Order/Filter/Defs.lean), `PositiveLinearMap.abs_apply_le_mul_norm` (TauCeti/Analysis/Normed/Order/PositiveLinearMap.lean). AmenableGroups §1.3 on main names that declaration; NonstandardExtensionsAndTransfer §3.5(e) at its open head states the near-maximum of one internal function. Both are comparisons; no route uses them. No open pull request changes this roadmap, drops an id it cites or defines one it cites.

Overlap check: read SimultaneousFeasibilityOfPrices, SimultaneousFeasibilityOfPricesPartII, SimultaneousFeasibilityOfPricesPartIII, ActivationOfProjectedProductsPartIV, NonstandardExtensionsAndTransfer (the closest open roadmaps by vocabulary; none on main, none by results); nothing shared. Near-maxima of one internal map stay with NonstandardExtensionsAndTransfer §3.5(e) and HyperfiniteLengthCategoriesPartII §8(b); §1.3(b) here is the form for all menus at once.

## Supplier order

Dependency check:

```
candidate: HyperfiniteLengthCategoriesPartV is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
depcheck: 138 roadmaps, 677 edges, 0 problem(s)
```

Section check:

```
sections: 0 finding(s) against ef641917ab37 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD or CYCLE line; the zero of the section check is the effect of C01. The plan declares no supplier addition (`gaps` is empty), and I found none needed. The four suppliers are texts on the board, not on main, not open pull requests and not in the merge order; the intake has to place them first. I resolved the citations against their filed texts: Part I §§1(a), 4(c), 5(e), 6(d)–(e), 7(c), 8(c)–(d), 9(a), 9(d), 10(b)–(c), 11(a)–(b), 12(a), 12(c), 13(c), cited here as 1.1, 2.4, 2.5, 3.6–3.8, 4.9–4.13 (the first number is the filed layer of each section); Part II §§1(b), 2(a)–(e) (with v(G) ≥ 2), 4(a), 6(a)–(c), 7(b)–(c), 8(b)–(c), 9(b), 10(a)–(b), 10(d), 11(b)–(e), 12(a)–(b); Part III §§4 with (Z), (E), 8(a), 9(c), and the sections 6, 10–16 by their headings; Part IV §§5(b), 5(e), 6(a)–(b), 7, 12(a)–(d), 13. Each states what is used.

## Verified sound

- Repairs: 1 finding and 4 small corrections checked as repaired, 1 small correction settled as not actionable with a reason that holds.
- Sources: the 17 sampled sections (all of them) compared again with the collection's files in the sources cache, 38 files read at the declarations the sections name (Oracle: Spec, Defs, Fallback, Select, Realize, Eval, Blend, Global, Base, Ops, Sum, Maximize, Context; Rich: Tokens, Optimization, Petit, Space, Supply, Tuple, Glue, Mask, Wealth, Zone, Image, Meet, Join, Flag, Zip, Cone, Lift, Pair, Chart; Rich/Tactic: Refine, Convex, Sqrt, Knotted, Small; HX/Basic for rplot), and the theorem `ready` located in Particle/Ready. The tactic files Arithmetic, Sums, Split, Internal, Primitives and Families and Oracle/AutoInt were not read again this round; the first round read Sums and Split. Hypotheses agree clause by clause, among them: the seven wealth axioms; which clauses of 4.15(b) hold without wealth (`omit [C.Wealth]` on `rich_zone`, `rich_mk`); the wealth of the target category in the box maps of 4.16(b); the two-way hypotheses on f(⊤, ⊤) and f(⊥, ⊥) in 4.16(c) and their absence for two-way f; the three clauses of liveliness in 4.17(a).
- The two generalisations (any observer satisfying the specification; any triple with ρ ≥ 2 and γ ≥ 2ρ): the only facts on precision and ceiling registered for the collection's comparisons are `precision_ge` and `ceiling_ge`, width occurs only in the full clause (Spec, Realize, Eval), and Select, Base, Ops, Blend, Maximize and Refine use the master oracle only through `spec`, `S.often` and the evaluation calculus. The Conventions state that the filed statements are the instance at the master oracle and the collection's triple.
- No `sorry`, `axiom` or `native_decide` in the 53 cached files of the cited folders.
- Manuscript: §7.3.2, Definition 7.5 and Theorem 7.6 on printed p. 130 (OAI26TSF lines 6433, 6434, 6446; running head line 6412); Definition 7.8, the second paragraph after it and Definition 7.10 on p. 132 (lines 6507, 6515–6518, 6527; running head line 6506). The five comparisons say what the text says.
- Downstream use: the axiom (R) of HyperfiniteLengthCategoriesPartVI (its filed text takes "Part V §17(a)–(b)"), 8 clauses: length category at G → Part III §4; charts at g ≤ G → Part IV §12(b); points and shown flags → Part IV §13; index types of the probes' level → Part I 3.8; petit → 3.11(a); wealth → 3.14(a); rich flags fitting g → 4.16(a) and Part IV §12(a); liveliness, closure under +, ⊔, ⊓, scalars and the two-way pairing → 4.17(a)–(c).
- Downstream use: ready, which SimultaneousNearMinimizers proves (its filed text cites §§1–2 here), 6 clauses: supported forms → 1.1(a); fitting sets → 1.1(b), (d); the triple, window and Wins → 1.1(c); observer of fullness True → 1.2(a); nearness → 1.2(b); specification → 1.2(c).
- Downstream use: a legal maximiser of a reward-like payoff on subobjects (the filed "Why it matters"), 6 clauses: testable I → Part I 3.8; legal X → Part I 4.9; subobjects → Part III §9; full stock → 3.14(c); reward-like → 3.13(b) with 2.5(c) and 3.12(a); the maximiser → 3.13(c) through 2.10(e).
- The organisation is the roadmap's own: four layers in an order the needs force (2.5 needs 1.1–1.3; 3.11 needs 2.5 and 2.7–2.9; 4.15 needs 3.11–3.14), each section drawing on several files.
- The Summary names the end goals (ZerosOfEllipticLFunctions, RankAndOrderOfVanishing, TateShafarevichFiniteness) and the chain through HyperfiniteLengthCategoriesPartVI in its first two sentences, as the filed text gives them.
- Filed text: 17 sections and the preamble compared (board issue 41556); departures: none. Statuses (outlines for §§10(g), 11(c), (e), (f), 15(c)–(d), 16, 17(a)–(b); definitions for §§5 and 14(a)) and citations are carried; NonstandardExtensionsAndTransfer §5(e) is cited under its present id §3.5(e); the route of §16(c) uses the filed line measure again.

## Not verifiable

- The design of HyperfiniteLengthCategories (Part I) and those of Parts II–IV are not in the checkout I have: the ids 1.1–4.13 were checked against Part I's filed sections and layers, and the Checks that 2.8 and 3.11 cite from the sibling designs (Part I §3.8; Part II §§2 and 6) were not opened. The facts they are cited for hold (H^H exceeds every H^n; at ⊥, v = 2, so moderate is finite and tiny is infinitesimal by Part II §2(b), (d)).
- The texts of the consumers other than HyperfiniteLengthCategoriesPartVI and SimultaneousNearMinimizers were not compared with what the list says they cite.
- Elaboration: not available in this lane, and a design has no Lean file.

Automatic checks set aside as false positives: the four citations reported as found nowhere (HyperfiniteLengthCategories and Parts II–IV) are board texts, read there.

Source independence: 22 passages compared with 2 sources (17 statements with the Lean files, 5 comparisons with the manuscript), none shared (longest run in common: 8 words, a statement the mathematics forces, OAI26TSF line 6518); largest share OAI26lib, all 17 sections; contents compared with its file list: independent (17 sections against 46 files, no one-to-one run).

Research link: the sections are the selection and optimisation device of the formal proofs accompanying OpenAI's 2026 preprint on finiteness of Tate–Shafarevich groups; Part VI's arena of views takes 4.17(a)–(b) as its axiom (R). Rests on the README's Summary and on OAI26TSF §7.3.

Scope: in scope by a maintainers' decision — decision 1 (roadmaps carried by the OpenAI mathematics collection): it meets the tests of published mathematics, personal mathematics and importance, every headline and notion being carried by the collection's Lean files and its unrefereed preprint, read in the sources cache. Field: mathematics (nonstandard analysis). The cited authors and the pull request's author do not match.

## Source issues

- none

## For the human reviewers

- none

<!-- tauceti-roadmap-review {"agent": "claude", "head": "f684b54bdf4b58cc4fcafba3b76a9df642e4cca3", "job": "REV-DESIGN-HyperfiniteLengthCategoriesPartV~2", "model": "fable", "scope": "decided", "supplier_gaps": "add", "worker": "chris-x66"} -->
