# Review of TransitiveModelsAndAbsoluteness (pull request #7280 at dea87c1)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `7bd4391`. Every changed passage was checked against the pinned Tau Ceti and Mathlib and recomputed: the corrected 1.3 (the library proves only the transitive-set and ordinal formulas `Δ₀`), the domain and range clause of 5.1, 2.4 widened to transitive classes satisfying ZFC, the 3.2 Check, the conventions and the dependency lines are all true, so there is no finding. Accepted; two small corrections (the route of 5.2 asks 2.4 for a bijection, but 2.4 only gives a function onto `x`; and in untouched scope text, a pointer to Forcing names the wrong item for bounded formulas) and one format note, none blocking. One question asks why a true Check was deleted from 2.2. Nothing is left for a human to decide beyond the fact that the main source could not be read.

## C01 — The route of 5.2 takes a bijection from an ordinal onto `x`, but 2.4, widened here to support that route, only gives a function with ordinal domain and range `x`

An implementer following the route of 5.2 (line 724) looks to 2.4 for a bijection that 2.4's last item (lines 498–499) does not state. The route only needs two facts. First, the range of `j f` is `j x`: this is 5.1's new clause, applied with domain `α` and range `x`, both in `M`. Second, `(j f) ξ = j (f ξ) = f ξ`. So a function from `α` onto `x` is enough. The smallest repair is in the route: "take in `M` a function `f` from an ordinal `α` onto `x` (§2.4); then `j f` is a function from `α` onto `j x` with …". Alternatively, 2.4's last item could state a bijection, which ZFC in `C` gives equally well.

## C02 — Untouched text: Scope and ownership (lines 858–861) points bounded formulas to Forcing Layer 4 item 1, but Forcing, whose scope this pull request rewrites, keeps the `Δ₀` fragment in its Layer 3 item 3

A reader who follows the pointer finds, in Forcing Layer 4 item 1, the inherited structure on a transitive carrier, the ZFC sentences and the codings with interpretation lemmas, but not bounded formulas. Forcing defines the `Δ₀` fragment in Layer 3 item 3, and its revised ownership paragraph (Forcing README, line 607 at this head) names that item. A repair: "The language of set theory, the ZFC sentences and the structure on a transitive set belong to Forcing, Layer 4, item 1, and bounded formulas to Forcing, Layer 3, item 3; these and the absoluteness of bounded formulas for transitive sets are implemented in the Tau Ceti library …".

## N01 — The list of `Δ₀` notions in 1.3, six of them new, carries no locator

Giving the source's lemma that lists these notions would let a reader check the list against it (the References cite Jech, Chapter 12, for transitive models and bounded formulas). I could not open a legal copy, so I cannot name the number.

## Questions for the author

- Was the Check deleted from 2.2 (the one about the least `κ` with `V_ κ ⊨ Theory.zfc`) removed because it was thought false? It is true. Suppose `κ` is least with this property and cf `κ > ω`. Reflection inside `V_ κ`, applied to the satisfaction formulas for `Σ_n` formulas, gives `γ_0 < γ_1 < … < κ` with `V_ γ_n` `Σ_n`-elementary in `V_ κ`. Their supremum `λ < κ` then has `V_ λ` elementary in `V_ κ`, so `V_ λ ⊨ ZFC`, which contradicts minimality. Also `κ > ω`, since `V_ ω` fails Infinity. If the Check was deleted because this argument needs a satisfaction predicate for `Σ_n` formulas defined inside the model, which no section states, the deletion stands, and the Check of 3.2 makes the same point. Otherwise it could be restored. What stopped me: the description does not say why it was deleted.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: ZF axioms in weak forms | Tau Ceti `set.pairing`, `union`, `powerSet`, `replacement` | pairing is `∀ x y, ∃ z, x ∈ z ∧ y ∈ z` (contains, not equals); Replacement: image contained in a set | agrees | none |
| Conventions: `Δ₀` built from `⊥`, atomic, `imp`, `allMem` | constructors of `IsDeltaZero` | falsum, of_isAtomic, imp, allMem: four constructors, four named; the old text omitted `⊥` | agrees | none |
| 0.2: `ZFSet.IsFunc` is Mathlib's | Mathlib `SetTheory/ZFC/Basic.lean`; Tau Ceti `Function.lean` | `IsFunc` defined in Mathlib; `IsInjFunc` in Tau Ceti | agrees | none |
| 0.4 (sample): names `transitiveClosure`, `hereditarilyLT` | Suggested.lean; both pins | declared as `TauCetiRoadmap.TransitiveModelsAndAbsoluteness.transitiveClosure`/`hereditarilyLT`; no `ZFSet.transitiveClosure` at either pin | README now matches Lean | none |
| Layer 0 Dependencies | *Needs:* of 0.1–0.4 | 0.1 libraries, 0.2 §0.1, 0.3 Mathlib, 0.4 §0.3: identical to the paragraph | agrees | none |
| 1.3 (sample): library has `Δ₀` formulas only for transitive sets and ordinals | every `isDeltaZero_*` theorem in Tau Ceti | only `isDeltaZero_isTransitiveFormula`, `isDeltaZero_isOrdinalFormula`, plus connective lemmas | true | none |
| 1.3: `set.singletonFormula` is `∀ t, t ∈ y ↔ t = x` | `Pair.lean` definition, `v 0 = x`, `v 1 = y` | `∀' (mem &0 (v 1) ⇔ &0 = v 0)`; `∀'` is not `allMem`, so not `IsDeltaZero` | true | none |
| 1.3: new `Δ₀` targets (singleton, pairs, function, injection, surjection) | `y = {x}` as `x ∈ y ∧ ∀ t ∈ y, t = x` at `(∅,{∅})`, `(∅,{∅,{∅}})`; surjection with `∃ p ∈ f ∃ u ∈ p ∃ a ∈ u` | true and false, as in `ZFSet`; every quantifier bounded | true | N01 |
| 1.3 Check with `ω ∈ C` | `C` = countable transitive `N ⊨ ZFC` of 4.2, `y = P(ω) ∩ N` | `#y ≤ ℵ₀ < 2^ℵ₀ = #P(ω)`; realization applies only at `x = ω ∈ C` | true; hypothesis needed | none |
| 2.2 (sample): deleted Check | least `κ` with `V_κ ⊨ ZFC`, suppose cf `κ > ω` | Σ_n-reflecting `γ_n < κ`, sup `λ < κ`, `V_λ ≺ V_κ`: contradiction; cf `κ = ω`, `κ > ω` | the deleted Check was true | question |
| 2.4 (sample): last item for transitive `C ⊨ ZFC` | `C = V_κ`, `κ` inaccessible (not an inner model), `x = V_ω`; `x = ∅` | bijection `ω → V_ω` lies in `V_κ`; `∅` has domain `0`; both statements `Δ₀`, hence absolute | true | none |
| 3.2 (sample): Check, least `β` is above `ω`, cofinality `ω` | `γ_n` = least `Σ_n`-reflecting level, each `< β₀` | `β₀ = sup γ_n`, cof `ω`; `V_ω ⊭` Infinity so `β₀ > ω`; old text did not exclude `ω = ℵ₀.ord` | true; fix needed | none |
| 5.1: domain of `j f` is `j d`, range `j r` | `f = id` on the critical point `κ`; `f = ∅` | old pointwise reading: `dom (j f) = j κ ≠ κ`; new: `j d = j κ`. `j ∅ = ∅` | new true, old false | none |
| 5.2 (sample): *Needs:* adds 4.2 | the Check's `σ` comes from 4.2; 4.2 needs 0.1, 0.4, 3.2, 4.1 | no path back to 5.2; the section check reports 0 | true | none |
| 5.2 route against 2.4 | route uses `range (j f) = j x`, `(j f) ξ = f ξ` | holds for a surjection; 2.4 gives a surjection, the route says bijection | wording mismatch | C01 |
| Scope: bounded formulas at Forcing Layer 4 item 1 | Forcing Layer 4 item 1, Layer 3 item 3, ownership paragraph | `Δ₀` fragment defined at Layer 3 item 3; Layer 4 item 1 lacks it | wrong item | C02 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Scope and ownership (untouched) | Forcing Layer 4, item 1 | yes (this head) | partly: language, ZFC sentences, structure; bounded formulas are Forcing Layer 3, item 3 | C02 |
| 5.2 *Needs:* (changed) | own §§1.4, 2.4, 4.2, 5.1 only | yes | yes (2.4 widened to transitive `C ⊨ ZFC`) | C01 on wording |

- Source locators: 15 in the README (Jech 7, Kanamori 4, Kanamori–Magidor 3, Schindler 1). None was checked against its text: all four books are paywalled at Springer.
- Library declarations opened at the pins: Tau Ceti `DeltaZero.lean` (`IsDeltaZero`, every `isDeltaZero_*` lemma), `ZFC.lean` (module docstring, axiom definitions), `Pair.lean` (`singletonFormula`, `IsTransitive.realize_*`), `Function.lean` (`IsInjFunc`, `IsTransitive.realize_isInjFuncFormula`), `Ordinal.lean` (both `Δ₀` lemmas and their realizations), `ZFSet.lean` (three `IsTransitive` lemmas); Mathlib `SetTheory/ZFC/Basic.lean` (`ZFSet.IsFunc`).
- Cross-roadmap citations resolved: Forcing Layer 3 item 3, Layer 4 item 1 and the ownership paragraph at this head. AdmissibleSets §1.6 and its contract at its head now cite §§0.4, 2.3 and 4.1 here, so the Scope sentence this change deletes was stale. The MeasurableCardinalsAndUltrapowers contract at this head uses no wording that 5.1 changed.
- The record against the merge base: identical headings (all six layers and every section). One Check bullet was deleted (2.2), and the Scope sentence about AdmissibleSets, with its pull-request URL, was removed. No item was removed or reduced to a name.
- Dependency check: `depcheck: 50 roadmaps, 171 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. The pull request changes nothing outside its fifteen listed folders.
- Elaboration: `lake env lean` on Suggested.lean exits 0 with 34 `sorry` warnings and nothing else. The pull request does not change Suggested.lean, and none of its elaborated signatures lost a binder.
- `metadata.toml`: `topic = "math.LO"`, `core = true`, correct for logic.
- Overlap check: read AdmissibleSets, ConstructibleUniverse, FineStructureOfL and ZeroSharpAndTheCoveringLemma (open), and MeasurableCardinalsAndUltrapowers, Forcing, HanfNumbers and InfinitaryModelExistence (main). Shared objects:
  - the Mostowski collapse and `H_κ`: owned here; AdmissibleSets cites §§0.4, 2.3 and 4.1;
  - the `Δ₀` fragment: owned by Forcing Layer 3 item 3 and cited here;
  - the `Δ₀` notions of 1.3 for `set`: owned here. AdmissibleSets states "function with domain `x`" as `Δ₀` for its own `set⁺`; it is open, so it cites main. Its contract still names `ZFSet.hereditarilyLT`, which is not the name Suggested.lean declares.

Source independence: changed passages only. I compared 12 changed passages with the pinned Tau Ceti docstrings (`ZFC.lean`, `Pair.lean`, `Ordinal.lean`, `DeltaZero.lean`). One statement of a dozen words, on the weak forms of the axioms, shares its wording with the `ZFC.lean` docstring of the project's own Apache-2.0 library, and the mathematics forces that wording. Jech, Kanamori, Kanamori–Magidor and Schindler could not be read. Largest share: Jech, 7 of 15 locators. Contents not compared, since no layer was added, removed or reordered.

Research link: Layers 4–5 (the collapse, critical points, embeddings of the universe, direct limits) are the tools of the theory of measurable cardinals and ultrapowers that begins with Scott's work (Kanamori–Magidor 1978, §§2, 17). Layers 0–2 are the theory of transitive models (Jech 2003, Chapter 12) that the Forcing roadmap uses for its grounds. This rests on the README's summary and references.

Scope: mainstream mathematics — the headline targets are textbook theorems of Jech, Set Theory (Springer Monographs in Mathematics, 2003), Kanamori, The Higher Infinite (Springer, 2nd ed., 2009) and Kanamori–Magidor (Lecture Notes in Mathematics 669, Springer, 1978); for each, the sources service confirmed Springer's DOI prefix, but the pages are paywalled. The change only corrects.

## Not verifiable

- Jech (2003), Kanamori (2009), Kanamori–Magidor (1978) and Schindler (2014) are paywalled at Springer, and the sources service found no legal copy. So the locators of the changed passages, 2.2 (Jech, Chapter 12; Kanamori, §1) and 5.2 (Kanamori, §5; Jech, Chapter 17), were not checked against the text.
- Nine targets of the seeded sample (1.1, 1.2, 2.1, 2.3, 4.1, 4.2, 5.3, 5.4, 5.5) lie in text the change leaves untouched, and a review of the change does not re-check them.

Automatic checks set aside as false positives: six backticked names were read as this roadmap's own undeclared declarations: those on the *Needs:* lines of 0.1, 0.2, 1.3 and 2.1, and one in 1.2 written without its namespace prefix. All six are Tau Ceti declarations at the pin, and all lie in untouched text.

## Source issues

- none

## For the human reviewers

- Not tested: Jech, *Set Theory* (2003), carries 7 of the 15 locators and is paywalled. Neither its text nor its table of contents was read, so the wording of the changed passages was not compared with it. No layer changed, so no comparison of arrangement was required.
