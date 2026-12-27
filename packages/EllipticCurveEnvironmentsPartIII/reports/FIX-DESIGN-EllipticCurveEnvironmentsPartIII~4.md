# FIX-DESIGN-EllipticCurveEnvironmentsPartIII~4

This round repairs the design (`packages/EllipticCurveEnvironmentsPartIII/design/README.md`) against the
review REV-DESIGN-EllipticCurveEnvironmentsPartIII~3 (claude, head 25080d5). The review has one finding
(F01, P2), one small correction (C01) and four format notes (N01–N04). F01 is right and applied. N01–N03
are applied. C01 is applied differently, and N04 cannot be applied at this stage (reasons below). No
numbered statement changed: the edits are three supplier-contract bullets, one Check, two route
sentences and one item of "Relation to the manuscripts". `design/plan.json` and `sources.toml` are
unchanged.

## F01 (P2) — applied

Three contract bullets now carry n ≥ 1.
- Mathlib (2.9): "ℂ has exactly n n-th roots of unity" → "… for n ≥ 1".
- EllipticCurveEnvironments §1.1: "the grids G_n, with #G_n = n² and n·|P| ≥ 1 …" → "the grids G_n (n ∈ ℕ), and, for n ≥ 1, #G_n = n² and …".
- LocalDifferentsThroughEmbeddings §4.10: "1/n ≤ |n|_w ≤ n" → "… for n ≥ 1".

Evidence. The finding is right on all three lines.
- **Grids.** EllipticCurveEnvironments §1.1(b) (board package, the text of its open pull request)
  defines G_n for every n ∈ ℕ as the kernel of multiplication by n. Both clauses carry "For n ≥ 1".
  Without the guard, at n = 0 the bullet reads #T² = 0 and 0·|P| ≥ 1.
- **Integers at places.** LocalDifferentsThroughEmbeddings §4.10(a) (accepted board design, `origin/main`)
  has |n|⁻¹ ≤ |n|_w ≤ |n| only for 0 ≠ n ∈ ℤ. Without the guard, n = −1 gives −1 ≤ 1 ≤ −1, and n = 0
  divides by zero.
- **Roots of unity.** Mathlib `Complex.card_rootsOfUnity (n : ℕ) [NeZero n]`
  (Mathlib/RingTheory/RootsOfUnity/Complex.lean, line 132) assumes n ≠ 0. At n = 0 every unit of ℂ is
  a 0-th root of unity.

I took the guard n ≥ 1 from the Conventions, which already state "1/n ≤ |n|_w ≤ n for n ≥ 1". Every
use is at n ≥ 1:
- 1.1(g) and its route, where n ≥ 1 is a hypothesis;
- 1.2(c), where |n|_w = 1 forces n ≥ 1;
- 2.6, where N = 32d^32 ≥ 1;
- 2.9(e), where n ≥ 1 is stated.

Pattern search. I grepped the README for "n-th roots", "G_n", "#G", "1/n ≤", "n·|P|" and
"roots of unity", and checked every contract bullet that states an integer fact. The other occurrences
already carry the guard or hold at every n:
- Conventions, "1/n ≤ |n|_w ≤ n for n ≥ 1";
- `Complex.isPrimitiveRoot_exp`, "for n ≠ 0";
- §4.10, "|n|_w = 1 over p iff p ∤ n", true at n = 0, since |0|_w = 0 and p | 0;
- `Module.le_rank_iff`, which holds for every n : ℕ (Mathlib/LinearAlgebra/Dimension/Basic.lean,
  line 146);
- 1.1(c)–(e) and 1.2(d), which hold at n = 0 or are vacuous there because |0|_w = 0.

`plan.json` states these facts only inside targets that already have n ≥ 1 (2.9's hypotheses read
"I finite, n ≥ 1").

## C01 (small correction) — applied differently

README unchanged. DeligneWeightsAndPurity §0.20 is listed below under "Ids only an open revision defines", so the worker names its defining pull request in the merge-order paragraph. That pull request also adds GlobalAndLocalRegisters, which is earlier in the merge order.

Evidence. The review's alternative, citing only the Tau Ceti declaration, would drop the filed citation of item (vii):
- The filed route of §9 cites "GlobalAndLocalRegisters Part I §1, item (vii) added to
  DeligneWeightsAndPurity §0.5". The brief carries citations as filed, and follows a cited text to the
  name the board gave it.
- `roadmaps list` shows that the defining pull request is the GlobalAndLocalRegisters roadmap pull
  request. It adds that roadmap and §0.20 to DeligneWeightsAndPurity.
- No *Needs:* line names §0.20. 2.9 needs only the Tau Ceti declaration, so the dependency check has
  no edge to it.
- The overlap report lists the same id under "only an open revision defines".

The brief's rule for that case is that the report lists the id and the worker names it.

## N01 (format note) — applied

First Check of 3.14: "it reaches one with v(Δ) ≥ 12, which is not minimal." → "…, which is not minimal, the original equation having smaller v(Δ)." A minimal equation can have v(Δ) = 12. For example, y² + xy = x³ + p¹² has Δ = −p¹²(1 + 432p¹²), so v(Δ) = 12, and c₄ = 1 is a unit, so the equation is minimal.

## N02 (format note) — applied

Item 2 of "Relation to the manuscripts": "states that at infinity a nonzero point of order n is at distance at least a constant times 1/n from zero" → "bounds below, at the archimedean place, the distance to the origin of a nonzero n-torsion point by a fixed multiple of 1/n". The two forms are equivalent: a nonzero n-torsion point has order m | n, and c/m ≥ c/n. The new wording shares no run longer than two words with OAI26BSD §3.2.2.

## N03 (format note) — applied

- Route of 3.14: "the filed (b) and (c) keep that hypothesis" → "clauses (b) and (c) keep that hypothesis".
- Route of 4.16: "The filed (a) keeps its elementary route" → "Clause (a) keeps its elementary route".

No other "filed" remains in the README. `plan.json` keeps "as filed" in two hypothesis notes. That file is bookkeeping and not read as roadmap text.

## N04 (format note) — not actionable in this package: both suppliers are board designs only, and a signed id on a needs line breaks the section check

EllipticCurveEnvironmentsPartII and LocalDifferentsThroughEmbeddings have no folder on content main and no open roadmap pull request (`roadmaps list`). I probed a scratch copy whose 1.1 needs line cites "EllipticCurveEnvironmentsPartII §2.7; LocalDifferentsThroughEmbeddings §4.10". The section check then gave 2 blocking findings: "UNRESOLVED: … EllipticCurveEnvironmentsPartII §2.7: no roadmap has that name" and the same for LocalDifferentsThroughEmbeddings §4.10. The real README gives 0. Their ids stay signed in each layer's Dependencies paragraph. The package or the port can move them onto the needs lines once those suppliers have a pull request.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Contract, ECE §1.1 grids (new) | n = 0; n = 1; n = 2 with P = [(1/2, 0)] and [(1/2, 1/2)]; n = 3 with P = [(2/3, 0)] and [(1/3, 1/3)] | n = 0 excluded (G₀ = T² is infinite); #G₁ = 1, no nonzero P; #G₂ = 4, 2·(1/2) = 1 ≥ 1, 2·(√2/2) ≈ 1.414 ≥ 1; #G₃ = 9, 3·(1/3) = 1 (lift (−1/3, 0)), 3·(√2/3) ≈ 1.414 | holds for n ≥ 1 | F01 |
| Contract, LDTE §4.10 (new) | n = −1, 0 (excluded); n = 1; n = 12 over 3 and at an archimedean place; n = 2 over 2 | 1 ≤ 1 ≤ 1; 1/12 ≤ 1/3 ≤ 12; 1/12 ≤ 12 ≤ 12 (upper bound attained); 1/2 ≤ 1/2 ≤ 2 (lower bound attained) | holds for n ≥ 1; both bounds sharp | F01 |
| Contract, Mathlib roots of unity (new) | n = 0 (excluded); n = 1, 2, 3 | 0-th roots: all of ℂ^×, infinite; {1}; {±1}; {1, e(1/3), e(2/3)} | agrees with `Complex.card_rootsOfUnity` [NeZero n] | F01 |
| Uses of the three facts | 1.1(g) route; 1.2(c); 2.6 with ℓ = 11, k = 100; 2.9(e) with n = 2 | ρ < 1/n ≤ \|n\|_w at n ≥ 1; d < n² with \|n\|_w = 1 forces n ≥ 1 (\|0\|_w = 0); N = 32·11^3200 ≥ 1, so 1/N ≤ \|N\|_w; #μ₂ = 2 | every use is at n ≥ 1 | none |
| 3.14 first Check (N01) | y² = x³ + p over ℤ_p, p ≥ 5, scaled by u = p⁻¹; y² + xy = x³ + p¹² | v(Δ) 2 → 14, not minimal as 2 < 14; Δ = −p¹² − 432p²⁴, v = 12, c₄ = 1 a unit, so minimal | new wording true; the old could be misread | N01 |
| Comparison item 2 (N02) | order n against n-torsion; n = 6, P of order 3 | the bound c/3 ≥ c/6 | equivalent forms | N02 |
| 3.14 route sentence (N03) | 3.14(b), (c) as stated | both open "If 2 and 3 are units of R" | true | N03 |
| 4.16 route sentence (N03) | route of 4.16(a) | uses 3.14(e): 0 < #M̃(𝔽_p) ≤ 2p + 1, so \|a\| ≤ p | true | N03 |

## Checks

Dependency check (`gate --candidate … --only EllipticCurveEnvironmentsPartIII`):

```text
candidate: EllipticCurveEnvironmentsPartIII is not in the merge order yet; checked as if placed after ZerosOfEllipticLFunctions (the intake inserts it when its design is accepted)
depcheck: 174 roadmaps, 1016 edges, 0 problem(s)
```

Section check (`gate --sections … --name EllipticCurveEnvironmentsPartIII`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: EllipticCurveEnvironments (#9292 at 597216f); RankAndOrderOfVanishing (#7620 at 12317da); ZerosOfEllipticLFunctions (#7622 at a88d793)
sections: 0 finding(s) against d7fc9bad331a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

There is no UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line. This is a design, so there is
no `Suggested.lean` and nothing was elaborated. No *Needs:* line changed, so this design review owes no
citation table.

## Ids only an open revision defines

- DeligneWeightsAndPurity §0.20 (route of 2.9(a), Scope and ownership, the contract "From
  TauCetiRoadmap.DeligneWeightsAndPurity"). It is defined at the head of the GlobalAndLocalRegisters
  roadmap pull request, which adds the section to DeligneWeightsAndPurity. No *Needs:* line names it.

## For the maintainer

- The review asks which roadmap should own the absolute values of integers at places:
  EllipticCurveEnvironmentsPartII §0.17 or LocalDifferentsThroughEmbeddings §4.10. That question is for
  those two roadmaps. This design follows the filed text and cites LocalDifferentsThroughEmbeddings §4.10.
- No Lean name, section id or citation that another roadmap uses has changed.

## Beyond the filed text

Nothing new. The guards make three contract bullets agree with the suppliers and with the Conventions.

## Doubts about the filed text

none

## Filed text

| Filed section | In the roadmap | Status |
| --- | --- | --- |
| §14 | 3.14 (route sentence and first Check only) | reworded: "the filed (b) and (c)" → "clauses (b) and (c)"; statements unchanged |
| §16 | 4.16 (route sentence only) | reworded: "The filed (a)" → "Clause (a)"; statements unchanged |
| §18 | Relation to the manuscripts, item 2 | reworded; same content as the filed line ("at distance ≫ 1/n from zero at infinity") |
