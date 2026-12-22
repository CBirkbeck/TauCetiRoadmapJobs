# FIX-DESIGN-NoPatchRuleByDiagonalizationPartV~3

This round settles one review, REV-DESIGN-NoPatchRuleByDiagonalizationPartV~2 of 815997a. It has one finding (F01) and no small corrections or format notes. No file of the package changed: `packages/NoPatchRuleByDiagonalizationPartV/design/README.md`, `design/plan.json` and `sources.toml` are as they were.

## F01 (P2) — not actionable in this package: it asks for NoPatchRuleByDiagonalizationPartIV to become an admitted earlier supplier, that is, for its open board design to be accepted and inserted into the merge order before this roadmap. Part IV's own review and the intake decide that; no edit of this package can

No change. The review asks to keep the filed ownership and the Part IV citations, and they are kept. Its alternative, moving ownership, is rejected. It would restate here 15 sections of Part IV's design (§§1.3–8.1). Part IV owns them, Parts IX and X cite them too, and the filed text cites Part IV for them.

**Why no edit of this package settles it.** The finding is right that Part IV is not yet an eligible supplier. No line of this README can change that:
- Part IV's design is the open board pull request "[Design] NoPatchRuleByDiagonalizationPartIV: submission", at head 80f3dbc (its FIX-DESIGN~3).
- Its two reviews (REV-DESIGN~1 and ~2) asked for changes. The second had a single finding, the padding Check of its 4.1, and FIX~3 repaired it.
- Neither the job's `merge-order/ORDER.txt` (548 lines) nor board main's (549 lines, Part II at line 549) lists Part IV. Content main and the open content pull requests do not have it either.

Admitting a design and inserting it into the order is the intake's work, after Part IV's review accepts it. That is a merge-order placement, which the brief puts outside the package.

**Why the ownership is not moved.**
- *The filed text.* Its statement and its "Owned elsewhere" cite Part IV §§1–3, §4(a), §7(c), §7(d) and §8(a), which are Part IV's §§1.x–3.x, 4.1, 7.3, 7.4 and 8.1. Under "Citations as filed" these citations stay.
- *Part IV owns them.* Its Scope owns the calculus of the bit language, emissions, pairwise lifting with permissions, image tests and padding, and the order of monomials. Its Downstream consumers name this roadmap for exactly "Layers 1–3, 4.1, 7.3, 7.4 and 8.1", and Parts IX and X for overlapping sections.
- *A copy would be a second owner.* A copy here would break "imported by name and section, never planned again". The review's note for the human reviewers asks for Part IV's admission "without duplicating its mathematics".

This is not a supplier gap. Every statement used is stated, with hypotheses covering the use, by Part IV's design at its current head (table below). Only its admission is pending.

**The acceptance witness the review names (7.3), checked at Part IV's head.** Part IV §7.3 (head 80f3dbc) takes:
- a presentation c of Ξ;
- a predicate R of cost k ≥ 1 at width w;
- q ≥ max(4, w) and n ≥ ⌈log₂((len c + k)²)⌉ + 2q.

It gives a table P : {0, 1}^n → {0, 1} and helper words H with P(Q_i(x, y)) = 1 for every i if and only if R(x) and H(x) = y, and each Q_i is easy at the cost of x and y.

Here the instance is:
- Ξ = data and R = legality, so k = k̄ = B(10^700) ≥ 1, at width w = q̄ (7.2);
- q = q̄ = B(30000), which is at least max(4, q̄) because 4 ≤ B(30000) (0.5);
- n = L, with ⌈log₂ κ⌉ + 2q̄ ≤ L and κ = (ℓ_D + k̄)² (0.3).

Then P is the input x of 7.3, and its scripts are H. The hypotheses cover the use.

**Simulated admission.** The review asks to rerun both checks against an order and a supplier head that include Part IV. Both were rerun in scratch, without touching the content checkout or the merge order:
- *Content.* A shared clone of content at 3f88161, with one local commit adding two roadmap folders: Part II's board-main design and Part IV's design at 80f3dbc.
- *Order.* Board main's order, with Part IV inserted where the intake would put it, right after its last supplier BooleanCircuitsAndBitArithmetic (line 547). Its Needs lines cite only ArithmeticTensorPricesPartII (line 521), NoPatchRuleByDiagonalization (526) and BooleanCircuitsAndBitArithmetic.
- *Results.* The dependency check places this roadmap after NoPatchRuleByDiagonalizationPartII with 0 problems (75 roadmaps, 268 edges). The section check gives 0 findings, against 40 on the real content (outputs under Checks).

So once Part II and Part IV are on the record, every citation of this README resolves, 7.3 to Part IV §7.3 among them, and there is no UPWARD or CYCLE line.

No Needs line of Part IV cites this roadmap. Part V appears there only in its Downstream consumers and in one prose bullet of its Scope, so the new edges close no cycle.

## Citations of NoPatchRuleByDiagonalizationPartIV, checked at its design head 80f3dbc

Between a71aa130f, the version the review read, and 80f3dbc the README differs in one line: a Check of Part IV 4.1, "padding needs a coordinate", now gives the case C empty with Σ nonempty. The statement of 4.1 did not change.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions | NoPatchRuleByDiagonalizationPartIV §2.1 | yes, `### 2.1 Constructions` | yes | signed integers |z| ≤ 2^m on m + 2 digits; products, families, options, sums |
| Conventions | NoPatchRuleByDiagonalizationPartIV §2.2 | yes, `### 2.2 Fastness of the constructions` | yes | family over I at #I·(k + 1), which gives tr(k; h, d) = (d + 1)(2^h(k + 1) + 1) |
| Conventions | NoPatchRuleByDiagonalizationPartIV §3.5 | yes, `### 3.5 Orders of codes` | yes | ν(y) = Σ c(y)_i·2^i is injective |
| 0.1–0.5 | NoPatchRuleByDiagonalizationPartIV §8.1 | yes, `### 8.1 The order of monomials` | yes | (b), case n = n′, b < b′, t < h, e ≤ h, at h = 10^5000 |
| 2.5 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.5, 1.8 | yes, all four | yes | connectives k + l + 1, selector k + l + m + 1; ∀ at #I·(k + 1); composition; equality len c·(k + l + 2) |
| 3.1, 4.1 | NoPatchRuleByDiagonalizationPartIV §§2.1, 3.5 | yes | yes | sum presentation of addresses; numbers injective, so the order is linear |
| 3.4 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.4, 1.8, 2.2, 3.3, 3.4, 3.5 | yes, all seven | yes | product fastness; signed fast at 7n + 37; code order at (len c + 3)(k + l + 3); bounded sums and equalities |
| 4.2, 7.3 | NoPatchRuleByDiagonalizationPartIV §7.3 | yes, `### 7.3 Permissions at short addresses` | yes | k ≥ 1, q ≥ max(4, w), n ≥ ⌈log₂((len c + k)²)⌉ + 2q; P and H; Q_i easy |
| 4.5 | NoPatchRuleByDiagonalizationPartIV §§1.3, 2.2, 2.3, 3.3, 7.3 | yes, all five | yes | product of factors in {−1, 0, 1} at #t·2(k + 6); easy maps into products; requests easy |
| 5.4 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.8, 2.2, 3.3, 7.4 | yes, all five | yes | extension by 0 off the image of an easy injection with an easy inverse; equality with a constant |
| Layer 7, 7.1 | NoPatchRuleByDiagonalizationPartIV §4.1 | yes, `### 4.1 Monotonicity, pullback and padding` | yes | exactly k slots when C is not empty; Layer 7 adds a coordinate first |
| 7.1, 7.2 | NoPatchRuleByDiagonalizationPartIV §7.4 | yes, `### 7.4 Images and padding` | yes | padding injective and easy; test of an image |
| 7.2 | NoPatchRuleByDiagonalizationPartIV §§1.3, 1.8, 2.3, 3.3 | yes, all four | yes | selector, equality with a constant, easy maps into products, negation under a bound |
| Exact supplier contracts | NoPatchRuleByDiagonalizationPartIV §2.4 | yes, `### 2.4 Tests of codes` | yes | the tests of codes in the §§2.1–2.4 contract; no Needs line here cites it, and Part IV's §§2.2 and 7.4 use it |

## Adversarial pass on the uses re-checked

No statement of this README changed. Each use of a Part IV section was recomputed against that section's text at 80f3dbc.

| statement | instances tried | values computed | result | change |
| --- | --- | --- | --- | --- |
| 7.3 from Part IV §7.3 | k = k̄ = B(10^700); w = q = q̄ = B(30000); n = L = B(10^6) | k̄ ≥ 1; max(4, q̄) = q̄ since q̄ = 2^(30000T) ≥ 4; ⌈log₂ κ⌉ + 2q̄ ≤ B(1) + 2B(30000) < B(30001) ≤ B(10^6) = L | hypotheses hold | none |
| Layer 0 route from Part IV §8.1(b) | grades (0, i₀, 2, C) and (0, j, 0, 1) with C < 10^2003, i₀ < j; toy tower h = 3, T = 4, B = 64, N = 64³ with (0, 1, 2, 3) and (0, 2, 0, 1) | case n = n′, b < b′: t = 2 < h, e = C ≤ 10^5000, e′ = 1; toy values 3·16·64 = 3072 < 4096 | case applies | none |
| Layer 7 from Part IV §4.1 | soup with no coordinate; C = ∅ and Σ = one point | after adding a coordinate C ≠ ∅; with C = ∅ there are 0 maps Σ → C, so no slot has a destination | the hypothesis C ≠ ∅ is met | none |
| Conventions, numbers from Part IV §3.5 | span = 0: amounts 1 and −1 | codes 10 and 11; ν = 1 and 3 = 2^(0+2) − 1 | agrees with the README's witness 2^(span+2) − 1 | none |
| Conventions, tr from Part IV §2.2 | (h, d, k) = (0, 0, 0) and (1, 1, 0) | formula 1·(1 + 1) = 2 and 2·(2 + 1) = 6; by the family rule twice: 1·(1 + 1) = 2 and 2·(2·1 + 1) = 6 | agrees | none |
| 2.5 ck from Part IV §§1.3, 1.4, 1.8 | ℓ = 1, k = k′ = 0, h = 0, d = 1 | initial 1·(1·2 + 1) = 3; layer 1·(1·(0 + 0 + 2) + 1) + 1 = 4; one ∧: ck = 3 + 4 + 1 = 8 | agrees | none |
| 0.1 from Part IV §3.4 | pins {0, …, D}, D = 2^(2L) | fast at 3(⌈log₂(D + 1)⌉ + 3) with ⌈log₂(D + 1)⌉ = 2L + 1 | matches the first inequality of 0.1 | none |

`Suggested.lean` does not exist at the design stage, so no `#check` or elaboration was run.

## Checks

The dependency check is the brief's command on the README, unchanged by this round:

```text
candidate: NoPatchRuleByDiagonalizationPartV is not in the merge order yet; checked as if placed after BooleanCircuitsAndBitArithmetic (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 266 edges, 0 problem(s)
```

It prints no UPWARD and no CYCLE line. The totals are not comparable with the review's 73/261, because the shared board and content states move between runs.

The section check is the brief's command. It prints the same 40 UNRESOLVED lines as the review, now against content 3f88161. There are 39 for NoPatchRuleByDiagonalizationPartIV and 1 for NoPatchRuleByDiagonalizationPartII:

```text
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:48: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:74: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:98: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:115: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:142: NoPatchRuleByDiagonalizationPartIV §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:300: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:300: NoPatchRuleByDiagonalizationPartIV §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:300: NoPatchRuleByDiagonalizationPartIV §1.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:300: NoPatchRuleByDiagonalizationPartIV §1.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:325: NoPatchRuleByDiagonalizationPartIV §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:325: NoPatchRuleByDiagonalizationPartIV §3.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §1.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §1.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §3.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:374: NoPatchRuleByDiagonalizationPartIV §3.5: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:406: NoPatchRuleByDiagonalizationPartIV §2.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:406: NoPatchRuleByDiagonalizationPartIV §3.5: no roadmap has that name
```

```text
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:416: NoPatchRuleByDiagonalizationPartIV §7.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:459: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:459: NoPatchRuleByDiagonalizationPartIV §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:459: NoPatchRuleByDiagonalizationPartIV §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:459: NoPatchRuleByDiagonalizationPartIV §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:459: NoPatchRuleByDiagonalizationPartIV §7.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:518: NoPatchRuleByDiagonalizationPartII §5.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:532: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:532: NoPatchRuleByDiagonalizationPartIV §1.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:532: NoPatchRuleByDiagonalizationPartIV §2.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:532: NoPatchRuleByDiagonalizationPartIV §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:532: NoPatchRuleByDiagonalizationPartIV §7.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:630: NoPatchRuleByDiagonalizationPartIV §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:630: NoPatchRuleByDiagonalizationPartIV §7.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:644: NoPatchRuleByDiagonalizationPartIV §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:644: NoPatchRuleByDiagonalizationPartIV §1.8: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:644: NoPatchRuleByDiagonalizationPartIV §2.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:644: NoPatchRuleByDiagonalizationPartIV §3.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:644: NoPatchRuleByDiagonalizationPartIV §7.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/NoPatchRuleByDiagonalizationPartV/README.md:654: NoPatchRuleByDiagonalizationPartIV §7.3: no roadmap has that name
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at bc4377d); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 40 finding(s) against 3f881611a266 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

All 40 lines have one cause: these two suppliers are board designs, not roadmaps on content main or in an open content pull request. Part II is accepted and in board main's order. Part IV's design is open (F01).

No README edit can clear these lines without dropping filed citations, which is the departure the review warns against. The section check prints no CYCLE, HELD, NO-NEEDS or UNSECTIONED line.

Simulated admission, as described under F01 (the same two commands, with `--content` the scratch clone and `--order` the scratch order):

```text
candidate: NoPatchRuleByDiagonalizationPartV is not in the merge order yet; checked as if placed after NoPatchRuleByDiagonalizationPartII (the intake inserts it when its design is accepted)
depcheck: 75 roadmaps, 268 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: NoPatchRuleByDiagonalization (#7807 at bc4377d); BooleanCircuitsAndBitArithmetic (#7729 at 9cb6560); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against eb15fb1ff64e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

`roadmaps resolve` (the worker's citations list) also flags the Lean name `Nat.testBit_two_pow_mul_add` in 1.3. That is a false positive. The theorem is in Lean core at the pinned toolchain v4.37.0-rc1, `Init/Data/Nat/Bitwise/Lemmas.lean` line 721, in namespace `Nat`: `testBit (2 ^ i * a + b) j` is `testBit b j` for j < i and `testBit a (j − i)` otherwise, when b < 2^i. That is the use in 1.3. `Nat.testBit_xor` is at line 658 of the same file.

## Maintainer notes

- **Order of intake.** This roadmap's intake has to follow Part IV's. Part IV's last supplier is BooleanCircuitsAndBitArithmetic, so it will be inserted right after it. This roadmap is then placed after NoPatchRuleByDiagonalizationPartII, its last supplier in that order.
- **If Part IV renumbers.** All 15 Part IV ids cited here match Part IV's head 80f3dbc. If a later round of Part IV renumbers any of them, the citations here must follow. Its Downstream consumers list the same ids for this roadmap.
- **If F01 is re-raised.** The finding is marked not actionable with the reason above, so a re-raise goes to a human. That matches the review's own note for the human reviewers.
- **No names changed.** No section of this roadmap was renumbered, added or removed.
- **The review's question about the formal statements** (Conventions, "Formal statements") is answered at the package stage. Some headlines need only native carriers: 1.1, 2.2, 2.4, 3.2, 6.1 and 6.2(iii) use arrays indexed by `Fin (2 ^ b)`, Boolean words and `Multiset`. Others need the soups, hosts and derivability of NoPatchRuleByDiagonalization and ArithmeticTensorPricesPartII §8.1: 7.5 and 8.1. Whether a short native restatement of those carriers is possible, or the docstring names 7.5 and 8.1 as not statable at the pins, is decided there. This round changed nothing for it, since the review made it a question, not a finding.
- **Scratch only.** The scratch clone used for the simulation was deleted after the run. The content checkout and the merge-order file were not touched.

## Beyond the filed text

Nothing added in this round.

## Filed text

none touched
