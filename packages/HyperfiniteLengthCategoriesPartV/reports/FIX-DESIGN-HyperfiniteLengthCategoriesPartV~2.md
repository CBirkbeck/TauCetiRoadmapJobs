# FIX-DESIGN-HyperfiniteLengthCategoriesPartV~2

Repair of the design (`packages/HyperfiniteLengthCategoriesPartV/design/README.md`, `design/plan.json`) after the review REV-DESIGN-HyperfiniteLengthCategoriesPartV of f58a3da: one finding (F01, P2), five small corrections (C01–C05), one question for the author. `sources.toml` is unchanged.

## F01 (P2) — applied

The Check "A rack, and when it is a mint" of 3.13 is false for A empty: §3.13(a) asks a token rack to be a *nonempty* internal type (OAI26lib, `RankCircuits/Rich/Tokens.lean` line 25: field `ne : Nonempty T`). The adversarial pass found a second degenerate case in the same sentence: for an empty index type I the only internal maps into I have empty domain, so the mint condition is vacuous and every rack is a mint, while "every legal family into A over every internal J is internal" need not hold. So the "exactly when" also needs I nonempty.

Old → new: "For one internal type A of the probes' level, … T = A and get(i) the identity form a token rack … The rack is a mint exactly when …" → "For a nonempty index type I and one nonempty internal type A of the probes' level, let α(i) = A …; … a mint exactly when … (for the forward direction take f constant at one point of I) …", plus one sentence on why each nonemptiness is needed (A empty: no rack; I empty: every rack a mint). The plan's test `identity_rack` says the same.

Pattern: the other Check of 3.13 (an empty α(i) is not stocked) is right as written; §§2.10(b), 2.10(e), the Checks of 2.7 and 4.17 on empty index types and §3.14(c) (subobject types contain ⊥ and ⊤) carry the nonemptiness they need. No other occurrence.

## C01 (small correction) — not actionable in this package: the four parts are board texts that no tool can read by name, so the signs cannot be restored in a passing form

The review asks that the signs be restored "the day the parts can be read by name", and agrees that this cannot be done now. That day has not come. `roadmaps list` and `content/TauCetiRoadmap` show no HyperfiniteLengthCategories part on content main or in an open pull request. The parts' designs exist only as board branches (Part I `DESIGN-HyperfiniteLengthCategories`, Part II `DESIGN-HyperfiniteLengthCategoriesPartII`, Part III `DESIGN-HyperfiniteLengthCategoriesPartIII`, Part IV `DESIGN-HyperfiniteLengthCategoriesPartIV`). None is accepted, and none is in the merge order.

A scratch copy with `§` restored on all 21 Needs and Dependencies lines gave `sections: 82 finding(s)`. Every one was `UNRESOLVED: … no roadmap has that name`, for example `README.md:511: HyperfiniteLengthCategoriesPartIV §12: no roadmap has that name`. The bare form, with the full name before every id, gives 0.

Two further points:
- The re-mapping of the Part II–IV short forms §n to their designs' L.n ids depends on those designs being accepted, which is the intake's sequencing.
- The worry about this roadmap's own 1.1, 2.5–2.8, 3.11, 3.12 and 4.15 applies to an id that follows an earlier one after a single opener (`Name 1.3, 7.1`). Every bare citation here repeats the roadmap's name before each id (`HyperfiniteLengthCategories 3.6, HyperfiniteLengthCategories 4.9 and …`), which is the form the tools read as the other roadmap's.

## Small corrections applied

- **C02.** Check of 1.4 "The full clause is needed in (d)": "the fallback of §1.3(c), whose fullness fails" → "evaluation at blank, an observer with fullness False (Check of 1.2)". This witness exists for every parameter triple. The first Example of Layer 1 now opens "If ready fails, …".
  - Pattern: the second Example of Layer 2 ("For the fallback of §1.3(c) as ω …") made the same assumption. It now opens "If ready fails, …".
  - Already conditional, so left unchanged: the Check of 1.3 on the master oracle's fullness, the Summary's first headline and the last paragraph of the scope.
  - The plan's test `full_needed` follows the Check.
- **C03.** The route of 4.16(c) now reads: "∫ᴿ … against line(−b, b) (HyperfiniteLengthCategoriesPartIV §5(b)), the mesh measure of step 1/H on (−b, b], by the formula for cross of HyperfiniteLengthCategoriesPartIV §6(a) on the interval (−b, b] and the integral over (−b, b] of HyperfiniteLengthCategoriesPartIV §5(e)".
  - Sources checked: Part IV filed §5(b) defines line(a, b) as the transfer of the mesh measure with e = 1/H; §6(a) is the formula res(a)·h(⊤, ⊤) − res(b)·h(⊥, ⊥) + ∫_(a,b]; §5(e) says ∫_(a,b] f = ∫ᴿ f d line(a, b). OAI26lib `RankCircuits/Rich/Lift.lean` lines 26–27 integrate against `G.line (-b) b`.
  - Pattern, three more places:
    - the Conventions homonym sentence now names line(a, b) of Part IV §5(b) and separates it from the mesh mesh(a, b) of Part II §9(b) used in 2.10, which is a map onto [a, b] for a ≤ b;
    - the Part IV supplier contract now lists §§5(b), 5(e), 6(a), 7, 10(c), with the line measures;
    - the Part IV ownership clause of the scope now reads "the mesh measure and the line measures".
  - The plan's Part IV supplier note follows.
- **C04.** First Example of Layer 4: "the dimension, trace and d₁ of a rich family of flags fitting g, read on a petit family of charts at g, are two-way …" → "let v be a petit family of charts at g and X, Y rich families of flags on their carriers fitting g. The trace tr X(i), over, d₁ and pair are chart-small for v(i) (HyperfiniteLengthCategoriesPartIV §12(c)), and their readings on v(i) are two-way families in R_g, by 4.16(d) and 4.17(c)". Part IV filed §12(c) gives exactly this smallness for flags on the carrier fitting g. No dimension of a flag is claimed any more.
- **C05.** Summary, fourth headline: "of rich families of zones, subobjects and flags" → "of rich families of zones, of subobjects of a petit family of objects, and of flags". This matches §4.15(b) and OAI26lib `RankCircuits/Rich/Zone.lean` lines 111 and 114 (`twoway_dim`, `twoway_leak` take `Petit X`).

## The question for the author

Both cited Checks exist in the sibling designs, read on their board branches:
- Part I's design, §3.8, Check "Internally finite but not testable": [H^H] is not testable, as H^H ≥ H^(n+1) > H^n.
- Part II's design, §1.2 (filed §2), Check "The least scale": at ⊥, moderate means finite and tiny means infinitesimal.
- Part II's design, §2.6 (filed §6), Check "The least scale": R_⊥ = std(ℝ).

So the Check of 3.11 (citing HyperfiniteLengthCategories §3.8, Check) and the Check of 2.8 (citing the Checks of HyperfiniteLengthCategoriesPartII §§2 and 6 in short form) point at existing text. Nothing changed.

## Checks run

Dependency check, after the edits:

```
candidate: HyperfiniteLengthCategoriesPartV is not in the merge order yet; checked as if placed after SimultaneousArithmeticRealizationPartIV (the intake inserts it when its design is accepted)
depcheck: 137 roadmaps, 667 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check, after the edits:

```
sections: 0 finding(s) against 8a9057bb5f84 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

For the evidence on C01, the scratch copy with signs restored gave `sections: 82 finding(s)`, all "no roadmap has that name". The README was not changed.

`roadmaps resolve` reports only Parts III and IV as found nowhere. Both are board texts, read there. No Lean name was reported.

The README has no `Suggested.lean` at the design stage, so no elaboration was run.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 3.13 rack Check, A | A = ∅; A = {a} | ∅: no nonempty T = A, so no rack; {a}: get = id is onto, j ↦ t(j) internal ⇒ legal ⇒ live in the trivial space | false for A = ∅, true for A ≠ ∅ | "nonempty A" |
| 3.13 rack Check, I | I = ∅; I = {i₀} | ∅: internal f : J → ∅ forces J = ∅, so the mint clause is vacuous and every rack is a mint; {i₀}: f = const i₀ is internal, so mint ⇒ every legal x : J → A is internal, and the converse takes t = x | the iff fails at I = ∅ whenever some legal non-internal J → A exists; it holds for I ≠ ∅ | "nonempty I" + sentence |
| 1.4(d) Check | eval at blank, fullness False; t = {a} a fitting singleton; f = −1 at blank, 0 elsewhere | Good(t, w) ⇒ a ∈ w ⇒ w ≠ blank ⇒ f(w) = 0 ≥ 0; eval f = −1 < 0 | conclusion of (d) fails without full, for every triple (no use of ready) | witness replaced |
| 1.4(d) Check, old witness | triple (1, 2, 4), where ready fails (review row 1.2(d)); the collection's triple, where ready holds (`Particle/Ready.lean`) | ready false: the fallback is an observer of fullness "ready" = False, value −1; ready true: "ready" = True, and evaluation at blank is no observer of fullness True (Check of 1.2: a ∉ blank, σ(f) = −1 against support ≥ 0) | old witness missing when ready holds | as above |
| Layer 1 and 2 Examples | ready true / ready false | ready false: §1.3(c) gives the fallback; ready true: no such observer of fullness "ready" | needed the condition | "If ready fails" |
| 4.16(c) route | b = 3, step e = 1/H | line(−3, 3): support ⊆ (−3, 3], mass =ₐ 6, res(mass) = 6; constant density x gives 6x (Part IV §5(b)); formula res(−3)f(⊤,⊤) − res(3)f(⊥,⊥) + ∫_(−3,3] f(cut_t) (Part IV §6(a) at a = −3, b = 3) | matches `Lift.lean` lines 26–27 | wording |
| 4.16(c) on a constant flag | x = z = const_c, 0 < c < b, f(u, y) = dim u | cut_t = ⊤ for t ≤ c, ⊥ after: cross = res(−b)·dim⊤ − res(b)·0 + (res c + res b)·dim⊤ = res(c)·dim⊤, and Part IV §6(b) gives lift(const_c, h) = res(c)(h(⊤) − h(⊥)) = res(c)·dim⊤ | consistent | none |
| Conventions homonym | Part II §9(b) mesh(a, b); Part IV §5(b) line(a, b) | mesh(a, b)(i) = a + dial(i)(b − a) ∈ [a, b] for a ≤ b, onto; line(a, b) a measure with support in (a, b] | two different objects | sentence |
| Layer 4 Example | X = Y on a carrier, fitting g, rich | d₁(X, X) = 0, over(X, X) = 0 chart-small, read 0 = 0 two-way; tr X chart-small by Part IV §12(c) | consistent with the Check of 4.16 | rewritten |
| Layer 4 Example, old "dimension" | flags | Part IV filed §§7, 10, 12 define tr, over, d₁, leak, moment, pair and no dimension of a flag | old claim unsupported | removed |
| Summary headline 4 | subobjects of a non-petit X with rich U | dim U = dim U(zone) − dim den(X) (4.15(b) route); den(X(i)) need not be a rich zone family, and `twoway_dim` assumes `Petit X` | hypothesis needed | "of a petit family of objects" |

## Filed text

| Filed section | Where | Status |
|---|---|---|
| §4 | 1.4 | same; only the design's own Check of (d) changed (C02) |
| §13 | 3.13 | same; only the design's own Check changed (F01) |
| §16 | 4.16 | same: the route of (c) uses the filed "line measure" again, as line(−b, b) of Part IV §5(b) (C03). This replaces the earlier rewording to "mesh measure", which was not a slip |
| Preamble / Why it matters | Summary | Summary headline 4 gains "of a petit family of objects" (C05); no filed statement is changed |

## Beyond the filed text

- The nonemptiness of I in the rack Check of 3.13, which this round found to be needed.
- The Conventions' separation of line(a, b) (Part IV §5(b)) from mesh(a, b) (Part II §9(b)).
- Part IV §5(e) is now listed in the supplier contract, because the route of 4.16(c) uses it.

## Doubts about the filed text

None. The design report's statement that the filed "line measure" of §16(c) was a slip is withdrawn: the filed text names Part IV's line(a, b).

## For the maintainer

- No name, id or section that other roadmaps cite has changed. Every edit is to a Check, an Example, a route, the Conventions, the Summary, the scope or the supplier contracts.
- C01 stays open until Parts I–IV are readable by name. At that point:
  - restore the signs on the 21 Needs and Dependencies lines;
  - re-map the Part II–IV short forms §n to the ids their accepted designs give. Part II's and Part III's designs use L.n, for example Part II §6 → §2.6 and Part III §4 → §2.4.
- Ownership against open pull requests: no ownership-bearing text changed in this round. The review's overlap reading stands: NonstandardExtensionsAndTransfer §3.5(e) and HyperfiniteLengthCategoriesPartII §8(b) are comparisons only.
- No text read in this round asked for any action. Everything read was treated as data.
