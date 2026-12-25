# DESIGN-HyperfiniteLengthCategoriesPartV: design report

Deliverables: `packages/HyperfiniteLengthCategoriesPartV/design/README.md`, `packages/HyperfiniteLengthCategoriesPartV/design/plan.json` (17 targets, no gaps; `validate_plan` returns `[]`), `packages/HyperfiniteLengthCategoriesPartV/sources.toml` (`cited_for` mapped to the design ids; `sources check`: 0 problems).

## What the design covers

All seventeen filed sections, in four layers named by their mathematics, with ids k.n where n is the filed section number (the convention of the Part I design on board PR #45021 and of NonstandardExtensionsAndTransfer):

- Layer 1, the selection oracle: 1.1 tickets, worlds, readers, supported forms, fitting sets, the parameters; 1.2 observers, nearness, the specification, ready; 1.3 near-maxima, the internal selector at blank, the fallback, existence of the oracle, the master oracle, sites; 1.4 realisation and the evaluation calculus with blends.
- Layer 2, rewards: 2.5 safe readers, offers, rewards, penalties, two-way and global families, viable menus, winners; 2.6 selecting winners; 2.7 global families and rewards; 2.8 arithmetic, coarsening, refinement; 2.9 integrals; 2.10 exact maxima, tangents, square roots.
- Layer 3, petit and rich families: 3.11 kernels, knotted, petit, boxed families, contexts, varying domains, masks; 3.12 rich spaces, laws, families; 3.13 token racks and optimisation over stocked families; 3.14 wealth and full stock.
- Layer 4, richness of the operations: 4.15 zones, subobjects, relations, maps; 4.16 flags; 4.17 chart points.

Decisions binding the package:

- **G-A (triage G4).** Layers 2–4 are stated for any observer ω, of any fullness, that satisfies the specification; sites are the properties holding near ω. The filed statements are the case ω = master. Checked in the Lean: after `Eval.lean` no file uses the full clause (`Honors`, `Good`), and every use of `master` in `Select`, `Blend`, `Maximize`, `Ops`, `Refine` is through `spec` and the evaluation calculus.
- **G-B (triage G5).** Everything depends on a parameter triple (ν, ρ, γ) with ρ ≥ 2 and γ ≥ 2ρ (budget, precision, ceiling; Greek letters because p, c, w, B are taken by selectors, constants, worlds and bounds in the filed text). §1.1(c) defines the collection's triple and §1.1(d) proves it is a parameter triple. Every route after §1.1(d) uses only ρ ≥ 2 (for ρ > 0 and ρ^(−2)) and γ ≥ 2ρ (window), checked against `Select.lean` (precision_ge, ceiling_ge) and `Fallback.lean` (0 < precision); ν enters only the full clause (1.2(a), 1.4(d)). A degenerate triple (1, 2, 4) has no low scale (Check of 2.7), which the statements handle (vacuous low clauses).
- **The window.** The filed Box(x) is renamed "x lies in the window (ρ − γ, ρ − 1)" (triage G7: box has three other meanings). The filed "line measure" of §16(c) is Part IV's mesh measure.
- **Citation form of Parts I–IV.** None of them is on main, in an open content pull request or in the merge order. Part I has a design under review (board PR #45021, head 6629125, read via `gh api`), whose ids are k.n with the short form §n(x) = §k.n(x); this design cites Part I by those ids (filed Part I §1(a) → 1.1(a), §§4–6 → 2.4, 2.5, 3.6, §7(c) → 3.7(c), §8 → 3.8, §§9–12 → 4.9–4.12). Parts II–IV have only triage briefs (board PRs #42853, #42874, #42871 merged), so they are cited by their filed numbers §n(x). On *Needs:* lines and in Dependencies paragraphs every such citation is written with the roadmap name before each id and no sign ("HyperfiniteLengthCategoriesPartII 6"), the family's established form for board-only suppliers: a stub test gave 6 `UNRESOLVED … no roadmap has that name` lines with signs and 0 without. Routes, Conventions and supplier contracts keep the signed form. When the parts become content pull requests the signs must be restored and Parts II–IV re-mapped through their designs' Conventions tables.

## Adversarial pass

Witness values recomputed with a scratch script (`witness.py`); random checks over 10⁵ samples.

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §1.1(a) support | evaluation at w₀, P(w₀) false; σ = 2f(w₀) − f(w₁) | reader −1 at w₀: σ-value −1 < 0; indicator of w₁: σ-value −1 | support singles out the mass; normalisation alone is not support | two Checks added |
| §1.1(a) monotonicity | Q implied by P | reader ≥ 0 on Q-worlds is ≥ 0 on P-worlds | holds | none |
| §1.1(c) window | ρ = 10, γ = 100 | window (−90, 9); 5 in, 9.5 out (ρ − x = 0.5), −95 out (105) | as stated | renamed Box → window; Check |
| §1.1(c) Wins direction | (9, 5), (5, 9) at ρ = 10 | 1 ≤ 5.05 true; 5 ≤ 1.01 false | larger first argument wins | Check |
| §1.1(d) precision, ceiling | precision = 2; min of exp x − 2x | e² = 7.389 ≥ 4; min at log 2 = 0.693, value 0.614 > 0 | holds | Check |
| §1.1(d) fitting | ∅, singleton, union, [H^H] | 0, 1 ≤ H⁰; |s ∪ t| ≤ |s| + |t|; H^H > H^n ∀n | as stated; [H^H] does not fit | Check |
| §1.2(a) observers | evaluation at w₀ with fullness False / True | False: σ = ★ eval at w₀ works; True: t = {a ∉ w₀}, f = −1 at w₀: σ(f) = −1 vs support ≥ 0 | point evaluation never full | Check |
| §1.2(b) nearness filter | s = ∅; s ∪ s′ | whole set; |s ∪ s′| ≤ |s| + |s′| fits | filter | none |
| §1.2(c) specification | s = ∅; menu without members | vacuous; hypothesis excludes empty menus | holds | Check |
| §1.3(a) near-maximum | ε = 0, p = {x < 1}, f = id | no x < 1 with y ≤ x ∀y < 1 | ε > 0 needed | Check |
| §1.3(b)–(c) fallback | ρ = 10, blank values 0 and 5, ε = 0.01 | selector ≥ 4.99 → 5; Wins(5, 0): 5 ≤ 10.1 ✓, Wins(5,5) ✓, Wins(0, 5): 10 ≤ 5.05 ✗; Wins(4.99, 5): 5.01 ≤ 5.05 ✓ | spec met; wrong member refuted | Check |
| §1.3(c) route | ρ − f(blank) > 1 ⇒ ε ≤ ε(ρ − f(blank)) | ρ − p ≤ ρ − f + ε ≤ (1 + ε)(ρ − f) | holds for any ρ > 0 | none |
| §1.3(d) existence | ready true / false | "ready" = True by propext / fallback | holds; fullness of master = ready | Check |
| §1.4(b) linearity | constants | eval(const x) = x | holds | none |
| §1.4(c) bound | f = constant b | |eval f| = b | bound sharp | Check; route via b ± f (triage G6) |
| §1.4(d) full clause | fallback, t nonempty, f = −1 at blank | f ≥ 0 on worlds ⊇ t; fallback value −1 | full is needed | Check |
| §1.4(e) blend | μ = ½δ_a + ½δ_b, r = 2, 4 | blend = 3; eval = ½·2 + ½·4 = 3 | holds | Check |
| §2.5(a) safety, G not low | reader 1 on nonempty worlds, 0 at blank | not constant ⇒ not safe; constants safe | safe ⇔ constant | Check |
| §2.5(b) offers | empty menu; {const val x} | no attaining member; attains | as stated | Check |
| §2.5(c) reward/global | R_G-family 1 on standard i ∈ [idx], 0 elsewhere | global r ⇒ {r > 1/2} internal = standard elements, contradicts overspill | no reward, not global | Check |
| §2.6(a) guarded ⇒ window | 10⁵ random x, ρ > s², γ ≥ max(2ρ, s′²) | all in window | holds | none |
| §2.6(a) moderate ⇒ guarded | x = v³ at low G | v^(3k) < ρ ≤ γ | holds | Check |
| §2.6(a) Wins ⇒ ≤ₐ needs y moderate | ρ = 2, 3, 10: y = −ρ⁴, x = y − ρ² | ρ = 10: 10110 ≤ 10110.1 (Wins ✓), y − x = 100; ρ = 2: y − x = 4 ≤ 4.5; ρ = 3: 9 ≤ 9.33 | y − x = ρ² not tiny: hypothesis needed | Check |
| §2.6(c) one selector for all G | ε = 1/H | blank values ≤ v^n < H; 1/H tiny at every scale | holds | none |
| §2.7(b) global ⇒ reward | constant families; triple (1, 2, 4) | single(const val c); v(G) ≥ 2 = ρ: no low scale | holds; every reward global there | two Checks |
| §2.7 empty index | I = ∅ | empty internal maps | every family global and a reward | Check |
| §2.8(b) sign rules | g = −1 global | g·f = −f penalty; keeping rewards would make every reward two-way | rule as stated | Check |
| §2.8(c) coarsening to ⊥ | reward with infinite value at G′ | no g ∈ R_⊥ = std ℝ with val f =ₐ_⊥ val g | hypothesis restricts to finite values | Check |
| §2.8(c) low passes down | G ≤ G′ low | v(G) ≤ v(G′)^m ⇒ ρ > v(G)^k | holds | none |
| §2.8(d) refinement | G″ > G not low | ρ ≤ v(G″)^k ⇒ ρ below horizon, scale strictly between G and of(ρ) low | holds (Lean `Low.exists_gt`) | none |
| §2.9(a) mix | δ_a; zero measure | mix(δ_a, m) = m(a); mix(0, m) = {0} offers 0 | holds | two Checks |
| §2.10(a) exact maxima | empty fibre | no selector | hypothesis needed | Check |
| §2.10(f) tangent | φ = x², s = 2x vs s = x at x = 2, y = 1 | 0 ≤ 1; 2 > 1 | right slope passes, wrong fails | Check |
| §2.10(f) powers | 10⁵ random x, y ∈ [0, 5], n ≤ 6 | x^(n+1) + (n+1)xⁿ(y − x) ≤ y^(n+1) always | `pow_add_mul_le_add_pow` with a = x, b = y − x, 2a + b = x + y ≥ 0 (read at the pin) | none |
| §2.10(g) square-root tangent | x = −4, y = −1; 10⁵ random x, y < 0 | −2 + ¾ = −1.25 ≤ −1; all pass; reduces to (u − w)² ≥ 0 | holds (φ convex); slope undefined at 0 | Check |
| §3.11(a) internal ⇏ petit | identity on naturals below H^H | kernel would give |I|ₕ ≤ H^n < H^H | not knotted | Check |
| §3.11(a) OnKernel.split | sum of two probes | |P ⊕ Q|ₕ = |P|ₕ + |Q|ₕ ≼_H 1 (Lean `OnKernel.split`) | holds | none |
| §3.11(f) masks | δ_a | ∫ᴿ f dδ_a = f(a) | holds | Check |
| §3.12(a) rich space axioms | one-point space; "constant" liveness | rich = legal; constant fails splitting | axioms exclude the wrong model | Check |
| §3.13(a) stocked ⇒ nonempty | α(i) = ∅ | no surjection from nonempty T | not stocked | Check |
| §3.13(a) rack vs mint | identity rack on one internal A | mint ⇔ legal families into A over J internal | rack ≠ mint in general | Check |
| §3.14(a) wealth | default O (true) | (probe) asks every zone family over a probe with legal wires to be legal | wealth is a real hypothesis | Check |
| §4.15(a) | zero arrows | f(U) = ⊥, ker(U, f) = U by (Z) | rich as stated | Check |
| §4.15(b) leakage | V = U | dim U − dim(U ⊓ U) = 0 | two-way 0 | Check |
| §4.16(d) d₁ | d₁(x, x) | D(X_t, X_t) = 0, D(⊤,⊤) = D(⊥,⊥) = 0 ⇒ 0 | two-way 0 | Check |
| §4.17(c) | unit 1; I = ∅ | x/1 = x, read = res_g: coarsening; empty family | holds | Checks |

Context (item 2): every statement that needs a standing hypothesis says so in its sentence (testable I in §§1.1(d), 2.6(d)–(e), 2.10(a), 3.13(c); slim μ of moderate mass in 2.9, 3.11(e)–(f); wealth in Layer 4; full and fitting t in §1.4(d)). Generality (item 3): the README's generality equals the general forms G-A and G-B; no Lean signature exists at the design stage. Duplication by object (item 9): the pinned Mathlib and Tau Ceti have none of the objects (they have `PositiveLinearMap`, suprema, Bernoulli's inequality, Finset cardinalities, which are cited); see Ownership. Imported lemmas (item 8): every input of a route is an earlier section, a cited section of Parts I–IV, or a pinned declaration (12 backticked names, each found at the pin by a scratch declaration index: `Filter`, `Filter.NeBot`, `Finset.card_image_le`, `Finset.card_union_le`, `LinearMap.proj`, `PositiveLinearMap.abs_apply_le_mul_norm`, `Real.add_one_le_exp`, `Real.exp`, `Real.log`, `exists_lt_of_lt_csSup`, `le_csSup`, `pow_add_mul_le_add_pow`).

## Notions moved down from later roadmaps

None.

## Proposed Part IIs

None.

## Gaps

None: no supplier addition is needed, and the filed text asks for none. Every input is a section of Parts I–IV at the id cited (the triage checked every filed id against the filed texts of Parts II–IV; Part I's ids were checked against its design).

## Sources

- OAI26TSF (certified, author-page): locators rechecked in the extraction. Page markers 130 at OAI26TSF line 6411, 131 at 6457 (running head "Finiteness of Tate–Shafarevich groups 131" at 6458), 132 at 6505 (running head "132 Finiteness …" at 6506): printed page = position. §7.3.2 at line 6433, Definition 7.5 at 6434, Theorem 7.6 at 6446 (p. 130); Definition 7.8 at 6507, the second paragraph after it at 6515–6520, Definition 7.10 at 6527 (p. 132). The comparisons in 1.2, 1.3, 2.5, 2.10 and 3.12 agree with the text.
- OAI26lib (certified, author-page): every file named is in the sources cache at commit 25d68c0. Read in full or at the declarations named: `Spec`, `Select`, `Fallback`, `Defs`, `Realize`, `Eval`, `Blend`, `Maximize`, `Ops` (coarsening), `Global` and `Base` (declaration lists), `Sum` (declaration list), `Rich/Tokens`, `Rich/Wealth`, `Rich/Optimization`, `Rich/Petit`, `Rich/Space`, `Rich/Tactic/Refine`, `Rich/Chart` (head). The others (Zone, Image, Meet, Join, Flag, Zip, Cone, Lift, Pair, Tuple, Supply, Glue, Mask, Context, AutoInt, the Tactic files) are cited as the filed text and the triage located them; their sections are T2 outlines.
- No other text is cited. The classical facts used (suprema of bounded sets of reals, x + 1 ≤ exp x, Bernoulli's inequality, cardinality of unions and images, the bound of a positive functional) are cited by their pinned Mathlib and Tau Ceti declarations. Every other statement of the roadmap is the collection's own, new with OAI26lib (and OAI26TSF for the comparisons): the oracle, observers, the specification, rewards and their calculus, petit, boxed and rich families, token racks, wealth and full stock, and Layer 4.
- No text was unreadable; no `needs-references.toml` request.

## Ownership against open work

- `roadmaps grep -i` on main and the open heads: "selection oracle|master oracle", "token rack|token mint|full stock", "reward-like|penalty-like|two-way famil", "observer with fullness|positive normali[sz]ed form|readers of worlds": no match. "petit famil|knotted famil|rich famil|rich law|rich space": only RandomGraphs (extension-rich families, a homonym) and ArithmeticTensorProductFormulaPartX (rich metric spaces, a homonym).
- NonstandardExtensionsAndTransfer (content PR #8484, ORDER line 520) states the near-maximum of one internal map in an ultrapower as §3.5(e) (its own short form maps filed §5(e) to §3.5(e)); compared in 1.3 and 2.10, as filed; not an input.
- AmenableGroups §1.3 (main) with Tau Ceti `PositiveLinearMap.abs_apply_le_mul_norm`: compared in 1.4, as filed.
- SimultaneousNearMinimizers (board target #41572, triaged) proves ready and cites 1.1–1.2; a consumer. HyperfiniteLengthCategoriesPartVI (triaged) takes 4.17 as its axiom (R); a consumer.
- `roadmaps overlaps HyperfiniteLengthCategoriesPartV`: "No roadmap HyperfiniteLengthCategoriesPartV on main or in an open roadmap pull request" (a design not yet in a pull request).
- Depcheck edges, listed by a scratch call of `depgraph.supplier_edges` with the family's names known: only HyperfiniteLengthCategories, HyperfiniteLengthCategoriesPartII, PartIII and PartIV. No comparison roadmap and no consumer becomes an edge.

## Merge order

No supplier is in `merge-order/ORDER.txt`; the dependency check places the candidate after the last line. The intake has to place Parts I–IV (with their own suppliers: NonstandardExtensionsAndTransfer, ValuationsOfOrderedFields, MetricUltraproductsOfNormedRings at ORDER lines 518–520, and the rest of their triages) before this roadmap, and Part VI and SimultaneousNearMinimizers after it.

## Dependency check

```
candidate: HyperfiniteLengthCategoriesPartV is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
depcheck: 125 roadmaps, 563 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

## Section check

```
sections: 0 finding(s) against f57eb6411f77 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

With the signed form (`HyperfiniteLengthCategoriesPartII §6`) on Needs lines, every citation of Parts I–IV would be `UNRESOLVED … no roadmap has that name` (stub test, 6 of 6); hence the unsigned form above.

## Citations (roadmaps resolve)

Only the four board-only parts are reported (one id each): `HyperfiniteLengthCategoriesPartII §2`, `HyperfiniteLengthCategories §3.6`, `HyperfiniteLengthCategoriesPartIV §12`, `HyperfiniteLengthCategoriesPartIII §4`, each "no roadmap … on main or in an open pull request". NonstandardExtensionsAndTransfer §3.5(e) and AmenableGroups §1.3 resolve. Lean names: none found nowhere; the resolver does not check Mathlib and Tau Ceti names on this host, so they were checked by the scratch index above.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Statement: Scope | Summary, How to read the build, Scope and ownership | reworded |
| Statement: what the statuses mean | Conventions, "Routes and the collection's proofs"; each T2 clause says "The route is an outline of the collection's steps" | same statuses (T1/T2/definitions, proved in OAI26lib at the files named) |
| Statement: owned elsewhere | Conventions, Exact supplier contracts, Scope and ownership | reworded; Part I filed ids followed to the Part I design's ids (§1(a) → §1.1(a), §§4–6 → 2.4, 2.5, 3.6, §7(c) → §3.7(c), §8 → 3.8, §§9–12 → 4.9–4.12), as that design's short form says |
| Statement: notation and conventions | Conventions | reworded; tactics described in words |
| Statement: the manuscript, one line per difference | comparison paragraphs of 1.2 (Def. 7.5), 1.3 (Thm 7.6), 2.5 (Def. 7.8), 2.10 (second paragraph after Def. 7.8), 3.12 (Def. 7.10) | reworded; printed pages instead of main.tex lines |
| §1 | 1.1 | reworded: parameters generalised to a triple (filed triple and §1(d) kept in 1.1(c)–(d)); Box → window; bound B → M |
| §2 | 1.2 | reworded: width → ν in the full clause (ν = width for the filed triple) |
| §3 | 1.3 | reworded: sites defined for any observer, master's sites as filed; NonstandardExtensionsAndTransfer §5(e) cited as §3.5(e) (its own short form) |
| §4 | 1.4 | reworded: width → ν in (d); route of (c) via b ± f, Tau Ceti/AmenableGroups comparison kept |
| §5 | 2.5 | reworded: master → ω (filed = case ω = master) |
| §6 | 2.6 | reworded: master → ω |
| §7 | 2.7 | reworded: master → ω |
| §8 | 2.8 | reworded: master → ω |
| §9 | 2.9 | reworded: master → ω |
| §10 | 2.10 | reworded: master → ω; (g) T2 as filed |
| §11 | 3.11 | reworded; (c), (e), (f) T2 as filed |
| §12 | 3.12 | same (reworded) |
| §13 | 3.13 | reworded: rewards at ω |
| §14 | 3.14 | reworded: two-way at ω; (a) definitions as filed |
| §15 | 4.15 | reworded; (c)–(d) T2 as filed |
| §16 | 4.16 | reworded: "line measure" → Part IV's mesh measure; T2 as filed |
| §17 | 4.17 | reworded; (a)–(b) T2, (c) T1 as filed |
| Why it matters (end goal) | Summary, first two sentences | reworded |

## Beyond the filed text

- The general forms G-A (any observer satisfying the specification) and G-B (any parameter triple), with the filed statements as their instance (triage G4–G5).
- Checks in every section (listed in the adversarial table) and Examples paragraphs per layer.
- API bullets for the definitions of 1.1, 1.2, 1.4, 2.5, 3.11.
- The route of §1.4(c) written out (b ± f), as triage G6 asks.
- Needs additions where a route uses them: HyperfiniteLengthCategories 2.5 and 3.6 for 2.10 (currying by transfer), HyperfiniteLengthCategories 2.5 for 2.9, Mathlib `le_csSup`, `LinearMap.proj`, `Filter`, `Filter.NeBot`; §2.8 for 4.15 (difference of two-way dimensions); §2.5 for 3.14.
- The Downstream consumers list (from the triage's census of filed citations).
- Homonym notes (world, window/box, site, token, mesh measure).

## Doubts about the filed text

None about the mathematics: every T1 route was rechecked (table above), and the filed declarations agree with the Lean files read. Two plain slips are corrected: the filed Needs line of §10 lists no part of Part I although its route curries by transfer (Part I's 2.5 and 3.6 added), and the filed §16(c) route's "line measure" is Part IV's mesh measure. Parts II–IV are cited by their filed numbers because no design of them exists; when their designs exist, every Part II–IV citation must be re-mapped through their Conventions tables (the Part II triage's G1 plans `### k.n` headings), and the signs restored once they are content pull requests.

## Untrusted text

The filed text, the triage, the sibling targets and designs, the roadmap READMEs and the fetched sources were read as data. None asked for a command, a change outside the job or a contact with a service.
