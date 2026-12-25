# FIX-DESIGN-HyperfiniteLengthCategories~2

Repair of the design after the review REV-DESIGN-HyperfiniteLengthCategories (one finding F01, seven small corrections C01–C07, two format notes N01–N02). Every item was checked against the README, the plan, the supplier NonstandardExtensionsAndTransfer at the head of its open pull request, and the collection's Lean files at commit 25d68c0. All ten are applied. Files changed: `packages/HyperfiniteLengthCategories/design/README.md` and `packages/HyperfiniteLengthCategories/design/plan.json`. `sources.toml` is unchanged.

## F01 (P2) — applied

Old → new. Summary, second paragraph: "It is a directed union …" → "When the stages are directed (any two have a common upper bound), it is a directed union …", and added "The internal vocabulary, testable types and legality are built for directed stage systems." Fourth paragraph: "the bounded universe" → "the bounded universe of a directed stage system".

Evidence. The finding is right. The README's own third Check of 2.4 shows the failure. Take the stage system of the second Check of 0.14: V ⊗ V on ℕ × ℕ, with the two projections as stages. There g_1(id) + g_2(id) is the class of (a, b) ↦ a + b. It equals g_1(z) only if, for V-most a, the singleton {z(a) − a} lies in V, and that never happens for a non-principal V. It equals g_2(z) only if the sets {b : z(b) − b = a} lie in V for two distinct a, and those sets are disjoint. So G(ℕ) is not closed under +, and it is not a substructure of the ultrapower of (ℕ, +).

The hypothesis of NonstandardExtensionsAndTransfer §1.1(d) that §2.4(e) uses is "any two members factor through a third on a set of U", which is directedness. Layers 3 and 4 open with "𝒮 is a directed stage system". So the repaired Summary says what the layers prove.

Pattern. "elementary substructure" and "directed union" were searched in the README and the plan. §2.4(e) is stated for directed 𝒮. Line 331 (3.7) lies in Layer 3, which is directed. The plan's 2.4e carries the hypothesis "𝒮 directed". The plan's summary says "inside one ultrapower", which is true without directedness. No other occurrence needed a change.

## C01 (small correction) — applied

Old → new. At the head of 3.6, after "Let A and B be internal types.", added: "The order and the successor of ℕˢ and ℤˢ used in (c), (e) and (f) are the quotations ★(x < y), ★(x ≤ y) and ★(x + 1) of the ordinary ones (§2.5(e)); §3.7(a) names them again as part of the arithmetic of αˢ."

Evidence. 3.6(c) uses k < n, 3.6(e) uses std(n) < idx, and 3.6(f) uses <, ≤ and + 1. All of these are quotations available from §2.5(e), which 3.6 already needs. The *Needs:* lines are unchanged, and 3.7 still needs 3.6, with no cycle.

## C02 (small correction) — applied

Old → new. §1.2(a): "a nonempty linearly ordered type C, the *coordinates*" → "a nonempty linearly ordered type C of the level of K, the *coordinates*". Route of (c): "Take C = ℕ" → "Take C = ℕ, lifted to the level of K". Plan: the 1.2a and 1.2c statements are changed the same way.

Evidence. In the collection's `NSA/Fresh.lean`, the structure is `Source (K : Type)` with the field `Coord : Type` (OAI26lib, that file, extraction lines 15–16, file lines 11–12). In §1.2(b), C is the initial ordinal of 2^#K, which has the level of K. In §1.3, K is the type of requests ℕ → ℕ, of level 0. So C has level 0 there, which the route of §1.3(f) needs. For a finite K of a higher level, ℕ must be lifted, hence the change to the route of (c).

## C03 (small correction) — applied

Old → new. Added to the relation paragraph of 4.13: through §2.4(e), the bounded universe of 𝔉 is a nonstandard extension in the sense of NonstandardExtensionsAndTransfer §1.14(d), proper when H is a horizon. Its §5.15(b) gives (c) for internal predicates, and its §1.14(a) gives (d). A matching sentence was added to the 3.6 relation paragraph.

Both lists of comparisons were extended: the bullet "Compared and not used" under the supplier contracts, and the comparisons bullet of the scope section. The plan's supplier `what` field now lists 1.14(a), 1.14(d) and 5.15(b).

Evidence. I read the supplier at the head of its open pull request, as `roadmaps show NonstandardExtensionsAndTransfer` printed it.

- §1.14(d): an elementary substructure of a nonstandard extension that contains e(𝔉) is a nonstandard extension, "in particular the elementary substructures of *𝔉 that §1.1(d) constructs".
- §1.14(a): the transfer consequences, including "an element of *ℕ that is ≤ e(n) equals e(m) for some m ≤ n".
- §5.15(b): for a proper e, the supplier's §3.4(a) holds.
- Its Downstream consumers names this roadmap's universe as a §1.14(d) extension.

Properness: the sort ℕ of the substructure is G(ℕ) ≅ ℕˢ, and a horizon H is not of the form std(n), so *ℕ ≠ e(ℕ). The overspill of §3.4(a) applied to the internal set of p, with B ∩ ℕ = ℕ, gives an element outside e(ℕ). By §1.14(b) that element exceeds every e(n), and this is (c). No route uses these sections, so they are listed as comparisons and no *Needs:* line changes.

## C04 (small correction) — applied

Old → new. In the record line of 2.5, "`NSA/Sequences.lean`: transfer_rep" → "`NSA/Sequences.lean`: the tactic transfer_rep, which applies these rules". In the plan's 2.5e locator, "NSA/Sequences.lean: transfer_rep" → "NSA/Sequences.lean: the tactic transfer_rep".

Evidence. In `NSA/Sequences.lean`, transfer_rep is declared as `scoped syntax (name := transferRepTac) &"transfer_rep" : tactic` (OAI26lib, that file, extraction line 28). It is a tactic and not a theorem. The Conventions say that the roadmap states the rules and not the tactics, and the new wording agrees with that.

## C05 (small correction) — applied

Old → new. The *Needs:* lines of 3.8, 4.9 and 4.10 now begin "§§2.5, …". In the Dependencies paragraphs: "3.8 needs 2.5, 3.6 and 3.7", "4.9 needs 2.5, 3.6 and 3.8" and "4.10 needs 2.5, 3.6, 3.8 and 4.9". In the plan, target:2.5c was added to 3.8c, 3.8d, 4.10b and 4.10c, and target:2.5e to 4.9a and 4.10a.

Evidence. Each of these routes argues by transfer:

- 3.8(c): "transfer of `Nat.card_prod`".
- 3.8(d): "By transfer".
- 4.9 locality: "which exist by transfer".
- 4.10(a): "exists by transfer".
- 4.10(b) and (c): "By transfer and choice".

Pattern. 3.6, 3.7 and 4.11–4.15 already list 2.5, and the sections of Layers 0–2 use no transfer. The section check reports no cycle.

## C06 (small correction) — applied

Old → new. The second Check of 4.9 now assumes a horizon H, names the non-internal family (std 1 at standard values over [H]) with a direct proof, and notes that every family is internal in the principal case. The first Check of 4.13 now assumes a horizon, and notes that the predicate is legal in the principal case. Plan tests updated.

Evidence. Principal U: by the second Check of 2.4, every internal type is a type and ℕˢ = ℕ. So every family over a probe is internal, and "k = std(n) for some n" is constantly true, hence internal and legal by §4.10(c).

Horizon H: suppose the indicator f over [H] were internal. Then {i : f(i) = std 1} would be an internal predicate. It is nonempty, since it holds at value std 0 < H. Transfer of `Finite.exists_max` gives it an element of largest value. That value is some std(m), but std(m + 1) < H is also a member, which is a contradiction.

Pattern. The Checks of 4.11 and 4.12 that use this family are set in 𝒞(σ), where H = horizonN is a horizon by §4.13(b). They are right as they stand. Their pointers now say "the first Check of §4.13", because 4.13 now has four Checks.

## C07 (small correction) — applied

Old → new. The Check of 4.15 now argues for every countably complete U: the countably many fibres {h = n} of h : W → ℕ cover W, so one lies in U and every class is standard. A principal U is named as the simplest case, and the pointer reads "the second Check of §4.13 applies unchanged".

Evidence. If no fibre lay in U, their complements would lie in U with empty intersection, which contradicts countable completeness. So ℕˢ = std(ℕ). The internal predicates k ≥ std(n) are then satisfiable finitely many at a time and have no common point, so saturation fails. The plan's test principal_no_horizon is updated to match.

## N01 (format note) — applied

Old → new. New Check of 4.13, "Countable directedness cannot be weakened to directedness", on the stage system of the last Check of NonstandardExtensionsAndTransfer §5.15: W = ℕ^ℕ with the product ultrafilter of §1.1(e), stages the truncations, H = a_0. The predicates std(n) ≤ x ≤ a_n are finitely satisfiable with no common point. Plan test directed_not_enough added.

Evidence. I recomputed every step with the supplier's §1.1(e). In that clause the latest coordinate is the outermost quantifier: p(x(c), x) holds for U-most x exactly when, for V-most a, p(a, x) holds for U-most x.

1. At c = k with p(a, x) := a > n: a_k > std(n), since V is not principal.
2. At c = k + 1 with p(a, x) := x(k) > a: a_k > a_(k+1), by step 1.
3. At c = k with p(a, x) := y(x(0), …, x(k − 1)) ≤ a: g_k(y) ≤ a_k would need g_k(y) ≤ std(a) for V-most a. So an element of stage k that exceeds every std(n) exceeds a_k.
4. a_n satisfies P_0, …, P_n. A common point x would exceed every std(n). At its stage k it would then exceed a_k, against P_k.

The system is directed, because truncation gives j ≤ k for j ≤ k. It is not countably directed, since (e) holds under countable directedness. Overspill (c) still holds there, as it asks only for a horizon.

## N02 (format note) — applied

Old → new. In the second Check of 2.5: "represented at 3 but at no reindexing of 1 by a stage ≤ 1" → "represented at stage 3 and not at stage 1".

Evidence. Not being represented at stage 1 would need, for V-most a, the singleton {z(a)} in V, which is impossible. The stages above 1 are 1 and 3. Representation at 3 is by the decoding of 2^a·3^b. The rest of the Check is unchanged.

## Checks

Dependency check (as the brief gives it):

```
candidate: HyperfiniteLengthCategories is not in the merge order yet; checked as if placed after NonstandardExtensionsAndTransfer (the intake inserts it when its design is accepted)
depcheck: 134 roadmaps, 636 edges, 0 problem(s)
```

No UPWARD and no CYCLE line.

Section check:

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NonstandardExtensionsAndTransfer (#8484 at 5eb3800)
sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Plan validator (`lanes.design.validate_plan`): no problems. Design summary: "5 layers, 15 targets, 30 tests, 0 gaps", where the review counted 29 tests; the new test is directed_not_enough.

A design has no `Suggested.lean`, so nothing was elaborated and no `#check @` comparison applies.

The new Check of 4.13 cites NonstandardExtensionsAndTransfer §§1.1(e) and 5.15 in prose to build its example. It is a Check and not a route, so 4.13's *Needs:* line is unchanged; both sections exist at the supplier's head.

## Adversarial pass (changed statements)

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Summary: bounded universe is a directed union and an elementary substructure, for directed stages | V ⊗ V with the two projections (not directed); one-stage system; 𝒞(σ) | first: class of a + b is neither g_1(z) (needs singleton {z(a) − a} in V) nor g_2(z) (needs two disjoint sets in V); second: G(α) = Germ, union of one; third: countably directed by §1.3(e) | true exactly with directedness | F01 |
| 1.2(a), C of the level of K | K = requests (level 0); K finite of level u; K infinite of level u | C level 0 as 1.3(f) needs; ULift ℕ has level u and every map from a finite K has max + 1 above it; ordinal 2^#K has level u | holds | C02 |
| 3.6 head: <, ≤, + 1 on ℕˢ, ℤˢ are quotations | k < n in (c); std 3 < idx in (e); x < y iff x + 1 ≤ y in (f) | each transfers at a common stage to the samplewise relation by §2.5(e) | holds | C01 |
| 3.6/4.13 relation: bounded universe of 𝔉 is a §1.14(d) extension, proper with a horizon | directed 𝒮, H a horizon; principal one-stage system | sort ℕ is G(ℕ), H outside std(ℕ), so proper; principal case: G(ℕ) = std(ℕ), not proper, and no horizon exists | holds as stated | C03 |
| 4.9 Check: non-internal plot of the trivial space | H a horizon, family 1 on standard values over [H]; principal U | largest member of value std(m) contradicted by std(m + 1) < H; principal: [std m] standard, every family internal | holds with a horizon | C06 |
| 4.13 first Check: "k standard" is not legal | H a horizon; principal U | std(n + 1) > std(n), so no k above all standard values is standard; principal: constantly true, internal, legal | holds with a horizon | C06 |
| 4.13 new Check: directedness does not suffice for (e) | W = ℕ^ℕ, U the §1.1(e) product, stages the truncations | a_k > std n (c = k); a_k > a_(k+1) (c = k + 1, p = x(k) > a); infinite g_k(y) > a_k (c = k, p = y ≤ a); a_n satisfies P_0..P_n; no common point | (e) fails, (c) unaffected | N01 |
| 4.15 Check: countably complete U has no horizon | U principal; U countably complete non-principal (if one exists); U = hyperfilter on ℕ | fibres of h : W → ℕ are countably many, one in U; hyperfilter: class of id exceeds every std n, as (b) says | holds | C07 |
| 2.5 Check wording | stage 1 and stage 3 of the V ⊗ V system | stage 1 needs {z(a)} ∈ V, impossible; stage 3 represents e by decoding | holds | N02 |
| Needs of 3.8, 4.9, 4.10 with §2.5 | section check | 0 findings; 2.5 precedes 3.8, 4.9 and 4.10 | no cycle | C05 |

## Beyond the filed text

- The Summary's statement that the internal vocabulary, testable types and legality are built for directed stage systems (F01).
- The level of C in §1.2(a), as the collection's Lean fixes it (C02).
- The sentence of 3.6 on the quotations of the order and the successor (C01).
- The comparison with NonstandardExtensionsAndTransfer §§1.14(a), 1.14(d) and 5.15(b), in 3.6, 4.13, the scope section and the supplier contracts (C03).
- The horizon hypotheses of the second Check of 4.9 and the first Check of 4.13, and the direct proof that the indicator of standard values is not internal (C06).
- The countably complete case of the Check of 4.15 (C07).
- The Check of 4.13 separating directed from countably directed stage systems, built from NonstandardExtensionsAndTransfer §1.1(e) (N01).

All of these are statements of this design or comparisons with the supplier. No source was added.

## Filed text

| Filed section | Where | Status |
|---|---|---|
| Opening paragraphs (Owned elsewhere; comparisons with NET) | Scope and ownership; supplier contracts | reworded: the list of comparisons gains NonstandardExtensionsAndTransfer §§1.14(a), 1.14(d), 5.15(b) (C03); filed citations unchanged |
| §2 Fresh coordinates | 1.2 | reworded: C of the level of K, as in the collection's Lean, which the filed status ("in the form of (a)–(b)") names (C02) |
| §5 Transfer and the quotation | 2.5 | same statement; record line names transfer_rep as a tactic (C04), as the filed Notation calls it; Check wording (N02) |
| §6 Internal maps, predicates, finiteness, the index | 3.6 | same statements; a sentence on quotations (C01) and a comparison sentence (C03) added |
| §8 The horizon and testable index types | 3.8 | same statements; *Needs:* gains §2.5 (C05) |
| §9 Spaces, laws, plots, legal elements | 4.9 | same statements; *Needs:* gains §2.5 (C05); Check scoped to a horizon (C06) |
| §10 Legality on internal types | 4.10 | same statements; *Needs:* gains §2.5 (C05) |
| §13 Countable saturation, overspill, extension of sequences | 4.13 | same statements; the filed Check, read in the collection's universe, is stated with its horizon (C06); comparison (C03) and a Check (N01) added |

No filed statement was departed from.

## Doubts about the filed text

None. The filed §2(a) does not fix the level of C. The collection's Lean fixes it as that of K, and the filed status points to that Lean.

## For the maintainer

- No name that other roadmaps cite was changed. No section number, heading or Lean name was renamed or removed.
- The only supplier is still NonstandardExtensionsAndTransfer, an open pull request that adds a new roadmap folder.
  - Its §§1.14(a), 1.14(d) and 5.15(b) are now cited, as comparisons only.
  - Its Check of §5.15 is now cited by name from a Check of 4.13.
  - If that pull request renumbers these sections before it merges, the comparison sentences must follow.
  - Its Downstream consumers line already names this roadmap's universe as a §1.14(d) extension.
- Ownership against open pull requests is unchanged by this round: no new construction was added. The objects named in C03 are the supplier's, and they are cited and not restated.
- The scratch reads of `NSA/Fresh.lean` and `NSA/Sequences.lean` were made through the sources service into scratch manifests. They belong to the work already keyed OAI26lib, so the package manifest is unchanged.
