# Repair report: FIX-RT-ActivationOfProjectedProductsPartIII~2

Both passes of red-team round 2 accept the roadmap and raise no finding (no P1 or P2). Between them they list seven small corrections and seven format notes, and three items appear in both passes. Each item is settled once below, under its qualified id or ids. Every one was checked against the pinned libraries, the suppliers on main and the open heads. Eight sections are applied, two are not actionable in this package and one is disputed. `Suggested.lean`, `metadata.toml`, `sources.toml`, `design/plan.json` and `additions.json` are unchanged.

## RT-ActivationOfProjectedProductsPartIII~2a/C01 (small correction) — applied

At the pin (`TauCeti/LinearAlgebra/Matrix/AbsoluteValue.lean`), `Matrix.abv_det_le_prod_of_le` takes `abv (A i j) ≤ b i`. That is the row form, the case b ≡ 1; the primed lemma is the column form, a ≡ 1. In Scope, "Already in the library": "the cases a ≡ 1 and b ≡ 1" → "the cases b ≡ 1 and a ≡ 1".

## RT-ActivationOfProjectedProductsPartIII~2a/C02, RT-ActivationOfProjectedProductsPartIII~2b/C01 (small correction) — applied

Parts II, IV and V have only filed texts on the board. Summary: "…PartII states … PartIV turns … PartV carries" → "the planned … is to state … is to turn … is to carry". 3.17, difference 1: "is to define a bank in the planned …PartIV". Boundaries: "belong to the planned …".

## RT-ActivationOfProjectedProductsPartIII~2a/C03, RT-ActivationOfProjectedProductsPartIII~2b/C03 (small correction) — applied

PressureLawsAndTaggedPacketsPartII §3.10 defines assets over L at the price of a state. Conventions: assets "taken in the same way for any price P at a width", ≡ "for P". 3.13: "For A = L^α these are the ledgers" → "For K the field L of an inner datum, P the price of a state and A = L^α …".

## RT-ActivationOfProjectedProductsPartIII~2b/C02 (small correction) — applied

The route of 1.3(b) takes |det A| = 1 from Tau Ceti `Matrix.abv_det_eq_one_of_mul_eq_one` and applies the weighted bound to C⁻¹. In the contract `### From TauCetiRoadmap.CompactOperators`: "and with a = b = 1" → "and, for C⁻¹, with a_i = exp(q_i) and b_j = exp(−p_j)".

## RT-ActivationOfProjectedProductsPartIII~2b/C04 (small correction) — applied

PressureLawsAndTaggedPacketsPartII puts labels and row names in the lowest universe, and ArithmeticTensorProductFormulaPartII puts every type there, trials included. Universes: "Sets of labels, index sets of trials and of registers, and …" → "Index sets of registers and …", adding "Sets of labels and row names lie in the lowest universe, … and so do the index sets of trials …".

## RT-ActivationOfProjectedProductsPartIII~2a/N01, RT-ActivationOfProjectedProductsPartIII~2b/N01 (format note) — not actionable in this package: which addition renumbers depends on which merges second, a merge-order matter

No edit. On main (the checkout, and d7f3be7) PadicFunctionalAnalysis Layer 1 still ends at §1.4, so §1.5 is the next free id, and the addition check accepts it. The open pull request of ArithmeticTensorProductFormulaPartIII also adds a §1.5. The second to merge renumbers its unit and its citations: here lines 137, 202, 614, 625 and 692, and `additions.json`.

## RT-ActivationOfProjectedProductsPartIII~2a/N02 (format note) — applied

In 2.18, after "*Needs:* nothing beyond the libraries.", a new paragraph in the form of 3.17's sentence: "The Checks below mention 2.6, 2.11(b), 2.12(d), 3.14(f) and the route of 3.16 for comparison only." The section check reads it as prose: 0 findings.

## RT-ActivationOfProjectedProductsPartIII~2a/N03 (format note) — applied

In the route of 3.16, the slack e of earn → κ ("for every κ > … plus κ", "δ < (κ + …)/2", "> fee − κ"); e keeps only the loss ("e = δ"). The e of 2.7 (a function on chunks) and of 3.15 (an entry, in emit_e) stays: neither section has a loss e.

## RT-ActivationOfProjectedProductsPartIII~2a/N04 (format note) — not actionable in this package: a board package carries the unit alone

A board addition record (`additions.json`) has only the keys slug, supplier, layer, group, id and title (the worker's `additions` record reader). No field carries a line for the supplier's References, so the entry for Sep09 is added in QueueingNetworksAndReversibility at the port. The unit itself gives the author, title, year, Lemma 2.3 and (2.19)–(2.21) with their pages.

## RT-ActivationOfProjectedProductsPartIII~2b/N02 (format note) — applied

CompactOperators §1.1 on main ends "give the two-sided bound used in §4.4" and states none; the filed "Known" paragraph says the same. In `additions/weighted-determinant-bound.md`: "this is the finite form of the two-sided matrix estimates of §4.4" → "this is the two-sided bound that §1.1 calls for, the finite form of …".

## RT-ActivationOfProjectedProductsPartIII~2b/N03 (format note) — disputed

3.13(f) is clause (f) of the filed §13. The family cites it as §13(f), and 3.13(d) and 3.14(a) cite it here. A section of its own would renumber a filed clause and restructure a section, which rule 4a excludes for text that is not false. The note itself finds the clause readable and correctly attributed.

## Adversarial pass (changed statements)

| statement | instances tried | values on each side | result | change |
| --- | --- | --- | --- | --- |
| Scope: Tau Ceti row and column bounds as cases of CompactOperators §1.8 | ℚ_p, A = diag(1, p); row bounds (1, 1/p), so a = (1, 1/p), b ≡ 1 | `abv_det_le_prod_of_le`: \|det A\| = 1/p ≤ 1·(1/p); weighted: Π a_i·b_i = 1/p | row form = b ≡ 1, column form (primed) = a ≡ 1 | order swapped |
| Contract CompactOperators §1.8, first use | the exchange spin: p = (0, 2 log 2), q = (2 log 2, 0), C = [[0, −1], [1, 1]] | \|C_ij\| ≤ exp(p_i − q_j): 0 ≤ 1/4, 1 ≤ 1, 1 ≤ 1, 1 ≤ 4; \|det C\| = 1 ≤ exp(Σp − Σq) = 1 | holds, with equality | none |
| Contract CompactOperators §1.8, use for C⁻¹ | C⁻¹ = [[1, 1], [−1, 0]] (C·C⁻¹ = 1 checked) | \|C⁻¹_ij\| ≤ exp(q_i − p_j): 1 ≤ 4, 1 ≤ 1, 1 ≤ 1, 0 ≤ 1/4; 1 = \|det C⁻¹\| ≤ exp(Σq − Σp) = 1 | holds; a = b = 1 would need \|C_ij\| ≤ 1, which fails in general (entry (1, 1) may reach exp(p_1 − q_1) > 1) | contract corrected |
| Conventions, assets for any price | K = ℚ_3 with \|·\|_3, P any price at a width W; A = K^α | ≤ and ≡ are defined from bill(R, ·) for every price (ArithmeticTensorProductFormulaPartII §6.2); the sum is well defined since products are monotone (§6.3(a)) | well defined for every P | wording |
| 3.13 asset form, the case of a state | fin(v), p = 3, k = 1, t_i = 2: w_i(3) = 3^(−1/2) ≈ 0.577350 on L = ℂ_3; A = L^α | w_i is a nonarchimedean absolute value (a power ≤ 1 of one); §3.10: a ledger is an asset with A = L^α at P_i | 3.13 applies with K = L and P = P_i; 3.16's asset z with values in L[X_slots] is of this kind | wording |
| Universes | α finite nonempty; trials with I finite; registers `I : Type u` | engines of PressureLawsAndTaggedPacketsPartII §1.5 take α in the lowest universe (its line 38); trials of ArithmeticTensorProductFormulaPartII §5.1 likewise ("Types live in the lowest universe"); `eventually_exp_neg_le_registerMult` quantifies `I : Type u` | consistent with both suppliers and with `Suggested.lean`; a finite set in any universe is in bijection with some Fin n of the lowest one, so no statement loses content | sentence split |
| 3.16 route, the slack κ | X = Σ_s a·mass(D(s)) + payoff(R, q, h) = 1, κ = −1/2 (> −X), δ = 1/5 < (κ + X)/2 = 1/4 | gross − fee ≥ X − 2δ = 3/5 > 1/2 = −κ, so the new board > old − κ; as κ ↓ −X, E(c, t) + X ≤ E(c, t′) | the reduction of earn holds with κ; the loss e = δ is unchanged | letter renamed |
| Unit CompactOperators §1.8, the bound §1.1 calls for | ℚ_2, σ = 1/2, w = (1, 2), w′ = (0, 0), N = diag(2, 4), S = {0, 1} | ‖N_ij‖ ≤ σ^max(w_i − w′_j, 0): 1/2 ≤ 1/2, 1/4 ≤ 1/4; ‖det N‖ = \|8\|_2 = 1/8 = σ^(Σ(w_i − w′_i)) = σ³ | the principal-minor bound of §4.4 follows, attained | clause added |
| 2.18, comparison sentence | section check after the edit | 0 findings, no CYCLE between 2.18 and 2.11 | prose, not a need | sentence added |

## Supplier citations added or changed

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Conventions (Assets) | PressureLawsAndTaggedPacketsPartII §3.10 | open head (#8410 at b8bf580) | yes, for the price of a state and its field L; the general price uses ≤ and ≡ of ArithmeticTensorProductFormulaPartII §6.2, already cited | C03 |
| 3.13 (asset form) | PressureLawsAndTaggedPacketsPartII §3.10 | open head | yes: assets for a commutative L-algebra at P_i; ledgers are the case A = L^α | C03 |
| Conventions (Universes) | PressureLawsAndTaggedPacketsPartII, Conventions | open head, line 38 | yes: labels, legs, row names and words in the lowest universe | b/C04 |
| Conventions (Universes) | ArithmeticTensorProductFormulaPartII, Conventions | open head (#7877 at 9ef0e35), line 39 | yes: "Types live in the lowest universe" | b/C04, pattern |
| contract CompactOperators §1.8 | the unit of this package | `additions/weighted-determinant-bound.md` | yes: ‖det M‖ ≤ Π a_i·b_i, for C and for C⁻¹ | b/C02 |
| unit CompactOperators §1.8 | CompactOperators §§1.1 and 4.4 | main | yes: §1.1 asks for the two-sided bound used in §4.4; §4.4 states the two-sided matrix estimates | b/N02 |

## Checks

**Elaboration.** `lake env lean packages/ActivationOfProjectedProductsPartIII/Suggested.lean`, run from the content checkout, prints three warnings, `declaration uses 'sorry'` at lines 102, 130 and 206 (the three headline theorems), and no error. The file is unchanged this round, so no declaration's type changed, and the `#check @name` comparison of the first round still holds; it was not run again. The Lean unit `additions/geometric-exchanges-and-sweeps.lean` is unchanged.

**Supplier additions.** `tauceti_roadmap_worker.additions.package_problems` against the content checkout of main, with the plan: `[]`, no problem. The three units apply under the ids 1.5, 1.8 and 3.5. `roadmaps show` at main d7f3be7 still ends PadicFunctionalAnalysis Layer 1 at §1.4, CompactOperators Layer 1 at §1.7 and QueueingNetworksAndReversibility Layer 3 at §3.4.

**Dependency check.**

```
depcheck: 113 roadmaps, 510 edges, 0 problem(s)
```

**Section check.**

```
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ArithmeticTensorProductFormulaPartII (#7877 at 9ef0e35); PressureLawsAndTaggedPacketsPartII (#8410 at b8bf580); PressureLawsAndTaggedPackets (#7656 at 4300cfd); PressureLawsAndTaggedPacketsPartIII (#8415 at bc161b8)
sections: 0 finding(s) against 4840ada0063a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

No UPWARD, CYCLE, UNRESOLVED, HELD, NO-NEEDS or UNSECTIONED line.

**Citations resolver** (after the edits). Two leads remain, CompactOperators §1.8 and QueueingNetworksAndReversibility §3.5, which are units of this package and not on main by design. No Lean name is unresolved; the two leads of the worker's run (`Spin.Leads`, `Spin.IsPivotStep`) are declarations of `Suggested.lean`.

## Notes for the maintainer

- No Lean name changed, none was added or removed, and no section id changed. No other roadmap is affected.
- At the port of the unit for QueueingNetworksAndReversibility, that roadmap's References need an entry for Seppäläinen's notes (a/N04).
- PadicFunctionalAnalysis §1.5 is added by this package and by the open pull request of ArithmeticTensorProductFormulaPartIII: the second to merge renumbers its unit and its citations (N01).
- Ownership against open work was not re-examined beyond the items: no object changed owner this round.

## Beyond the filed text

- The Universes bullet, which the filed text does not have, now says that labels, row names and the index sets of trials lie in the lowest universe, as the two suppliers have them.
- 2.18 has a sentence saying that its Checks use later sections for comparison only.
- The CompactOperators contract names the use of §1.8 for C⁻¹.

## Doubts about the filed text

None.

## Filed text

| filed section | where | status |
| --- | --- | --- |
| "Supplier roadmap" (the end goal) | Summary | reworded: Parts II, IV and V are named as planned ("is to state", "is to turn", "is to carry"); the end goal is unchanged |
| "Known" paragraph and the addition to CompactOperators | unit `additions/weighted-determinant-bound.md` | reworded: the unit adds the clause the filed paragraph gives, that §1.1 asks for this two-sided bound for §4.4 |
| §3 | 1.3; Scope; contract of CompactOperators §1.8 | same statement; the contract names the two uses that the route makes (b/C02); the Scope pairs the cases b ≡ 1 and a ≡ 1 in the filed order (a/C01) |
| §13 | 3.13 | reworded: assets are taken, as filed, for the price P of 3.13 with values in a commutative K-algebra; the README names PressureLawsAndTaggedPacketsPartII §3.10 as the case of a state's price, with K = L (C03) |
| §16 | 3.16 | same statement; in the route the slack written e is now κ (a/N03) |
| §17 | 3.17 | reworded: difference 1 speaks of the inequality that is to define a bank in the planned Part IV |
| Opening paragraph "Owned elsewhere and not restated: Part II §14(d)"; §§7, 11 and 15 | 2.18 and its users | corrected: RT-ActivationOfProjectedProductsPartIII~1a/F01, RT-ActivationOfProjectedProductsPartIII~1b/F01 (carried as corrected; this round adds the comparison sentence under 2.18's *Needs:* line) |
