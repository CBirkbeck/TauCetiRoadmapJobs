# Report: FIX-DESIGN-RestrictionSpacesOfStationsPartII~2

Repair of the design of RestrictionSpacesOfStationsPartII after the review REV-DESIGN-RestrictionSpacesOfStationsPartII, which found 2 findings (F01, F02), 4 small corrections (C01–C04) and 2 format notes (N01, N02). All eight are applied. Files changed:
- `packages/RestrictionSpacesOfStationsPartII/design/README.md`;
- `packages/RestrictionSpacesOfStationsPartII/design/plan.json`: prerequisites only, following the Needs lines.

`sources.toml` is unchanged: no source was added or dropped.

Supplier texts used to verify the findings:
- RestrictionSpacesOfStations: its board design at 0f1cd90f0 (branch head of its round-2 repair). §1.1(a), §1.4(b), §1.20, §1.21 and §2.9(a) were read there.
- HyperfiniteLengthCategoriesPartII: its board design at c84f4ebbe. §1.2(d) defines *tiny*; §2.6 has val and res.
- OAI26lib at 25d68c0: Rect/HotPage.lean (`Y_off`, `cost_twist_mass`), Rect/Mode.lean (`twist`), Rect/Manifest.lean (`fare`), read in the sources cache.

## REV-DESIGN-RestrictionSpacesOfStationsPartII/F01 (P2) — applied

The finding is right; I checked it against the supplier's design at 0f1cd90f0.
- **§1.1(a).** The supplier reads "rowHt(A) ≤ r holds exactly when r ≥ 0 and every row …". Without r ≥ 0 the sentence fails at A = 0, r = −1: rowHt(0) = log⁺ 0 = 0 > −1, yet every row norm 0 ≤ e^(−1).
- **§2.9(a).** The supplier reads "if U is free (B, m) in X free (B, k), then U ⊓ Im_t = ρ_t(U)". Without equal lengths it fails for U = pX in X = ℤ/p², t = 1: U ⊓ Im_1 = pX, but ρ_1(U) = 0.

Change, under "From TauCetiRoadmap.RestrictionSpacesOfStations":
- "rowHt(A) ≤ r exactly when every row …" → "… exactly when r ≥ 0 and every row …".
- "U ⊓ Im_t = ρ_t(U) for U free in X free, Free(ρ_t U, (B − t⁺)⁺, m)" → "U ⊓ Im_t = ρ_t(U) for U free of length B in X free of length B, Free(ρ_t U, (B − t⁺)⁺, m) for Free(U, B, m)".

The second half of that change repairs the same pattern: the last item named no hypothesis.

Pattern search, every other use of these two clauses in the README:
- 1.3 route (b): uses r = rowHt(A) ≥ 0.
- 1.3 Classification: N(A) ≤ e^(rowHt A), true since rowHt = log⁺ N.
- 1.5 route (c): Im_b = Ker_(B−b) for one free bar.
- 3.12 Checks: Ker_B(Y₂) = Im_B(Y₂) for Y₂ free of length 2B.
- 5.20 route (c): U and X of the same length B′.

All of these state the hypotheses they need, so none changed.

## REV-DESIGN-RestrictionSpacesOfStationsPartII/F02 (P2) — applied

The finding is right:
- Clause 3.11(18) is stated for s not live.
- OAI26lib Rect/HotPage.lean has `Y_off {s} : ¬ z.Live s → ∀ p m, z.Y s p m = z.Vy s.mu p` (OAI26lib HotPage extraction line 117).
- The filed §11 says "Clause (18) has no hypothesis on p and m".

Change: "Clause (18) has no hypothesis on s, p and m" → "Clause (18) asks only that s is not live, with no hypothesis on p and m". This brings the sentence back to the filed wording.

Pattern search: the Junk-values convention already reads "a slot s that is not live" (3.11(18)), which agrees. No other sentence describes the hypotheses of (18).

## REV-DESIGN-RestrictionSpacesOfStationsPartII/C01 (small correction) — applied

The Summary's apposition on factories now gives the rate condition of 3.16(a), val(rate) ≺_v(h) 1. Through val, the inclusion R_G → ℝˢ of HyperfiniteLengthCategoriesPartII §2.6, this says the rate is tiny at h in the sense of HyperfiniteLengthCategoriesPartII §1.2(d).

Change: "a plain trial with unit 1 that also satisfies the price page" → "a plain trial with unit 1 and rebate rate tiny at h that also satisfies the price page".

## REV-DESIGN-RestrictionSpacesOfStationsPartII/C02 (small correction) — applied

The library takes e : ℤˢ here:
- `cost_twist_mass` applies `m.twist e`;
- Rect/Mode.lean declares `def twist (m : Mode) (e : ℤˢ)`, at OAI26lib Mode extraction line 29.

Change in 3.11(22): "load(e) moderate at d:" → "e ∈ ℤˢ with load(e) moderate at d:". The first Check of 3.12 is now visibly an instance of it, at e = −j.

## REV-DESIGN-RestrictionSpacesOfStationsPartII/C03 (small correction) — applied

I added the own sections the statements use to the Needs lines and to the Dependencies paragraphs:
- 1.6 to 3.13, 3.14 and 5.19 (valid modes, canon, sep);
- 1.1 and 1.6 to 4.18 (live slots; canon and sep in the gauge law).

Repairing the pattern, I scanned every section for the same omission and found three more:
- **3.9:** uses X(s) = V(μ_s) and V(x) of 1.4 → 1.4 added.
- **3.10:** clause (5) has "Live s", and sepBill and ratioBill use ord(s) and the order of slots → 1.1 and RestrictionSpacesOfStations §1.6 added.
- **3.16:** a trial is plates (2.7), and a factory is defined through val, while (b) uses res (HyperfiniteLengthCategoriesPartII §2.6) → 2.7 and HyperfiniteLengthCategoriesPartII §2.6 added.

I updated the plan's `prerequisites` the same way. The changes in summary:
- 3.9: + `target:1.4`;
- 3.10: + `target:1.1`, + RestrictionSpacesOfStations §1.6;
- 3.13 and 3.14: + `target:1.6`;
- 3.16: + `target:2.7`, + HyperfiniteLengthCategoriesPartII §2.6;
- 4.18: + `target:1.1`, + `target:1.6`;
- 5.19: + `target:1.6`.

All the added own ids come from earlier layers, so no cycle arises: the section check shows none.

## REV-DESIGN-RestrictionSpacesOfStationsPartII/C04 (small correction) — applied

In the supplier's design at 0f1cd90f0:
- §1.4(b) only recalls the comparison, which is stated in its §1.21 (heading "1.21 Coordinates in a basis against conjugates; the regular representation");
- the row-sum size N is its §1.20, and §1.1 defines rowHt = log⁺ N.

Changes:
- **1.3 Classification:**
  - "with N(A) ≤ e^(rowHt A) (RestrictionSpacesOfStations §1.1(a))" → "… for the row-sum size N of RestrictionSpacesOfStations §1.20 (rowHt = log⁺ N, RestrictionSpacesOfStations §1.1)";
  - "is RestrictionSpacesOfStations §1.4(b), the classical half of its kits, which goes with" → "is RestrictionSpacesOfStations §1.21, the classical half of its kits, which RestrictionSpacesOfStations §1.4(b) recalls and which goes with".
- **Scope and ownership, "Compared only":** "(RestrictionSpacesOfStations §1.4(b))" → "(RestrictionSpacesOfStations §1.21, with the row-sum size of RestrictionSpacesOfStations §1.20)".
- **Conventions, the family's suppliers:** I added "and in its Layer 1 also 1.20 and 1.21, which the family's numbering does not have" to the list of that roadmap's sections.

These are comparisons, on no Needs line.

## REV-DESIGN-RestrictionSpacesOfStationsPartII/N01 (format note) — applied

The note is right. Mathlib `Subring.mem_closure` (Algebra/Ring/Subring/Basic.lean:487 at the pin) states `x ∈ closure s ↔ ∀ S : Subring R, s ⊆ S → x ∈ S`, which is the definition of a tensor lift in 4.18(a) with s = T_p.

A design has no `Suggested.lean`, so I applied it to the Conventions' "Formal statements" bullet. Added: "With tensor lifts read through `Subring.closure`, the first sentence of 4.18(d) is `Subring.mem_closure`, and the content of 4.18(d) beyond the subring structure is the bound |v(f(σ))| ≤ 1 for every tensor lift f and the closure of tensor units under products." The package's `Suggested.lean` should state those consequences, not the equivalence.

## REV-DESIGN-RestrictionSpacesOfStationsPartII/N02 (format note) — applied

Comparison of 3.11: "place the power lattices between the translates by the extrema of z/s, with slack tℓ/a and none for the ratio option" → "bound the power lattices on both sides by translates at the least and the greatest value of z/s, up to a slack tℓ/a, with none for the ratio option". The content is unchanged, and the eleven-word run of OAI26TSF Definition 16.9 is gone.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed on each side | Result | Change |
| --- | --- | --- | --- | --- |
| Contract of RestrictionSpacesOfStations §1.1(a), new form | A = 0, r = −1; A = 0, r = 0; A = (1, i) over ℚ(i), r = log 2 and r = 0.5 | 0 ≤ −1 false ⟺ (−1 ≥ 0 false); 0 ≤ 0 ⟺ (0 ≥ 0, 0 ≤ 1) true; N = 2: log 2 ≤ log 2 ⟺ 2 ≤ 2 true; 0.693 ≤ 0.5 false ⟺ 2 ≤ e^0.5 = 1.65 false | holds | F01 |
| Contract of RestrictionSpacesOfStations §2.9(a), new form | U = pX in X = ℤ/p² (lengths 1, 2); U = ℤ/p² ⊕ 0 in X = (ℤ/p²)², t = 0, 1, 2 | first excluded (lengths differ); U ⊓ X = U = ρ_0 U; U ⊓ pX = pℤ/p² ⊕ 0 = ρ_1 U; U ⊓ 0 = 0 = ρ_2 U | holds | F01 |
| Free(ρ_t U, (B − t⁺)⁺, m) for Free(U, B, m) | X = ℤ/p³ (B = 3, m = 1), t = −1, 1, 4 | ρ_(−1) = id, length 3; pX ≅ ℤ/p², length 2; ρ_4 X = 0, length 0, dim 0 = 0·1 | holds | F01 (pattern) |
| 3.11 closing sentence | live s versus s not live | (18) and `Y_off` both carry ¬Live s; the sentence now says the same, and agrees with the filed §11 | consistent | F02 |
| 3.11(22) with e ∈ ℤˢ | e = 0; e = −j with Seat j; e + e′ | cost(m) = cost(m) − unit·res 0; cost(twist(canon, −j)) = 0 + unit·res(fare(q, j)·ν_s) = c of 3.12(7), so 3.12(6)–(7) agree at (3B/2)·unit·res μ_s; twist(twist(m, e), e′) = twist(m, e + e′) (1.6(b)) and fare(p, e) + fare(p, e′) = fare(p, e + e′) (1.2(c)), res additive on moderate elements | consistent; twist(m, e) valid by 1.6(b) | C02 |
| Summary, factory | rate = 0; rate = 1/2 standard | val 0 = 0 ≺_v(h) 1, tiny; 1/2 not ≺_v(h) 1 (1/2 is not below v(h)^(−1)) | matches 3.16(a) | C01 |
| 1.3 Classification with §1.20 | N = 2, 1/2, 0 | rowHt = log 2, 0, 0; e^rowHt = 2 ≥ 2, 1 ≥ 1/2, 1 ≥ 0 | N(A) ≤ e^(rowHt A) holds | C04 |
| Formal statements, 4.18(d) | constants 1, p, 1/p in ℂ_p | abs v(1) = 1, abs v(p) = 1/p ≤ 1, abs v(1/p) = p > 1: the bound excludes 1/p, as the Check of 4.18 says | consistent | N01 |
| Added Needs items | own ids against the order of sections | 1.1, 1.4, 1.6, 2.7 all precede 3.9, 3.10, 3.13, 3.14, 3.16, 4.18, 5.19 | no cycle (section check: 0 CYCLE) | C03 |

## Checks

**Dependency check.** It passes: no UPWARD or CYCLE line. Output:

```
candidate: RestrictionSpacesOfStationsPartII is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartIII (the intake inserts it when its design is accepted)
depcheck: 138 roadmaps, 678 edges, 0 problem(s)
```

**Section check.** It printed 113 lines, every one of the form `UNRESOLVED: … <Name> §x: no roadmap has that name`. The lines by supplier:

| Supplier | Lines |
| --- | --- |
| RestrictionSpacesOfStations | 51 |
| HyperfiniteLengthCategoriesPartIII | 35 |
| HyperfiniteLengthCategoriesPartII | 20 |
| HyperfiniteLengthCategories | 7 |

There was no CYCLE, HELD, NO-NEEDS or UNSECTIONED line. Citations of PressureLawsAndTaggedPacketsPartIII were read at its open head (#8415 at 2c122f3) and gave no line.

All four suppliers in the table are designs on the board, not yet on main or in a pull request. The review read the same lines the same way ("board designs and not yet in the tree"). The same check on the design before this round printed 111 such lines. The two new ones are the supplier items added in the pattern repair of C03:
- RestrictionSpacesOfStations §1.6 on the Needs line of 3.10;
- HyperfiniteLengthCategoriesPartII §2.6 on that of 3.16.

Both cite sections that exist in those designs: RestrictionSpacesOfStations "1.6 Stamps, slots and cells" at 0f1cd90f0, and HyperfiniteLengthCategoriesPartII "2.6 The residue field and the residue map" at c84f4ebbe.

**Plan.** `validate_plan` gives `[]`, and `design_summary` gives "5 layers, 20 targets, 48 tests, 0 gaps", unchanged.

**Scans and signs.**
- `gates.scan_*` on the README: the only hit is `scan_no_imports`, which applies to Lean files.
- `depgraph.sign_problems`: `[]`.

**Citations.** `roadmaps resolve` gives the same four leads as before, all for the four board designs (HyperfiniteLengthCategoriesPartII §1.4, HyperfiniteLengthCategoriesPartIII §3.14, RestrictionSpacesOfStations §1.7, HyperfiniteLengthCategories §2.5). It lists no Lean name.

## For the maintainer

- The newly cited sections RestrictionSpacesOfStations §1.20 and §1.21 are that design's own sections. The design states there that they belong, as additions, with the sizes of algebraic numbers in the roadmap on linear forms in logarithms. If a later round of RestrictionSpacesOfStations moves them, the comparison sentences of 1.3 and Scope and ownership follow.
- No name that other roadmaps cite changed. No section, layer or clause id changed.

## Filed text

| Filed section | Where | Status |
| --- | --- | --- |
| §3 | 1.3 | reworded: the Classification's citation of the addition that Part I writes for LinearFormsInLogarithms §3.2 now follows that text to where the board placed it, RestrictionSpacesOfStations §1.21, with N at RestrictionSpacesOfStations §1.20; the statement is unchanged |
| §9 | 3.9 | same: Needs line completed (1.4) |
| §10 | 3.10 | same: Needs line completed (1.1, RestrictionSpacesOfStations §1.6) |
| §11 | 3.11 | reworded: the closing sentence on (18) is back to the filed wording ("no hypothesis on p and m"), and (22) names the type of e (ℤˢ, the argument of twist); the clauses are unchanged |
| §13 | 3.13 | same: Needs line completed (1.6) |
| §14 | 3.14 | same: Needs line completed (1.6) |
| §16 | 3.16 | same: Needs line completed (2.7, HyperfiniteLengthCategoriesPartII §2.6); the Summary's description of a factory now matches §16(a) |
| §18 | 4.18 | same: Needs line completed (1.1, 1.6) |
| §19 | 5.19 | same: Needs line completed (1.6) |

## Beyond the filed text

- The Conventions sentence on what the first sentence of 4.18(d) amounts to at the pins (N01).
- The completed Needs items listed under C03.

Neither adds a target.
