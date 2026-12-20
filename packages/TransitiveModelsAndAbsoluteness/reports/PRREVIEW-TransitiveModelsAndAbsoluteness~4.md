# Review of TransitiveModelsAndAbsoluteness (pull request #7280 at 4cd81a7)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 55 changed lines since `7bd4391`. The folder is unchanged since the head the previous review read; every changed passage was checked again against the pinned Tau Ceti and Mathlib and recomputed (the corrected 1.3, the domain and range clause of 5.1, 2.4 widened to transitive classes satisfying ZFC, the Checks of 1.3 and 3.2, the conventions, the dependency lines), and all are true, so there is no finding. Accepted; four small corrections (the route of 5.2 asks 2.4 for a bijection that 2.4 does not state; a true Check was deleted from 2.2; the description reports a change to the MeasurableCardinalsAndUltrapowers Lean file that this head does not contain; and, in untouched scope text, a pointer to Forcing names the wrong item) and one format note, none blocking. For a human: the main source could not be read.

## C01 — The route of 5.2 takes a bijection from an ordinal onto `x`, but 2.4, widened here to support that route, only gives a function with ordinal domain and range `x`

An implementer following the route of 5.2 (line 724) looks to 2.4 for a bijection that 2.4's last item (lines 498–499) does not state. The route needs only two facts: the range of `j f` is `j x` (the new clause of 5.1, with domain `α` and range `x`, both in `M`, and `j α = α`), and `(j f) ξ = j (f ξ) = f ξ`. Then every member of `j x` is some `f ξ ∈ x`, and `x ⊆ j x` because the members of `x` are fixed. So a function from `α` onto `x` suffices. The smallest repair is in the route: "take in `M` a function `f` from an ordinal `α` onto `x` (§2.4); then `j f` is a function from `α` onto `j x` with …". Alternatively 2.4's last item could state a bijection, which ZFC in `C` gives as well.

## C02 — The Check deleted from 2.2 (the least `κ` with `V_ κ ⊨ Theory.zfc` has cofinality `ω`) was true, and with it 2.2 loses its only witness that ZFC in `V_ κ` does not give the closure condition

The third item of 2.2 is an equivalence with the closure condition, and its last item gives ZFC from inaccessibility; the deleted Check was the control that the converse of the last item fails. It is true: if `κ` is least and of uncountable cofinality, then for each formula the function sending `α < κ` to the least level holding witnesses for all tuples of `V_ α` is defined in `V_ κ` and bounded below `κ` by Replacement there; countably many such functions have a common closure point `γ < κ`, so `V_ γ` is an elementary substructure of `V_ κ`, satisfies ZFC, and contradicts minimality. And `κ > ω`, since `V_ ω` fails Infinity. Restoring the bullet would keep the control; if it was removed because the argument needs reflection inside `V_ κ`, which 2.2 does not list among its needs, a sentence pointing to the Check of 3.2 (which makes the same point for an elementary level) would do instead. The deletion also left two blank lines before the heading of 2.3 (lines 463–464).

## C03 — The description says `MeasurableCardinalsAndUltrapowers/Suggested.lean` no longer imports this roadmap's signatures, but this head does not change that file

The description's sentence "The file imports Mathlib and Tau Ceti only, and repeats with their bodies the four definitions it took from the signatures of TransitiveModelsAndAbsoluteness" is contradicted by the head: `TauCetiRoadmap/MeasurableCardinalsAndUltrapowers/Suggested.lean` is identical to `main`'s, its line 5 is `public import TauCetiRoadmap.TransitiveModelsAndAbsoluteness.Suggested`, and its line 160 is still the definition `embedding` with body `sorry` that the description says was replaced by `exists_embedding`. The pull request changes 20 files, not "21 files", and four Lean files (of DegreeTheory, LocallyNilpotentDerivationsAndExponentialMaps, QuasiconformalDeformationsOfRationalMaps and ThompsonGroupF), not the four the description lists. Either the change to that file is pushed, or the paragraph is removed and the count corrected. The sentences about this roadmap itself ("1.3 said the library supplies Δ₀ formulas that it has for two notions only; 5.1 false for the identity function on the critical point; a route of 5.2 used a fact stated only for inner models") agree with the head.

## C04 — Untouched text: Scope and ownership (README lines 858–861) points bounded formulas to Forcing Layer 4 item 1, but Forcing keeps the `Δ₀` fragment in its Layer 3 item 3

A reader who follows the pointer finds in Forcing Layer 4 item 1 the inherited structure on a transitive carrier, the ZFC sentences and the codings, and no bounded formulas. Forcing defines the `Δ₀` fragment in Layer 3 item 3 (Forcing README, lines 201–202), and its ownership paragraph as revised in this pull request (line 607) names that item. A repair: "The language of set theory, the ZFC sentences and the structure on a transitive set belong to Forcing, Layer 4, item 1, and bounded formulas to Forcing, Layer 3, item 3; these and the absoluteness of bounded formulas for transitive sets are implemented in the Tau Ceti library …".

## N01 — The list of `Δ₀` notions in 1.3, six of them new, carries no locator

The source's lemma that lists these notions would let a reader check the list (the References cite Jech, Chapter 12, for bounded formulas). No legal copy could be opened, so the number cannot be named here.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Conventions: axioms in weak forms | Tau Ceti `set.pairing`, `set.union`, `set.powerSet`, `set.replacement` | pairing `∀ x y, ∃ z, x ∈ z ∧ y ∈ z`; union `x ∈ Y → Y ∈ F → x ∈ A`; replacement: every value lies in a set | agrees | none |
| Conventions: `Δ₀` from `⊥`, atomic, `imp`, `allMem` | constructors of `IsDeltaZero` | `falsum`, `of_isAtomic`, `imp`, `allMem`: four on each side | agrees | none |
| 0.2 (sample): `ZFSet.IsFunc` is Mathlib's | Mathlib `SetTheory/ZFC/Basic.lean`; Tau Ceti `Function.lean` | `IsFunc` in Mathlib; `IsInjFunc`, `IsSurjFunc` in Tau Ceti | agrees | none |
| 0.4 (sample): names `transitiveClosure`, `hereditarilyLT` | `Suggested.lean` lines 70, 82 | declared in the roadmap's namespace, body `sep` over `vonNeumann κ.ord`; README now uses the same names | agrees | none |
| Layer 0 Dependencies | *Needs:* of 0.1–0.4 | 0.1, 0.3 libraries only; 0.2 → §0.1; 0.4 → §0.3 | identical | none |
| 1.3 (sample): library `Δ₀` only for transitive sets and ordinals | all 14 `isDeltaZero_*` theorems at the pin | two about notions (`isTransitiveFormula`, `isOrdinalFormula`), twelve about connectives | true | none |
| 1.3: singleton, pair, function formulas not `Δ₀` | `singletonFormula = ∀' (… ⇔ …)`; `pairFormula`, `isFuncFormula`, `isInj/SurjFuncFormula` | body of `∀'` is `X ⟹ ⊥`, not `mem ⟹ φ`; the others contain it by `relabel` | true | none |
| 1.3: new `Δ₀` targets | `y = {x}` as `x ∈ y ∧ ∀ t ∈ y, t = x` at `(∅,{∅})` and `(∅,{∅,{∅}})` | true, false; function: `∀ p ∈ f ∃ a ∈ x ∃ b ∈ y`, all bounded | true | N01 |
| 1.3 Check with `ω ∈ C` | `C` countable transitive, `y = P(ω) ∩ C ∈ C` | realization `(y : Set) = P(ω) ∩ C` holds; `#y ≤ ℵ₀ < 2^ℵ₀` | true; `ω ∈ C` needed to instantiate | none |
| 2.2: deleted Check | least `κ` with `V_κ ⊨ ZFC`, cf `κ > ω` assumed | closure point `γ < κ`, `V_γ ≺ V_κ`, contradiction; `κ ≠ ω` | deleted Check was true | C02 |
| 2.4: last item for transitive `C ⊨ ZFC` | `C = V_κ`, `κ` inaccessible; `x = ∅`; `x = V_ω` | `∅` with domain `0`; enumeration `ω → V_ω` lies in `V_κ` | true | none |
| 3.2 Check: least elementary `β` above `ω`, cofinality `ω` | cf `β > ω` assumed; `β = ω` | closure point `γ < β`, `V_γ ≺ V_β ≺ V`; `V_ω` fails Infinity; `ω = ℵ₀.ord` excluded by "above `ω`" | true | none |
| 5.1 (sample): domain of `j f` is `j d`, range `j r` | `f = id` on critical point `κ`; `f = ∅` | `dom(j f) = j κ ≠ {j ξ : ξ < κ} = κ`; `j ∅ = ∅` | new clause true, pointwise reading false | none |
| 5.2 (sample): route and *Needs:* with 4.2 | surjection `f : α → x`, `j` fixes ordinals and members of `x` | `ran(j f) = j x ⊆ x ⊆ j x`; 4.2 needs 0.1, 0.4, 3.2, 4.1: no path to 5.2 | true; wording | C01 |
| Scope pointer to Forcing | Forcing Layer 4 item 1, Layer 3 item 3 | `Δ₀` fragment at Layer 3 item 3 only | wrong item | C04 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 *Needs:* (changed) | own §§1.4, 2.4, 4.2, 5.1; no other roadmap | yes | yes | C01 on wording |
| Scope and ownership (untouched) | Forcing Layer 4, item 1 | yes (this head) | partly: bounded formulas are Forcing Layer 3, item 3 | C04 |

- Previous review's remarks: its two small corrections and its format note stand (the folder is unchanged since that head); its question on 2.2 is C02 here.
- Source locators: 15 in the README (Jech 7, Kanamori 4, Kanamori–Magidor 3, Schindler 1); 0 checked against the text, all four being paywalled at Springer.
- Library declarations opened at the pins: Tau Ceti `ModelTheory/SetTheory/DeltaZero.lean` (`IsDeltaZero`, its lemmas), `ZFC.lean` (`pairing`, `union`, `powerSet`, `replacement`), `Pair.lean` (`singletonFormula`, `pairFormula`, `pairMemFormula`, `IsTransitive.realize_*`), `Function.lean` (`IsInjFunc`, `IsSurjFunc`, three formulas and realizations), `Ordinal.lean` (two `Δ₀` lemmas); Mathlib `SetTheory/ZFC/Basic.lean` (`ZFSet.IsFunc`).
- Cross-roadmap citations resolved: Forcing Layer 3 item 3, Layer 4 item 1 and its ownership paragraph at this head; the fifteen citations of this roadmap in MeasurableCardinalsAndUltrapowers at this head (§§0.2–0.3, 1.3–1.4, 3.3, 4.1–4.2, 5.1–5.5), none using the wording 5.1 changed.
- Record against the merge base: six layers and every section heading identical; one Check bullet deleted (2.2), one Scope sentence with a pull-request URL removed; no item removed or reduced to a name.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 7bd439154ab7 (CYCLE, UNRESOLVED and HELD block)`. All 20 changed files lie in the sixteen folders of the pull request.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 34 `sorry` warnings and nothing else; the file is unchanged by the pull request, so no signature was compared again and no padding probe was needed.
- `metadata.toml`: `topic = "math.LO"`, `core = true`.

Overlap check: read AdmissibleSets, ConstructibleUniverse, FineStructureOfL, ZeroSharpAndTheCoveringLemma (open) and MeasurableCardinalsAndUltrapowers, Forcing, HanfNumbers, InfinitaryModelExistence (main), as listed by the previous review, with Forcing and MeasurableCardinalsAndUltrapowers read again at this head; the collapse, `H_κ` and the `Δ₀` notions of 1.3 are owned here, the `Δ₀` fragment by Forcing Layer 3 item 3; the change moves no ownership.

Source independence: changed passages only; 12 changed passages compared with 4 pinned Tau Ceti files (`ZFC.lean`, `Pair.lean`, `Function.lean`, `DeltaZero.lean`), none shared beyond the quoted formula of `singletonFormula`, which the mathematics forces; Jech, Kanamori, Kanamori–Magidor and Schindler could not be read; largest share Jech, 7 of 15 locators; contents not compared (no layer added, removed or reordered).

Research link: Layers 4–5 (collapse, critical points, embeddings of the universe, direct limits) are the tools of the theory of measurable cardinals and ultrapowers after Scott (Kanamori–Magidor 1978, §§2, 17); Layers 0–2 are the transitive-model theory (Jech 2003, Chapter 12) used by forcing. Rests on the README's summary and references.

Scope: mainstream mathematics — the headline targets are textbook theorems of Jech, Set Theory (Springer Monographs in Mathematics, 2003), Kanamori, The Higher Infinite (Springer, 2nd ed., 2009) and Kanamori–Magidor (Lecture Notes in Mathematics 669, Springer, 1978); for each, the sources service confirmed Springer's DOI prefix, but the pages are paywalled. The change only corrects.

## Not verifiable

- Jech (2003), Kanamori (2009), Kanamori–Magidor (1978) and Schindler (2014): each DOI resolves only to Springer's paywalled page, so the locators of the changed passages (5.2: Kanamori, §5; Jech, Chapter 17) and of the seeded sample were not checked against the text.
- The sampled targets 0.3, 1.1, 1.2, 2.1, 2.3, 3.1, 3.3, 4.1, 4.2 and 5.4 lie in text the change neither touches nor affects; a review of the change does not check them again.

Automatic checks set aside as false positives: six backticked names read as this roadmap's own undeclared declarations (on the *Needs:* lines of 0.1, 0.2, 1.3 and 2.1, and one in 1.2 written without its namespace) are Tau Ceti declarations at the pin, all in untouched text.

## Source issues

- none

## For the human reviewers

- Not tested: Jech, *Set Theory* (2003), carries 7 of the 15 locators and is paywalled; neither its text nor its table of contents was read, so the wording of the changed passages was not compared with it.
