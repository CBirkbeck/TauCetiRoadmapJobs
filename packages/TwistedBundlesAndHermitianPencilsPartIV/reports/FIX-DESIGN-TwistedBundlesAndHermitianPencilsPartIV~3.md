# Repair report: FIX-DESIGN-TwistedBundlesAndHermitianPencilsPartIV~3

Review answered: REV-DESIGN-TwistedBundlesAndHermitianPencilsPartIV~2. It has two findings (F01, F02, both P2), six small corrections (C01–C06) and one format note (N01). Files changed:

- `packages/TwistedBundlesAndHermitianPencilsPartIV/design/README.md`
- `packages/TwistedBundlesAndHermitianPencilsPartIV/design/plan.json`: the plan's tests, locator and prerequisites now match the README.
- `packages/TwistedBundlesAndHermitianPencilsPartIV/sources.toml`: the version note of OAI26lib now records the two library files read for C01, and is shortened to 591 characters (the worker's check). No entry was added.

A design has no `Suggested.lean`. So no Lean was run and there was no `#check` pass.

## F01 (P2) — applied

The finding is right. I read the supplier clause at the head of the RankGapsOnThickCrosses pull request (SchemeAndStackFoundations §0.34(e)). It asks for X "smooth of pure relative dimension n over a perfect field k". Its own Check explains why: over 𝔽₂(s), the fibre of F_*O at the origin of 𝔸¹ has dimension 4.

Computed here for a path's total space, which is smooth of dimension 3 over k (Part III §20.1: the base B is smooth of relative dimension 1):
- over 𝔽̄₂ with q = 1, the rank is 2³ = 8;
- over k = 𝔽₂(s), where [k : k²] = 2, it is 2³·2 = 16, not p^(3q) = 8.

- **2.3, second Check, old:** "… smooth of relative dimension 2 over its base curve: the total space is then smooth of dimension 3 over k, so F_q is finite and flat of rank p^(3q) …".
- **New:** "… over its base curve, over a perfect field k (as in 2.4, where k is algebraically closed): … rank p^(3q) …". This is followed by the 8 versus 16 values as a negative control.
- **plan.json:** 2.3 gains the matching test `multiplicity_perfect`.

The pattern, searched in the whole README (every "finite and flat", "rank p^", "p^(2"/"p^(3" and "perfect"):
- 3.1's Check already says "on a smooth surface over a perfect field".
- 10.3's Check says "over a perfect field".
- 10.5 has k perfect.
- 10.4's Check is the imperfect counterexample.
- 7.1, 9.1, 9.2 and 9.4 are stated for k algebraically closed.

No other place claims the rank over an imperfect field.

## F02 (P2) — applied

The finding is right. In the Dependencies of Layer 1, "the same section of its Layer 0" names no roadmap before "Layer 0". This roadmap has a Layer 0, so the phrase reads as this roadmap's own.

- **Old (3.1 and 3.2):** "SchemeAndStackFoundations §0.29 with the same section of its Layer 0" and "SchemeAndStackFoundations §3.3 and the same section of its Layer 0".
- **New (both):** "the section of SchemeAndStackFoundations Layer 0 on Frobenius on line bundles, thickenings and fibres".

The pattern:
- I searched every needs line and Dependencies paragraph for "its Layer", "same section", "there" and similar shorthands.
- The Dependencies of Layers 0, 2, 3 and 4 name SchemeAndStackFoundations before each `Layer`.
- "(§4.4 there)" in the Checks of 12.2 is prose in a Check, not a needs line or a Dependencies paragraph.
- "its Layer 2/3/7/EC.3" in 0.5, 0.6, 1.1, 5.2 and 7.5 follows the roadmap's full name in prose, not in a needs line.

No other shorthand is left.

## Small corrections and the format note

All were applied except C02, which asks for no edit. None is disputed.

- **C01.** 5.1's locator, `JetCompression/Support.lean` → `JetCompression/PanelCode.lean (Supports)`, in the README and in plan.json.
  - Checked by reading both files through the sources service. The structure `Supports`, with its fields `small` and `lift`, is at OAI26lib PanelCode.lean extraction lines 30–37.
  - `cost` and the theorem `supports` are at Support.lean extraction lines 26 and 39. Those belong to 5.2, which keeps Support.lean.
  - 5.1 agrees clause by clause with the structure:
    - (small) is `SmallSections` with the bound r·(d(s − j) + q.c);
    - (lift) asks Σ l ≤ d(s − j) − q.c, with natural-number subtraction.
- **C02.** No edit.
  - The unit ids follow main, as the rule for additions requires. SchemeAndStackFoundations §2.26 and HeightsRationalPointsAndObstructions §2.30 are free on main.
  - The worker's port renumbers them if RankGapsOnThickCrosses, a supplier that merges first, takes them. See "For the maintainer".
- **C03.** Conventions (ix) no longer plans to state 11.1 in the acceptance test.
  - New text: no headline (0.1–0.3, 5.3, 7.5, 12.1, 12.2) is statable at the pins, so the acceptance test states no theorem, and its docstring lists the missing carriers. 11.1, arithmetic of natural numbers, is no headline and stays a Layer 4 target.
  - Checked at the pins: Tau Ceti's Godement resolution (`TauCeti/Topology/Sheaves/Godement/Basic.lean`, `toGodement` on `X.Sheaf C`) is for sheaves on topological spaces. Neither library has panels, Gerb(X) or codes.
- **C04.** Both Layer 2 examples now open "Given Extract(k)".
  - The second also carries the rest of 6.2's hypotheses: "a panel supporting (q, c) with O_(D_m) good (c, 1)". 6.2 assumes support as well as Extract(k), and an example on an arbitrary panel lacked it.
- **C05.** 10.4's Check: "so for r ≥ 1 no neutral E …; for r = 0 both sizes are 0", in the README and in plan.json.
- **C06.** 9.2's route now explains why G′ is neutral on C_(j p^e, m p^e):
  - G is calm, so it is neutral on the D_(m p^e) of L;
  - ι_(j p^e) maps C_(j p^e, m p^e) into that D_(m p^e);
  - pullbacks of neutral bundles are neutral (charge f^*1 = 1), with module the pullback (RankGapsOnThickCrosses §2.3, pull-back of charge and (i)).
  - RankGapsOnThickCrosses §2.3 is added to 9.2's needs line, to the Dependencies of Layer 3 and to plan.json's prerequisites.
  - I chose §2.3 over 7.1: the step is the pullback of neutral bundles, which §2.3 states. 7.1 is already reached through 8.1.
- **N01.** 0.5's first Check: "For n = 3, an object T with an automorphism ζ₃ ∈ μ₃" → "For an object T with an automorphism ζ₃ of order 3". The weight −1 alternative now reads "ζ₃ acting by ζ₃⁻¹ = ζ₃² ≠ ζ₃". plan.json's `weight_one` test was reworded to match.

## Adversarial pass (statements added or changed)

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.3 Check, multiplicity (F01) | k = 𝔽̄₂, q = 1; k = 𝔽₂(s), q = 1; q = 0; product path over a smooth surface U.X | 𝔽̄₂: 2³ = 8 = p^(3q). 𝔽₂(s): fibre O_x/𝔪^[2] has k-basis of 2³ monomials, k acting through squares with [k : k²] = 2: 16 ≠ 8. q = 0: rank 1, multiplicity #I. Product path: U.X × 𝔸¹ smooth of dimension 3 over k; Fr_(q,j,m) is the base change of F_q (Conventions (iii)), so its rank is F_q's | true as corrected | perfect field added; values added as a negative control |
| Layer 1 Dependencies (F02) | the two sentences against the needs lines of 3.1 and 3.2 | the same supplier sections (SchemeAndStackFoundations §0.29 and §3.3, and the Layer 0 Frobenius section) on both | consistent | wording |
| 5.1 locator (C01) | `Supports` against 5.1 | small: bound r·(d(s − j) + q.c) on both; lift: Σ l ≤ d(s − j) − q.c on both, natural subtraction; quantified over r, fit M, j < q.m on both | agrees | locator |
| Conventions (ix) (C03) | each headline's carriers at the pins | Gerb(X) needs étale Godement cochains: Tau Ceti has Godement only on topological spaces; panels, codes, paths: absent | no headline statable | rewritten |
| Layer 2 example 1 (C04) | conic panel d = 4, χ(O_D) = 1; with and without Extract(k) | margin 2, cost(3) = 3·4 + 2 = 14 ≤ q.c; O_(D_m) good (3, 1): χ = 1 ≤ 12, H¹(O_(ℙ¹)(4n)) = 0 for n ≥ 3, free at the marks. 5.3 then gives rank 1; without Extract(k), 5.3 concludes nothing | true given Extract(k) | hypothesis added |
| Layer 2 example 2 (C04) | j = 1; j = 2 on the product path | j = 1: C_(1,m) = D_m, one copy, isomorphic codes. j = 2: O_(C_(2,m)) ⊃ τ·O with both layers O_(D_m), untwisted (3.1 Checks); 6.2 needs U supporting (q, c) and O_(D_m) good (c, 1), now stated | true given its hypotheses | hypotheses added |
| 10.4 Check (C05) | r = 0, r = 1, r = 2 over k = K(s), e = 1 | r = 1: 8 against 4; r = 2: 16 against 8; r = 0: 0 and 0, and the empty-index E (every charge, rank 0; RankGapsOnThickCrosses §2.3, Checks) has V(E) = 0 ≅ 0 | true for r ≥ 1 | r ≥ 1 added |
| 9.2 route (C06) | n = 1; e = 0; r ≥ 1 from 9.1 | n = 1: g = 1, every bundle neutral. e = 0: p⁰ = 1 ≡ 1 mod n; ι_j maps C_(j,m) into D_m of L, and G calm gives neutral G|_(D_m), so its pullback is neutral. Sampling needs nonempty index: [r] with r ≥ 1. Multiplicity #I·p^(3e) = r·p^(3e) | holds | sentence and need added |
| 0.5 Check (N01) | ζ₃ in Γ(U, O)^× of order 3; characteristic 3 with ζ = 1 + ε on a nonreduced U | weight 1: ζ₃; weight −1: ζ₃² ≠ ζ₃ since ζ₃ ≠ 1. Characteristic 3: (1 + ε)⁻¹ = 1 − ε = 1 + 2ε ≠ 1 + ε | true | wording |

## Checks

The dependency check, whole:

```text
candidate: TwistedBundlesAndHermitianPencilsPartIV is not in the merge order yet; checked as if placed after RankGapsOnThickCrossesPartII (the intake inserts it when its design is accepted)
depcheck: 80 roadmaps, 302 edges, 0 problem(s)
```

No UPWARD or CYCLE line. The edge count is the same as before the repair: the new need of 9.2 (RankGapsOnThickCrosses §2.3) is a supplier the roadmap already had.

The section check produced 56 lines, all `UNRESOLVED: … no roadmap has that name`:
- 31 are for RankTestsAndBlockApproximationPartII (§§2.1, 3.1–3.5, 4.1, 4.3, 4.4, 6.4, 6.5);
- 25 are for TwistedBundlesAndHermitianPencilsPartIII (§§20.1–20.4, 24.1, 24.2).

There is no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. The new RankGapsOnThickCrosses §2.3 citation of 9.2 resolves. Its closing lines:

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: RankGapsOnThickCrosses (#7685 at 16f8781); RankTestsAndBlockApproximation (#7661 at 1531293); RankGapsOnThickCrossesPartII (#7710 at 8de18a3)
sections: 56 finding(s) against ad18be582402 (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the same 56 lines the review recorded. Both roadmaps are board designs with no pull request:
- TwistedBundlesAndHermitianPencilsPartIII is accepted and in the merge order, and it has every cited section.
- RankTestsAndBlockApproximationPartII is not in the merge order yet.

No edit of this package can resolve them. The review lists this under "For the human reviewers".

`sources check` on the manifest: `sources.toml: 0 problem(s)`.

Worker's check on the manifest: the `version_note` of OAI26lib was 1029 characters. It now gives the commit, the status (machine-written, read as text only), and the files read with the sections each serves. The per-file sha256 prefixes and the list of files whose filed `file:line` locators agree with the commit were dropped, which leaves 591 characters. No locator, key or `cited_for` changed. After the edit, `sources check` gives `sources.toml: 0 problem(s)`.

## Supplier citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.3 (Check) | SchemeAndStackFoundations Layer 0, Frobenius on line bundles, thickenings and fibres, (e) | §0.34 at the head of the RankGapsOnThickCrosses pull request | yes, over a perfect field, now the Check's hypothesis | F01 |
| Layer 1 Dependencies (3.1, 3.2) | SchemeAndStackFoundations §§0.29, 3.3 and the Layer 0 Frobenius section | §0.29 and §3.3 on main; §0.34 at that head | yes | F02 |
| 9.2 | RankGapsOnThickCrosses §2.3 | at the head of its pull request | yes: pull-back of charge f^*g; (i) V compatible with pull-backs | C06 |

## Ownership against open work

No construction was added. The repairs restate hypotheses, Checks and one route step. Ownership is as the design records it.

## For the maintainer

- **Section ids of the supplier units (C02).** At the heads of the supplier pull requests, SchemeAndStackFoundations §2.26 is already taken (by #7673, #7685 and #7710), and so is HeightsRationalPointsAndObstructions §2.30 (by #7685). The overlap report reads this roadmap's citations of those ids as citations of those heads.
  - These are this roadmap's own units. Their ids are the next free ones on main, and the worker's addition check accepts only those.
  - When the suppliers merge first, the port renumbers the units and this roadmap's citations: README lines naming §2.26 and §2.30, the contracts, Downstream consumers, and plan.json `gaps`.
- **Names other roadmaps cite.** No section id, layer or name changed.
- **RankTestsAndBlockApproximationPartII** is still absent from the merge order. This design can be placed only after it.

## Beyond the filed text

- 2.3's Check now carries the perfect-field hypothesis, with the 𝔽̄₂ and 𝔽₂(s) values as a negative control.
- 9.2's route now states the neutrality of G′ (C06).
- The second Layer 2 example now carries 6.2's support hypothesis.
- Conventions (ix) now says that the acceptance test states no theorem.

## Doubts about the filed text

None new.

## Filed text

| filed section | where | row |
|---|---|---|
| §2(c) | 2.3 | corrected: F11 (an earlier repair, unchanged by this round): sampling over the G′ with neutral restriction to C. This round corrects only the multiplicity Check (F01), not the statement |
| §3 | 3.1, 3.2 | same; the Dependencies sentences reworded (F02) |
| §5(a) | 5.1 | same; the locator names PanelCode.lean (C01) |
| §§5(c), 6(b) | Layer 2 Examples | same statements; the examples carry Extract(k) and 6.2's hypotheses (C04) |
| §7(b′) | 0.5 | same; a Check reworded (N01) |
| §9(b) | 9.2 | same statement; the route completed (C06) |
| §10(d) | 10.4 | corrected: F02 (an earlier repair, unchanged by this round); the Check gains r ≥ 1 (C05) |
| §11 | 11.1; Conventions (ix) | same; the acceptance test no longer plans to state it (C03) |
