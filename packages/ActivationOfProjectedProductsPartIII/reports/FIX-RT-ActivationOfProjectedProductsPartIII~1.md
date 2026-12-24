# Repair report: FIX-RT-ActivationOfProjectedProductsPartIII~1

The two red-team passes raise one finding between them, the same one: chunks, fleets, Wet(R, q) and payoffs were cited from "ActivationOfProjectedProductsPartII §4.14(d)". It is settled once below. The small corrections and format notes of both passes follow it, in one list.

## RT-ActivationOfProjectedProductsPartIII~1a/F01, RT-ActivationOfProjectedProductsPartIII~1b/F01 (P1) — applied

Verified. ActivationOfProjectedProductsPartII is not under `TauCetiRoadmap/` or `Completed/` on main. It is not among the open roadmap pull requests (`open-pull-requests.md`, `board-packages-index.txt`) and not in `merge-order/ORDER.txt`. On the board, `packages/ActivationOfProjectedProductsPartII/` holds only `filed.md`, `target.md` and two reports, with no `design/` and no README. So §4.14(d), §4.15(c) and §1.5 of it cannot be opened. Pass a rated this P2 and pass b rated it P1; it is settled once, at P1.

Repair: what was a gap is stated in this roadmap. I compared the definitions with the filed text of Part II (its §14(d)) and, line by line, with the library's `AX/Shape.lean` at the pinned commit (`Chunk`, `Chunk.Wet` with its four fields, `Chunk.payoff`, `Fleet`, `Fleet.Wet`, `Fleet.payoff`; extraction lines 17–83). They agree with the old Conventions bullet, and I wrote them out as a section of their own.

- New `### 2.18 Chunks, fleets, wet rates and payoffs` at the end of Layer 2, with status *definitions*, *Needs:* nothing beyond the libraries, a locator in AX/Shape.lean, and two Checks: the factor 4q is needed, and Wet is homogeneous. It has a sentence saying that these definitions belong to the planned ActivationOfProjectedProductsPartII, in its layer on activation problems and certificates (the family's Part II §14(d)). The id 2.18 is the next free minor id; the family numbering stops at §17, and the numbering paragraph of the Conventions now says 2.18 has no counterpart in it.
- *Needs:* lines: §2.18 is added to 2.7, 2.11, 2.12, 3.14, 3.15 and 3.16. The route of 3.16 uses payoff(R, q, h) and the old contract listed 3.16 among the users, so 3.16 gets it too. The five sentences "… are those of ActivationOfProjectedProductsPartII §4.14(d)" are deleted; 2.12 keeps its sentence on StochasticOrders. "(Conventions)" becomes "(2.18)" at 2.7, 2.10's second Check, 2.11(b), 2.12(d), 3.14 and 3.15 (Cages).
- Dependencies paragraphs of Layers 2 and 3: "ActivationOfProjectedProductsPartII §4.14(d)" becomes 2.18, and 2.18 gets its own entry.
- The Conventions bullet "Chunks and fleets" now points to 2.18. The "Formal statements" bullet no longer counts fleets among the carriers of other roadmaps.
- Summary: Part II no longer "supplies" these objects; they are defined here and belong to the planned Part II. The layer guide and the introduction of Layer 2 name them.
- Scope: 2.18 is added to the "owns" list, with one sentence on where the definitions belong. The bullet that cited Part II under "It cites and does not restate" is removed.
- `### From TauCetiRoadmap.ActivationOfProjectedProductsPartII` is removed from the supplier contracts.
- The same pattern (section ids of a roadmap that has no text) also appeared outside 2.18's users, and is repaired there with no section id of a nonexistent text:
  - Words with other meanings: "the pivot of ActivationOfProjectedProductsPartII §1.5" becomes "the pivot of the planned ActivationOfProjectedProductsPartII (the family's Part II §5)". In Part II's filed text, §5 is "The pivot".
  - Downstream consumers: "§4.15(c)" becomes "the planned ActivationOfProjectedProductsPartII (the family's Part II §15(c))".
  - Boundaries: the same change for "§4.15(c)".
- `Suggested.lean`: the module docstring no longer cites Part II for fleets. It says that the hydro theorem and the yield estimate also use the fleets, Wet and payoffs of README 2.18, simple definitions of this roadmap, which are not stated in the file because no statable headline uses them. No declaration changed.
- `design/plan.json` is unchanged, as this brief requires. The Part II citation was never a `gaps` entry, so there is no entry to remove.

## Small corrections and format notes

All of these were applied, except the three remarks at the end, which ask for no edit now. None is disputed.

- **a/C02 = b/C01 (clause labels of QueueingNetworksAndReversibility §3.5).** The route of 2.8 and the contract now cite "its statement on the exchange", "the bullet *Sweeps*" and "the bullet *Heights*" in place of clauses (ii)–(iv). The unit itself is unchanged.
- **a/C03 = b/C03.** §2.6 is added to the *Needs:* line of 2.10. ArithmeticTensorProductFormulaPartII §§6.1, 6.2 and 6.3 are added to the line of 3.14. I checked the open head: §6.3(b) has the stock rules and §6.3(c) the tap rules. The Dependencies paragraphs are updated, and so are the §6.1–6.3 entries of that roadmap's contract, where 3.14 is added and §6.3(b) named.
- **a/C04.** The route of 1.3(b) says that CompactOperators §1.8 applies to K through Mathlib's `WithAbs.normedField` (`Mathlib/Analysis/Normed/Field/WithAbs.lean`, line 43), whose norm is |·| (`WithAbs.norm_eq_apply_ofAbs`, `Mathlib/Analysis/Normed/Ring/WithAbs.lean`, line 163). That norm is ultrametric because |·| is nonarchimedean, and ‖1‖ = 1. Both names are on the *Needs:* line of 1.3 and in the Mathlib contract; the CompactOperators contract says the same.
- **a/C05.** I checked Sep09 Lemma 2.3 (extraction line 555, printed p. 11). It takes 0 < r < p < 1, so all three ratios q/(1 − r), 1 − r and q lie in (0, 1), and every pair of ratios in (0, 1)² arises. The unit (`additions/geometric-exchanges-and-sweeps.md`) and the route of 2.8 now cite the lemma "for ratios in (0, 1)". The docstring of `geometricExchange_involutive_map_pi` (`.lean` unit) cites it for the equality in law of three variables only.
- **a/N01.** In the unit, "the discrete output theorem of a geometric queue" becomes "the output property of a geometric queue". QueueingNetworksAndReversibility §3.2 is titled "The discrete output theorem" on main, so the old wording clashed with it.
- **b/C02.** The Boundaries no longer say "compared with 2.8" or "compared with 1.3". KPZUniversalityClassDictionary §3.2 is now described as a semi-discrete counterpart, over continuous functions, of the last-passage recursion of the heights of 2.8. The row bound is described as standing in the route of SubspaceTheorem §9.2 (on main: the gap principle, whose route has `v (det A) ≤ ∏_i max_j v (A i j)` for nonarchimedean v) and as the case b ≡ 1 of CompactOperators §1.8.
- **b/N02.** The chain in the Downstream consumers now says once that an id written "Part IV §n" or "Part V §n" is in the family's numbering of those planned roadmaps.
- **a/N02 (layer form on two Needs lines): no edit.** The note says these lines take the unit ids once the units are applied. Before that, `gate --sections` reads the suppliers on main and reports `UNRESOLVED` for exact ids, as the package report records. The worker makes the change when it applies the units.
- **a/C01 = b/N01 (PadicFunctionalAnalysis §1.5 also added by ArithmeticTensorProductFormulaPartIII): no edit.** The id is correct against main, and the second to merge renumbers. The citation the reviewer would add ("for c ≡ 1 this is §1.5") can only be written once that section is on main.

## Adversarial pass (new and changed statements)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| 2.18 Wet, scalar case | l = m = n = 1, q = 1/100, R = (4, 100), t = 25 | 4 ≤ 4·0.01·100 = 4: wet; t·payoff = 25·0.8·4 = 80; mean of min(z_x, z_y) under geom(100) ⊗ geom(2500) = r/(1 − r) = 250000/2601 ≈ 96.117; 2.11(a): 100·(1 − 201/2501) ≈ 91.963 ≤ 96.117 | consistent with 2.11(b) | Check written |
| 2.18 wrong variant (no factor 4q) | R = (100, 100), t = 1 | 100 ≤ 100 holds; 100 > 4, so not wet; payoff 80 > mean (100/101)²/(1 − (100/101)²) = 10000/201 ≈ 49.751 | the variant would falsify 2.11(b); Wet excludes it | Check written |
| 2.18 degenerate shapes | n = 0; l = 0, n ≥ 1; m = 0, l ≥ 1, n ≥ 1; empty fleet | n = 0: only 0 < q ≤ 1/100 and R > 0 asked, payoff = empty sum = 0; l = 0: scalar case needs l = 1 and matrix case needs n ≤ q²·0, so not wet; m = 0: l(α + β) ≤ 0 fails; empty fleet: wet, payoff 0 | agrees with the library's `Chunk.Wet` (the `service` field is asked only when 0 < n) and with 2.11(b)'s "n ≤ q²l, so l ≥ 1" | none |
| 2.18 scaling | R ↦ tR, h ↦ th, t > 0 | scalar: Σ tR(x) ≤ 4q·tR(y) iff Σ R(x) ≤ 4q·R(y); matrix: (tα, tβ) keeps n ≤ q²l and l(tα + tβ) ≤ m·tβ; payoff linear in R and in h; T·payoff(R, q, h/T) = payoff(R, q, h) | homogeneous; the size bound t·R ≥ 1/q is separate, as 2.11(b), 2.12(d) and 3.14(f) state it | Check written |
| 2.18 against the library | AX/Shape.lean, extraction lines 42–55 and 78–83 | q_pos, q_le, rate, service (scalar ∀ i k; matrix ∃ a b > 0) ; payoff (1 − 20q)·Σ_i Σ_j R(x i j); Fleet.Wet ∀ k; Fleet.payoff Σ_k height k · payoff | same definitions | none |
| 1.3(b), the `WithAbs` sentence | ‖x‖ = v(x), x, y ∈ K | ‖x + y‖ = v(x + y) ≤ max(v x, v y) since v is nonarchimedean; ‖1‖ = v(1) = 1; matrix [[1,1],[p,2p]] over ℚ_p with a = (1, 1/p), b = 1: ‖det‖ = 1/p = ∏ a_i b_i | the hypotheses of CompactOperators §1.8 hold for K | sentence added |
| 2.8 route and unit, Sep09 scope | r = 1/4, p = 1/2 (q = 1/2) | ratios q/(1 − r) = 2/3, 1 − r = 3/4, q = 1/2 = (2/3)(3/4); given ρ_I, ρ_J ∈ (0, 1), r = 1 − ρ_J and q = ρ_I·ρ_J < 1 − r, so r < p | the lemma covers exactly the ratios in (0, 1); ρ = 0 stays with the unit's own route and its third Check | locator scoped |
| 2.10 *Needs:* | win_P | defined as bonus(·, ·) of 2.6 | 2.6 used | §2.6 added |
| 3.14 *Needs:* | gross; (e) | taps, products, bills: ArithmeticTensorProductFormulaPartII §§6.1, 6.2; stock and tap rules: its §6.3(b), (c) at the open head | used | §§6.1–6.3 added |
| Boundaries, KPZUniversalityClassDictionary §3.2 | its recursion f[(x,k)→(z,m)] = max_y f[(x,k)→(y,m+1)] + f_m(z) − f_m(y); heights G = −L: G(k+1, i+1) = max(G(k+1, i), G(k, i+1)) + z(b_ik) | lines discrete and time continuous on one side; both discrete on the other | "semi-discrete counterpart" is accurate | reworded |
| Boundaries, SubspaceTheorem §9.2 | the row bound with b ≡ 1 and a_i = max_j \|A_ij\| | ‖det A‖ ≤ ∏_i a_i·1 = ∏_i max_j \|A_ij\| | the case b ≡ 1 of §1.8 | reworded |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.14 | ArithmeticTensorProductFormulaPartII §6.1 | open head (#7877 at 9ef0e35) | yes: taps, products, bundles | a/C03, b/C03 |
| 3.14 | ArithmeticTensorProductFormulaPartII §6.2 | open head | yes: bills, stocks | a/C03, b/C03 |
| 3.14 | ArithmeticTensorProductFormulaPartII §6.3 | open head | yes: (b) stock rules, (c) tap rules | a/C03, b/C03 |
| 2.8 | QueueingNetworksAndReversibility §3.5 (unit of this package) | `additions/geometric-exchanges-and-sweeps.md` | yes: its statement on the exchange, its bullets *Sweeps* and *Heights* | labels as the unit has them |
| 1.3 | CompactOperators §1.8 (unit of this package) | `additions/weighted-determinant-bound.md` | yes, for K made a normed field by `WithAbs.normedField` | a/C04 |

## Checks

**Elaboration.** `lake env lean packages/ActivationOfProjectedProductsPartIII/Suggested.lean`, run from the content checkout, prints three warnings (`declaration uses 'sorry'` at lines 102, 130 and 206, the three headline theorems) and no error. Only the module docstring changed.

**Binders.** I put a `#check @name` for each of the 18 declarations at the end of a scratch copy of the file and elaborated it once. The elaborated types match the README statements and the earlier signatures: every hypothesis stands in each declaration's own signature (`IsNonarchimedean ⇑v` and `o : ι` in `exists_le_of_two_spins`; `CharZero K`, `0 ≤ k`, `0 < ε` and `I` inside the eventuality in `eventually_exp_neg_le_registerMult`; `0 ≤ A i` and `StormCondition l m n a b q` in `storm_estimate`). Nothing changed.

**Supplier Lean unit.** `additions/geometric-exchanges-and-sweeps.lean` (docstring changed) elaborates after `import Mathlib`, the header of the supplier's `Suggested.lean`, with one `sorry` warning and no error.

**Dependency check.**

```
depcheck: 110 roadmaps, 505 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
sections: 0 finding(s) against 962782003c3a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

**Citations resolver** (after the edits). The README no longer has any citation of ActivationOfProjectedProductsPartII with a section id. Two leads remain, CompactOperators §1.8 and QueueingNetworksAndReversibility §3.5: these are the units this package adds, not on main by design. No Lean name was found unresolved.

## Notes for the maintainer

- `design/plan.json` still lists `roadmap:ActivationOfProjectedProductsPartII §4.14(d)` among the prerequisites of 2.7, 2.11, 2.12, 3.14 and 3.15. This brief keeps the plan as the accepted design has it and allows only the removal of a `gaps` entry, which this was not. The README now has these definitions in 2.18 instead.
- The package report's instruction to add `ActivationOfProjectedProductsPartII §4.14(d)` to five *Needs:* lines once Part II is in the merge order no longer applies. When Part II is written, its section on chunks and fleets can cite or take over 2.18. If ownership then moves to Part II, the move must leave this roadmap after Part II in the merge order.
- No Lean name changed. No backticked name of this roadmap was added or removed. The new section 2.18 has no declaration.
- `sources.toml`: "2.18" is added to the `cited_for` of OAI26lib, whose locator already names AX/Shape. I read AX/Shape.lean and AX/Burke/Income.lean at commit 25d68c0 through the sources service without recording entries; both belong to the OAI26lib key.
- PadicFunctionalAnalysis §1.5 is also added by the open pull request of ArithmeticTensorProductFormulaPartIII. The overlap tool lists it, and the second to merge renumbers its addition and its citations.
- Ownership: chunks, fleets, Wet and payoffs are owned here (2.18). I ran `roadmaps grep --readme-only -i` over main and the open heads. `Wet\(R, ?q\)`, `fleet` and `payoff\(` give no match. `chunk` matches only unrelated senses: small model chunks in infinity-category roadmaps and the chunkiness of a domain. The only other text is Part II's filed text, which has no roadmap.

## Beyond the filed text

- 2.18 states, in this roadmap, the definitions that the filed text listed as "Owned elsewhere and not restated: Part II §14(d)". It adds two Checks (the factor 4q; homogeneity) and a locator in AX/Shape.lean.
- The `WithAbs` sentence in the route of 1.3(b), with two Mathlib names.
- The descriptions of KPZUniversalityClassDictionary §3.2 and SubspaceTheorem §9.2 in the Boundaries.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| Opening paragraph "Owned elsewhere and not restated: Part II §14(d) (chunks …; payoff(R, q, h) …)" | 2.18; Scope; Conventions | corrected: RT-ActivationOfProjectedProductsPartIII~1a/F01, RT-ActivationOfProjectedProductsPartIII~1b/F01. Filed: owned by Part II §14(d) and not restated. Now: stated in 2.18 with the filed content, and said to belong to the planned Part II (the family's Part II §14(d)), because Part II has no text a citation can reach. |
| §3 | 1.3 | same statement; the route names `WithAbs.normedField` (a/C04) |
| §7 | 2.7 | corrected: RT-ActivationOfProjectedProductsPartIII~1a/F01, ~1b/F01. Filed "Needs: §§1, 6; Part II §14(d)"; now *Needs:* §§1.1, 2.6 and 2.18 |
| §8 | 2.8 | same statement; the parts of the addition are cited by its own labels (a/C02, b/C01), and Sep09 Lemma 2.3 is cited for ratios in (0, 1) (a/C05); in the unit, "output theorem" is reworded (a/N01) |
| §10 | 2.10 | same; the *Needs:* line adds §2.6 (C03) |
| §11 | 2.11 | corrected: RT-ActivationOfProjectedProductsPartIII~1a/F01, ~1b/F01. Filed "with Wet(R, q) (Part II §14(d))" and "Needs: §§6, 8, 10; Part II §14(d)"; now "(2.18)" and *Needs:* §§2.6, 2.8, 2.10 and 2.18 |
| §12 | 2.12 | same statement; the *Needs:* line adds §2.18 (a sentence cited Part II before) |
| §14 | 3.14 | same statement; the *Needs:* line adds §2.18 and ArithmeticTensorProductFormulaPartII §§6.1–6.3 (C03) |
| §15 | 3.15 | corrected: RT-ActivationOfProjectedProductsPartIII~1a/F01, ~1b/F01. Filed "Needs: Part II §14(d); …"; now *Needs:* §2.18; … |
| §16 | 3.16 | same statement; the *Needs:* line adds §2.18 |
