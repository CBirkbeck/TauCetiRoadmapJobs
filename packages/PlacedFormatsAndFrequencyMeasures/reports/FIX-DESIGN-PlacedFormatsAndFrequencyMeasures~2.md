# FIX-DESIGN-PlacedFormatsAndFrequencyMeasures~2

Repair of the design after the review REV-DESIGN-PlacedFormatsAndFrequencyMeasures (head efffc2f). One finding (F01), three small corrections (C01–C03) and two format notes (N01, N02). All were verified and applied; none is disputed. The review's question for the author (monotonicity in 4.13) was also answered with a one-phrase correction (see the end).

## F01 (P2) — applied

The review is right. In the zero monoid (1 = 0 in K) no entry is nonzero. So no two labels are confusable at any position: for Λ = {l, m} the identity is recoverable at q ≠ p, although it is not constant. Also supp rec_p(f) = ∅ for every f. Each Check now opens with "If 1 ≠ 0 in K" and ends with the zero-monoid instance as a negative control.

- 3.9, first Check: "For the identity f of Λ, rec_p(f) makes …" → "If 1 ≠ 0 in K, then for the identity f of Λ, rec_p(f) makes …", plus one sentence: for K with one element no labels are confusable and the identity is recoverable at q although it is not constant.
- 3.10, first Check: "supp rec_p(f) is {p} when …" → "If 1 ≠ 0 in K, the support tuples of rec_p(f) are the values of f, so supp rec_p(f) is {p} when …", plus: for K with one element supp rec_p(f) = ∅ for every f (3.7, Checks).

**The same defect elsewhere.** I searched every Check of Layer 3 that reads off supports or confusability.
- 3.9, fourth Check ("The record has score 0"): "a record built on leg(p, w) with w ≠ 0 would not be fixed by sc_t" was also false in the zero monoid, where all label factors are equal. It was also false when w vanishes on the values of f, or when t = 1. It now reads: "If 1 ≠ 0 in K and t ≠ 1, a record built on leg(p, w) with w(f(l)) ≠ 0 for some label l would not be fixed by sc_t", followed by the reason: (M4) matches each support tuple only to itself, and (M3) then asks w(f(l)) = t·w(f(l)).
- 3.7, first Check ("Padding is ignored"): its conclusion holds for every K, but the reason given ("the supports are single tuples") fails when Λ = ∅ or 1 = 0. I added "(both empty when Λ is empty or 1 = 0 in K)".
- In the plan, the tests `local_to_position`, `record_score_zero`, `not_cancellative` and `support_record` carried the same unqualified claims. They now carry the hypothesis 1 ≠ 0.
- Left unchanged because they are true for every K: the second Check of 3.9, the Checks of 3.8, the second Check of 3.10, and the Checks of 3.11. The third Check of 3.9, the second of 3.7 and the second of 3.8 already had the hypothesis. 3.9(f) assumes 1 ≠ 0 already.

## Small corrections and format notes (all applied)

- **C01.** 4.12 now has the filed clause letters, so the Conventions' numbering sentence holds everywhere. The General fact and the Definition stand as unlettered paragraphs, as in the filed §12. Old (c) → (a) (divisibility) and old (d) → (b) (tails, limits, not principal). Updated to follow:
  - the Route ("the General fact gives (a)"; "For (b) … by (a)");
  - the Status ("The General fact is a general statement");
  - 4.16's Deduction ("4.12(a), (b)");
  - the PartII consumer entry ("4.12(b)");
  - the list of general facts under Scope ("(4.12)").
  No other citation of a clause of 4.12 exists in the README or the plan.
- **C02.** Confirmed: on main, QuadraticFormInvariantsPartII Layer 6 ends with §6.5. The open pull request of ValuationsOfOrderedFields adds a §6.6 "Maximal subfields of henselian valuation rings" there, matching `packages/ValuationsOfOrderedFields/additions.json`.
  - Every "QuadraticFormInvariantsPartII §6.7" now cites the planned section by its layer and title: the Conventions, the Route of 0.2, the Dependencies of Layer 0, the Comparison in 4.14, Scope, and the contract. The needs line of 0.2 already did so.
  - The Conventions say why the id is not given.
  - The contract now says that the ValuationsOfOrderedFields section is the case of a henselian valuation ring of residue characteristic 0 of the planned statement. That section does not give the henselianity of valuation rings of algebraically closed fields, nor residue characteristic p, which 0.2 needs when K has characteristic p.
  - In the plan, the suppliers entry now has `"Layer 6"` in place of `"§6.7"`, and the two gap details are reworded to match. The `gaps` entries (slugs, supplier, layer, needs) are unchanged.
  - BilinearComplexityAndBorderRank §2.5 is kept: on main that Layer 2 ends with §2.4, and no board package or open pull request adds to it.
- **C03.** The Summary's third paragraph now says: ArithmeticTensorProductFormula states layouts of finite sets, views, scores and boxes; ArithmeticTensorProductFormulaPartII states layouts of any set in the full-product variant. On a finite set, Cartesian decompositions are the layouts of the first; on any set, they are layouts of the second exactly when their support is finite. This agrees with 1.1(f) and with ArithmeticTensorProductFormulaPartII §3.1(a), which I read at the head of its open pull request: "A layout L of a set X, finite or not", with the Check {0, 1}^ℕ.
- **N01.** 1.2 is added to the needs line of 4.16, to the 4.16 clause of Layer 4's Dependencies, and to the plan's prerequisites for 4.16 (`target:1.2`).
- **N02.** The bullets on Definition 3.6 and on the common-height paragraph are rewritten freely. Definition 3.6 is now given through the formula Σ_ℓ ⊗_x e_(r_x(ℓ)) and "jointly injective"; the paragraph through "one free ultrafilter on ℤ_(>0) … can be taken to contain nℤ_(>0) for every n ≥ 1". I measured the longest shared word run against the manuscript's extraction with a scratch script. It is now 3 words for Definition 3.6 ("definition 3 6", the id) and 4 words for the common-height bullet ("for the pressure and"). A first rewording reached 9 words and was replaced before submission. The bullets on Definitions 3.7 and 3.12 were left as they were (3 and 4 words).

## Checks run

Dependency check (after the last edit):

```
candidate: PlacedFormatsAndFrequencyMeasures is not in the merge order yet; checked as if placed after PressureLawsAndTaggedPacketsPartII (the intake inserts it when its design is accepted)
depcheck: 160 roadmaps, 1129 edges, 0 problem(s)
```

No UPWARD or CYCLE line.

Section check: **the check itself failed**, twice, with the same output. Nothing was checked, and I changed nothing in the roadmap because of it:

```
sections: the check itself failed (no copy of the content checkout to check in: error: invalid object 100644 0d0479f5e9821536354b5d994d56ace5d6b12fcf for 'TauCetiRoadmap/AlgebraicTopology/Suggested.lean'
error: invalid object 100644 0d0479f5e9821536354b5d994d56ace5d6b12fcf for 'T); nothing was checked, and this is not a finding against the roadmap
```

What the changed needs text cites:
- the new need of 4.16 is this roadmap's own §1.2;
- the Layer 0 Dependencies now name QuadraticFormInvariantsPartII Layer 6, which exists on main, with the roadmap's name before each kind in that mixed list;
- no `*Needs:*` line gained a citation of another roadmap.

No line I added contains the word "supplier" (so no new edges for depcheck), a `gap:` token or "must provide".

No gate failures were listed for this round. There is no `Suggested.lean` at the design stage, so nothing was elaborated. `sources.toml` is unchanged: no source was added or dropped.

## Adversarial pass on the changed statements

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 3.9 Check 1 (with 1 ≠ 0) | K = 𝔽₂, Λ = {l, m}, P = {p, q}; K = {0}; Λ = ∅ | 𝔽₂: support tuples l, m with a(l,l) = a(m,m) = 1; at q, l ∼_q m, so l, m are confusable and only constants are recoverable; at p, confusable iff equal. {0}: all entries 0, no pair confusable, the identity is recoverable at q and not constant. Λ = ∅: vacuous | true with the hypothesis; false without it | hypothesis and negative control added |
| 3.9 Check 4 (score 0) | K = ℚ, Λ = I = {l}, f = id, w(l) = 1, t = 2; w = 0; t = 1; K = {0} | ℚ: a matching must relate l to l by (M4) (a(l,l) = 1 forces j = l); (M3) asks 1 = 2, so there is no matching and sc_2 moves it. w = 0 or t = 1: fixed. {0}: all factors equal, so fixed | true with 1 ≠ 0, t ≠ 1, w(f(l)) ≠ 0 | restated |
| 3.10 Check 1 (with 1 ≠ 0) | K = 𝔽₂, f : {l, m} → {0, 1} injective; f constant; K = {0} | 𝔽₂: support tuples {0, 1} differ only at p, so supp = {p}. Constant: one support tuple, supp = ∅ = supp 1. {0}: support empty, supp = ∅ although f takes two values | true with the hypothesis | hypothesis and negative control added |
| 3.7 Check 1 (parenthesis) | Λ = {l}, K = ℚ; Λ = ∅; K = {0} | ℚ: supports {0} and {*}, scores 0 = 0, entries 1 = 1, matched. Λ = ∅ or {0}: both supports empty, the empty relation matches them | true in all cases | parenthesis added |
| 4.12(a) (filed letter) | principal ultrafilter at 3; 𝔴 finer than the tails; n = 4 | image principal at 6 ∌ multiples of 4 (the Check); 4 ∣ m! for m ≥ 4, and {m ≥ 4} ∈ 𝔴 | statement unchanged, letter as filed | relettered |
| 4.12(b) (filed letter) | N = 5; t ∈ ℕ_(>0) fixed | {t ≥ 5} ⊇ 6ℕ_(>0) ∈ 𝔲 by (a); 2t ∤ t, so {t} ∉ 𝔲 | statement unchanged | relettered |
| 4.16 Deduction citing 4.12(a), (b) | manuscript's two requirements | "contains every set of multiples" = (a); "free" = (b) | consistent | citation follows the letters |
| 4.13 "monotone between bounded functions" | Ω = ℕ; a mean extended with m(id) = −1 | evaluation at 0 on the bounded functions, extended to ℝ·id with m(id) = −1, then to all functions (`LinearMap.exists_extend`): it is a mean of PressureLawsAndTaggedPacketsPartII §1.4, and 0 ≤ id but m(id) = −1 < 0 = m(0). Bounded a ≤ f ≤ b gives a ≤ m(f) ≤ b (that section's API) | the unqualified "monotone" is false; the qualified one is true | qualified |
| Summary sentence (C03) | finite I; {0, 1}^ℕ; finitely supported sequences; I = ∅ | finite I: Cartesian decompositions = layouts of ArithmeticTensorProductFormula §2.2(b) (1.1(f)). {0, 1}^ℕ: a layout of ArithmeticTensorProductFormulaPartII, support ℕ, not a Cartesian decomposition ((F3) fails on the constants). Finitely supported sequences: a Cartesian decomposition with support ℕ, not a layout (the family "1 everywhere" is not glued). I = ∅: both, with empty support | "layouts of the second exactly when their support is finite" holds in each case | reworded |
| Contract: relation to the ValuationsOfOrderedFields section | ℚ((t)) with ℚ[[t]]; 𝔽_p(s)((t)); valuation ring of an algebraically closed K^U of characteristic p | ℚ maximal and a coefficient field (both statements). 𝔽_p(s)((t)): a maximal subfield is not a coefficient field (that section's own Check), so residue characteristic p is outside it. The planned statement covers K^U through "henselian and integrally closed in a perfect field" (K^U is perfect), and its henselianity clause covers the ring; the ValuationsOfOrderedFields section assumes henselianity | the contract's sentence is true | sentence added |
| 4.16 bullet on Definition 3.6 (reworded) | the manuscript's formula | Σ_(ℓ∈A) ⊗_x e_(r_x(ℓ)), with A finite and nonempty and the records jointly distinguishing the letters (OAI26AHP line 498–504) | accurate | reworded |
| 4.16 bullet on the common height (reworded) | the manuscript's paragraph | one nonprincipal ultrafilter on the positive integers for the pressure and all later limits; it may be taken to contain nℤ_(>0) for each n (OAI26AHP line 647–652) | accurate | reworded |

## Filed text

| filed section | where in the roadmap | status |
|---|---|---|
| §9, §10 | 3.9, 3.10 | statements not touched; only the design's own Checks changed, and the filed text has no Checks there |
| §12 | 4.12 | same: the General fact and the definition are unlettered, and (a), (b) are the filed clauses under their filed letters (before this repair they were (c), (d)) |
| §13 | 4.13 | reworded: "Means are monotone" now reads "monotone between bounded functions", the filed sense, since the filed means are those of ArithmeticTensorPricesPartII §4.1 on bounded functions; here they are read through PressureLawsAndTaggedPacketsPartII §1.4 |
| §14, addition (1) | contract under QuadraticFormInvariantsPartII; 0.2 | reworded: statement unchanged; the planned section is cited by its layer and title, not by the expected id §6.7 |
| §16 | 4.16 | reworded: two manuscript reports restated more freely; needs gain §1.2 (legs(x)), which the first bullet uses |

## Beyond the filed text

- The hypothesis 1 ≠ 0 and the zero-monoid negative controls in the Checks of 3.9 and 3.10. The parenthesis in the first Check of 3.7.
- The sentence in the contract relating the planned QuadraticFormInvariantsPartII section to the section ValuationsOfOrderedFields adds to the same layer.
- The need of 4.16 on 1.2.

## For the maintainer

- The id of the planned section of QuadraticFormInvariantsPartII is left to the package stage:
  - 6.6 if it is added to main before the ValuationsOfOrderedFields addition;
  - 6.7 after it.

  No `*Needs:*` line names the id, so no citation has to follow it.
- 4.12's clauses (a), (b) are now the filed §12(a), (b), which the later parts of the family cite. No roadmap on main or in an open pull request cites the old letters.
- The section check could not run in this checkout (a broken object in the tool's copy of the content repository). The next round should run it again.
- Ownership against open pull requests was checked for the objects this repair touches: the planned QuadraticFormInvariantsPartII section against the ValuationsOfOrderedFields addition, and the layouts of ArithmeticTensorProductFormulaPartII.
- Answer to the review's question (4.13): yes. "Monotone" meant monotone between bounded functions, as the first sentence of 4.13 and PressureLawsAndTaggedPacketsPartII §1.4 say. The second place now says so too. No Check or route uses monotonicity on unbounded functions.
