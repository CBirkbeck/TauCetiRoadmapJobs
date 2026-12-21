# Repair of the design review of RankGapsOnThickCrossesPartII (round 4)

Review: REV-DESIGN-RankGapsOnThickCrossesPartII~3 at head 7677c38. Files changed: `packages/RankGapsOnThickCrossesPartII/design/README.md` and `design/plan.json`. `sources.toml` is unchanged: no new source is cited and no fetch was needed. There is no `Suggested.lean` at the design stage, so nothing was elaborated, no `#check` probe was possible and no Lean command was run. No supplier addition is proposed, and the plan's `gaps` list stays empty.

## F01 (P2) — applied

Old → new: in plan target 11.1, "ν_0 = u_0, ν_i = u_i^{q−1}" now reads "ν_0 = u_0 and ν_i = u_i^{q−1} for i ≠ 0". The test "nilpotence" now ends "so ν_i = u_i^{−1} for i ≠ 0, while ν_0 = u_0". New README Check "Position 0 keeps u_0" (q = 3), with a plan test.

Evidence: the definition at OAI26lib `FrobeniusGraphDetection/Twist.lean`, `undo` (line 52 of the module, OAI26lib's Twist.lean extraction line 52), raises `unitShift i` to the power 1 at i = 0 and q − 1 elsewhere. The README's 11.1 definition and Check already had the exception. The review's q = 3 computation is recomputed in the table below: ν_0 w = w + v ≠ w + 2v = u_0^{−1} w.

Same pattern elsewhere:

- README 12.1(ii) has τ = u_0^{q−1}·∏_{i≠0} u_i, and its route says that "ν_i·τ is the product of the u_l^{±1} with l ≠ i".
  - At i = 0 this needs ν_0 = u_0: then ν_0·τ = u_0^q·∏_{l≠0} u_l = ∏_{l≠0} u_l.
  - Under the plan's former convention, ν_0·τ = u_0^{q−2}·∏_{l≠0} u_l, which still contains u_0 for q ≥ 3.
  - So the README route was already right, and the plan's former wording would have broken it. No change was needed.
- The pair-reading step "τ reads as u_0^{−1}u_0 = 1" uses u_0^{q−1} = u_0^{−1}, which holds at every position. No change was needed.
- No other README or plan text states a convention for ν (searched for ν_, u_0, u_i^ and undo).

## F02 (P2) — applied

Old → new: the 9.3 Check "Fitting is needed for injectivity of the tip", which called x^{n−1}t^{w−m_i−n+1} a section's expansion, becomes "The tip can kill a section". On D_2, with E = L_H, m = 0 and w = 1, the section x has tip 0. On D_1, yw is killed although m = 0 fits: injectivity comes from W-detection.

Further changes, made to repair the pattern:

- A new 9.3 Check, "What fitting gives". If m fits (n, w), a vector of inside(m) with tip 0 has vertical order ≥ 1; t^{−1} at n = w = 1, m = 2 shows the failure. This is the content of OAI26lib `Tip.lean`, `tip_mem_vertSide` (extraction line 211).
- The 13.2 Check "Fitting of the merged margins is used" had cited "the Check of 9.3 on fitting" for "the tips of products are not products of tips". That claim is false whenever m fits, since truncation is multiplicative at every margin ≥ 0 (8.1(b)). It now says that fitting makes a tip 0 force a vertical jet, which the route needs to read relations among tips as relations modulo M + 𝒱.
- The plan tests of 9.3 and 13.2 were changed to match: "width needed", the renamed "tip kills a section", the new "fitting gives verticality", and "fitting".

Evidence: see the table below. For n = 2, w = 1 and m_i = 1, the old jet xt^{−1} has vertical order −1, so it is not in 𝒱 and is no section's expansion (8.5(i)). For n = 1, w = 1 and m_i = 2, it is t^{−1}, of horizontal order −1. That contradicts the Check's own "w − m_i ≥ 0".

## Small corrections

- **C01 — applied.** The 9.3 Check "Detection needs the width" is now the review's example. On D_1, with E = L_H, m = b = 0 and w = 1, the expansion α_W of the axis a_W lies in M(E) ∩ inside(0). Its tip is 1 on side Y and 0 on side W, so it is nonzero and killed by ℓ_W. The old assignment K + C = 0 is replaced by the bounds every valid pair satisfies: K ≥ 1, because 1 ∈ M_O has horizontal order 0, and C ≥ 0, because A·B = 1. The plan test "width needed" was changed to match.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 11.1, ν at i ≠ 0 | any q = p^e | u_i^q = 1 + λ_i^q = 1 (λ_i raises mass by ≥ 1 and mass < q), so u_i^{q−1} = u_i^{−1} | holds | plan statement and test |
| 11.1, ν at i = 0, q = 3 | k = 𝔽₃, C = k[ε]/(ε³), 𝔞 = (ε), F(a + bε + cε²) = a, μ = 1, one symbol of weight 1 with ζ = ε, ι a point, Pos = {0, 1, 2, 3} | bags ∅, {z}, {z, z}; w = 1⊗1⊗1⊗1 at {z}; v = λ_0 w = ε⊗1⊗1⊗1 at ∅, 0 at {z} (w({z, z}) = 0) and at {z, z} (mass 3 ≥ q); λ_0 v = 0; ν_0 w = w + v; u_0² w = w + 2v; u_0³ w = w + 3v = w | u_0 ≠ u_0^{−1}, since v ≠ 0 and 2 ≠ 1 in 𝔽₃ | new Check and plan test |
| 11.1, ν at i = 0, q = 2 | stage of the 10.1 Checks | u_0² = 1 + 2λ_0 + λ_0² = 1 | ν_0 = u_0 = u_0^{−1}: q = 2 does not distinguish them | stated in the Check |
| 11.1 stage conditions, q = 3 example | same | 𝔞³ = 0; F a k-algebra map with F(ε) = 0; 0 < wt = 1 < 3; ζ = ε ∈ 𝔞¹; char 𝔽₃ = 3 = q | a stage (10.1) | none |
| 12.1(ii), ν_i·τ | i = 0 and i ≠ 0, τ = u_0^{q−1}∏_{l≠0} u_l | i = 0: u_0^q∏_{l≠0} u_l = ∏_{l≠0} u_l; i ≠ 0: u_0^{−1}∏_{l≠0,i} u_l; former plan reading at i = 0: u_0^{q−2}∏_{l≠0} u_l | README consistent with ν_0 = u_0 only | none |
| 9.3, old fitting Check | n = 2, w = 1, m = 1; n = 1, w = 1, m = 2 | xt^{−1}: vertical −1, horizontal 0; t^{−1}: horizontal −1 = w − m_i < 0 | not a section expansion; Check false | F02 |
| 9.3, tip kills a section (fitting fails) | D_2, E = L_H, m = 0, w = 1, section x | expansion x (Conventions; 8.4 route (iv)), x-order 1, vertical 0, horizontal 1; π_1 keeps i + j < 1, so π_1(x) = 0; x ≠ 0 since e_2 is injective (8.5(i)); 0 + 2 ≤ 1 false | nonzero section killed; E not W-detected at (0, 1) | F02 |
| 9.3, tip kills a section (fitting holds) | D_1, E = L_{H²}, m = 0, w = 1, section yw | 0 ≥ 0 and 0 + 1 ≤ 1 hold; e_1(yw) = α_Yα_W = t(1 − t) at every mark; π_1(t − t²) = 0; yw ≠ 0 on the integral D | the tip kills a section under fitting, so injectivity needs W-detection | F02 |
| 9.3(iii), injectivity under W-detection | any neutral E, m ≥ 0 | a section s with tip 0: e_n(s) ∈ 𝒱 ⊆ inside(m) (m ≥ 0), lies in M(E) (8.4(i)), ℓ_W·0 = 0, so e_n(s) = 0 and s = 0 (8.5(i)) | consistent with both examples (W-detection fails in each) | none |
| 9.3, what fitting gives | m fits (n, w); n = 1, w = 1, m = 2 | z ∈ inside(m) with tip 0: t^{m_i}z_i has horizontal order ≥ 0, killed by π_w exactly when ≥ w (8.1(b)), so z_i has horizontal order ≥ w − m_i ≥ n and vertical order ≥ n − (n − 1) = 1; t^{−1}: horizontal −1 ≥ −2, π_1(t²·t^{−1}) = π_1(t) = 0, vertical −1 | holds under fitting; fails without it | new Check and plan test |
| 9.3(iii) route, onto and codimension | same | "horizontal order ≥ w − m_i ≥ n, hence vertical order ≥ 1"; "its kernel lies in 𝒱^ι since w − m_i ≥ n" | the new Check states exactly the step the route uses | none |
| 9.3, width (C01) | D_1, E = L_H, m = b = 0, w = 1, axis a_W | α_W = 1 − t at side Y, t at side W; horizontal order 0 ≥ 0; tip (1 on Y, 0 on W) ≠ 0; ℓ_W·tip = 0; K ≥ 1 (1 ∈ M_O, horizontal order 0, separation) and C ≥ 0 (A·B = 1 gives −2C ≤ 0): 2(0 + 1 + K + C) ≥ 4 > 1 | detection fails where (ii)'s condition fails | C01 |
| 9.3, width at a larger w | same E, m = b = 0, w ≥ 2(1 + K + C) for a valid pair; here C ≥ 1, since B's entries of horizontal order ≥ 0 would be expansions of sections of H^{−1}, which has none on D (negative degree); A = (α_Y), B = (α_Y^{−1}) gives C = 1 | w ≥ 6 > 1; tip π_w(α_W) is 1 − t on side Y and t on side W, and ℓ_W·tip = t ≠ 0 | α_W is no counterexample where (ii) claims detection | none |
| 13.2, products of tips | z ∈ inside(m), z′ ∈ inside(m′), m, m′ ≥ 0 | t^m z and t^{m′}z′ have horizontal order ≥ 0, so π_w(t^{m+m′}zz′) = π_w(t^m z)·π_w(t^{m′}z′) by 8.1(b) | old claim false when m fits | F02 pattern |
| 13.2, merged margins | m fits (qA, w) | pair merged m(a) + m(a′) ≥ 0, and full merged Σ_j scale(j)·m(a_j) ≥ 0, so only the upper inequality is extra; it makes a tip 0 force a vertical jet (row above) | revised Check true | F02 pattern |

## Supplier citations in the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 9.3 | RankGapsOnThickCrosses §2.3 | yes (board design 54d2d7b, "Twisted bundles") | yes: twisted bundles, matrices, neutral bundles | Needs unchanged |
| 9.3 | RankGapsOnThickCrosses §2.6 | yes (board design 54d2d7b, "Bounds, readiness and subframes") | yes: bounds, E(T) bounded by c + T | Needs unchanged |
| 9.3 | RankGapsOnThickCrosses §6.3 | yes (board design 54d2d7b, "Shadows and the vacuum") | yes: boundedness by c in the adequacy clause | Needs unchanged |
| 9.3 | RankGapsOnThickCrosses §7.1 | yes (board design 54d2d7b, "Charged data, graph bundles and the ahead condition") | yes: graph bundles in (iv) | Needs unchanged |
| 9.3 | SchemeAndStackFoundations §2.6 | yes (main, "Quasi-coherent cohomology") | yes: finiteness and vanishing above dimension | Needs unchanged |
| 13.2 | RankGapsOnThickCrosses §0.6 | yes (board design 54d2d7b, "Divisor sequences …") | yes | Needs unchanged |
| 13.2 | RankGapsOnThickCrosses §1.3 | yes (board design 54d2d7b, "Tilts and boards") | yes | Needs unchanged |
| 13.2 | RankGapsOnThickCrosses §6.3 | yes (board design 54d2d7b) | yes: evaluation-goodness and its rigidity clause | Needs unchanged |
| 11.1 | Mathlib `PiTensorProduct` only | — | — | Needs unchanged |

The changed Checks cite only this roadmap's own sections (8.1(b), 8.4, 8.5, 9.3). No `*Needs:*` line, Dependencies paragraph or supplier contract was changed.

## Checks

Dependency check (`gate --candidate … --only RankGapsOnThickCrossesPartII`), exit 0:

```
candidate: RankGapsOnThickCrossesPartII is not in the merge order yet; checked as if placed after PlanarPricesInPositiveCharacteristic (the intake inserts it when its design is accepted)
depcheck: 63 roadmaps, 226 edges, 0 problem(s)
```

It prints no UPWARD and no CYCLE line.

Section check (`gate --sections … --name RankGapsOnThickCrossesPartII`), exit 1:

```
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:619: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:843: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:892: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1127: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1318: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1553: RankTestsAndBlockApproximation §8.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1747: RankTestsAndBlockApproximation §1.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1748: RankTestsAndBlockApproximation §1.3: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1788: PlanarPricesInPositiveCharacteristic §6.4: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1788: RankTestsAndBlockApproximation §4.1: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1788: RankTestsAndBlockApproximation §6.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1788: RankTestsAndBlockApproximation §8.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1887: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1927: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1974: RankTestsAndBlockApproximation §1.7: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:1974: RankTestsAndBlockApproximation §8.2: no roadmap has that name
UNRESOLVED: TauCetiRoadmap/RankGapsOnThickCrossesPartII/README.md:2007: RankTestsAndBlockApproximation §1.7: no roadmap has that name
sections: 17 finding(s) against 68a6c3f1f1fa (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

These are the same 17 citations that the review set aside as false positives, and the same as in the previous round. Only their line numbers moved, because the added Checks lengthened Layer 9 and §11.1. Every one cites RankTestsAndBlockApproximation or PlanarPricesInPositiveCharacteristic. Their designs are on the board and carry the cited sections: RankTestsAndBlockApproximation §§1.1, 1.3, 1.7, 4.1, 6.2, 8.1, 8.2 and 8.7, and PlanarPricesInPositiveCharacteristic §6.4, each found once as a `###` heading. Neither roadmap is on main yet. No `*Needs:*` line was touched in this round, and no edit of a citation can clear them.

Other checks:

- Plan validator (`design.validate_plan`): `[]`. Design summary: "9 layers, 39 targets, 97 tests, 0 gaps". There were 95 tests. F01 adds "position 0 keeps u_0", and F02 adds "fitting gives verticality". The "fitting needed" test is kept as "tip kills a section", with its statement replaced. `plan.json` keeps its format (`json.dumps(…, ensure_ascii=False, indent=1)`, no trailing newline), which was checked by a round trip before the edit.
- `roadmaps resolve` on the README lists no Lean names found nowhere, and the same three cross-roadmap leads as before:
  - line 46, "RankGapsOnThickCrosses §k.n", the Conventions' description of the citation form;
  - line 108, RankTestsAndBlockApproximation §8.1;
  - line 1769, PlanarPricesInPositiveCharacteristic §6.4.

  The last two exist in those roadmaps' board designs.
- The added README lines were scanned for LaTeX delimiters, process words and anchors. None were found. No section tag was added, changed or removed. No added line is over 100 characters.
- Ownership: no new notion, carrier or target is introduced. The changes are Checks and plan tests about objects this roadmap already defines (ν, tips, fitting, W-detection). So no search against open pull requests was needed for ownership.

## For the maintainer

- **No consumer-facing change.** No target statement of the README changes. The plan's 11.1 statement now agrees with the README and with OAI26lib `undo`. Names cited by other roadmaps (14.3, 15.3 and the rest) are untouched.
- **Fitting versus detection.** The repaired 9.3 Checks separate the two hypotheses of 9.3(iii):
  - W-detection gives the injectivity of sections into tips;
  - fitting gives "a tip 0 forces a vertical jet", which the onto and codimension clauses use, and which the recovery law uses through the merged margins (13.2).

  An implementer should not expect fitting to give injectivity.
- **Part I first.** As before, Part II cites Part I's numbered contracts from its board design, whose latest repair is FIX-DESIGN-RankGapsOnThickCrosses~4 (54d2d7b). Accept Part II's design after Part I's, and recheck the cited ids if a later repair of Part I renumbers anything.
