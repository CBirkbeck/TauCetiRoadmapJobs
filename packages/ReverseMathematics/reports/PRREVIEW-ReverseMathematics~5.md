# Review of ReverseMathematics (pull request #6049 at 82755bc)

**Verdict:** needs changes

**Summary.** Changes are needed: one finding remains. `Suggested.lean` still imports the module of another roadmap and therefore does not build at this head (the first finding of the two previous reviews, unchanged). The second finding of the previous review is repaired: `Problem.AdmitsConeAvoidance` is now the relativised notion, in the README and in Lean, and the previous counterexample no longer satisfies it. All previous small corrections and format notes are repaired. There are two new small corrections, both in the re-attributed `SRT²₂ → BΣ⁰₂` passage, none blocking. The locators into the two books remain unread, which is left to the human reviewers.

## R01 (P1) — `Suggested.lean` does not build: it imports the module of another roadmap

Raised as R01 in both previous reviews and unchanged: line 9 is still `public import TauCetiRoadmap.SecondOrderArithmetic.Suggested`, that folder is not in the repository at this head, and `lake build TauCetiRoadmap.ReverseMathematics.Suggested` stops with "bad import 'TauCetiRoadmap.SecondOrderArithmetic.Suggested'". The description and the last commit hold this point until SecondOrderArithmetic merges. That does not settle it: a roadmap's Lean file is stated against the pinned Mathlib and Tau Ceti only and imports no roadmap's module, whether that roadmap is on main or not, so the import is refused after the supplier merges as well.

(For information: with the text of SecondOrderArithmetic's file at its open head placed in front of this file in a scratch copy, the file elaborates at this head with `sorry` as the only warning. The statements are well formed; it is the import that is not allowed.)

The smallest change is the one given before: remove the import and keep what is statable from Mathlib and the `TauCeti.Computability.*` modules alone (`Problem`, the four reducibilities other than `≤_ω`, `Problem.id`, `tj`, `rt`, `srt2`, `coh`, the three `rt1_*` statements, `rt2_admits_cone_avoidance`). Every headline whose statement needs `SecondOrder.Model`, `CodedSet`, `CodedReal`, `RCA0`/`WKL0`/`ACA0`, `IsTuringIdeal` or the tree predicates behind `Problem.wkl` and `Problem.kl` is not statable at the pins: name each in the module docstring with the carrier it lacks and state nothing in its place. The README keeps all of them as targets, citing SecondOrderArithmetic by section as it does now. If the author and the maintainers prefer to keep the file as it is until the supplier's carriers are in Tau Ceti, that is a decision for the human reviewers (below); it cannot be accepted here.

## C01 — The formula `SRT²_k → RT¹ ↔ BΣ⁰₂` in 1.4 has no single reading

In the second bullet of 1.4 (line 117) the new text is "Cholak–Jockusch–Slaman's `RCA₀ ⊢ SRT²_k → RT¹ ↔ BΣ⁰₂` for arbitrary internal `k ≥ 2`". Read as `SRT²_k → (RT¹ ↔ BΣ⁰₂)` it is Hirst's theorem of 1.2 with an idle hypothesis; read as `(SRT²_k → RT¹) ↔ BΣ⁰₂` it is not what is meant. The Lean statement `models_BSigma02_of_modelsSRT2` is `ModelsSRT2 M k → M ⊨ sigma0kBound 2`. It would read "`RCA₀ ⊢ SRT²_k → BΣ⁰₂` (through `SRT²_k → RT¹` and Hirst's theorem of 1.2)".

## C02 — The scope section still credits `SRT²_k → BΣ⁰₂` to Chong–Lempp–Yang

The summary, 1.4, 4.2 and the Lean docstring now credit this implication to Cholak–Jockusch–Slaman and reserve Chong–Lempp–Yang for `D²₂ → BΣ⁰₂`, `PART ↔ BΣ⁰₂` and `SRT²_k ↔ D²_k`. The "Owned by `ReverseMathematics`" bullet of the scope section (line 268) still lists "Chong–Lempp–Yang `SRT²_k → BΣ⁰₂`". Bring it into line with the other four places.

## Questions for the author

- Does [DM, Thm. 8.5.1] state the decomposition for an internal `k`, as `modelsRT2_iff_modelsSRT2_and_COH` does, or for standard `k`? The internal form is derivable (the bound over `i < k` of the stabilisation points is supplied by `SRT²_k → BΣ⁰₂`), so only the locator depends on the answer. The book could not be read.

## Previous findings

- R01 — not repaired: line 9 of `Suggested.lean` is still `public import TauCetiRoadmap.SecondOrderArithmetic.Suggested`; the build fails on it (R01 above).
- R02 — repaired: 0.1 and the Lean definition read `∀ A C X, ¬ C ≤_T A → X ∈ P.instances → X ≤_T A → ∃ Y ∈ P.solutions X, ¬ C ≤_T Y ⊕ A`; docstring says "relativized to any base oracle `A`".
- C01 — repaired: 4.2 now says "`SRT²₂` and `COH` as the CJS decomposition of `RT²₂`"; "strict" is gone.
- C02 — repaired: 0.2 ends "*Needs:* 0.1; SecondOrderArithmetic §1.1, §1.2, §1.3, §3.2; ComputabilityTheory §0.1, §0.2, §1.1, §2.2, §3.1", and the layer's Dependencies name §3.2.
- C03 — repaired: the description says "across `84` source declarations" and "`README.md` targets, not declared in `Suggested.lean`".
- N01 — repaired: the docstring reads "This file builds on `SecondOrderArithmetic`", no number.
- N02 — repaired: every declared name of `Suggested.lean` now occurs in the README (0 missing of 84), each at its target.
- N03 — repaired: 3.2 and 3.3 need "0.2; SecondOrderArithmetic …", 3.4 needs 3.3, 1.3 needs 0.2; no idle neighbour.
- N04 — repaired: line 56 has `X̂`; 1.3 says "by induction on the exponent `n`"; the docstring cites "[DM, Thm. 6.5.8, Thm. 8.4.9, Rem. 8.4.10, Ex. 8.10.3]".

The first question of the previous review (the credit for `SRT²₂ → BΣ⁰₂`) was taken up by the author; the repair gave C01 and C02 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `Problem.AdmitsConeAvoidance` (changed) | `P`: instance `∅`, solutions `{G₀, G₁}`; `A = (G₂ΔG₀) ⊕ (G₂ΔG₁)`, `C = G₂`; then `A := X` | `C ≰_T A`, `∅ ≤_T A`, `A ⊕ Gᵢ ≥_T G₂` for both `i`: predicate false, as wanted; `A := X` gives the old form | repaired | none |
| 0.1 `Problem.wkl` admits cone avoidance (cites the changed predicate) | `A`, `C ≰_T A`, tree `X ≤_T A` | SecondOrderArithmetic §3.2 `cone_avoidance_basis_theorem` has an oracle and an oracle-computable tree: a path `Y` with `C ≰_T Y ⊕ A` | holds | none |
| 1.4 `rt2_admits_cone_avoidance` (cites it) | `k = 1`; elaborated type | `k = 1`: `Y = ℕ` homogeneous, `ℕ ⊕ A ≡_T A`; type `∀ {k : ℕ}, 1 ≤ k → (Problem.rt 2 k).AdmitsConeAvoidance` | holds | none |
| 1.4 ω-model of `RCA₀ + ∀ k, RT²_k` omitting `∅'` | chain `A₀ ≤_T A₁ ≤_T …`, `C = ∅'` | each step takes `c ≤_T Aᵢ`, gets `H` with `∅' ≰_T H ⊕ Aᵢ`; the predicate now gives exactly this step | holds | none |
| 1.4 `models_BSigma02_of_modelsSRT2` (docstring changed) | elaborated type; README formula | Lean: `L2.lt L2.one k → ModelsSRT2 M k → M ⊨ sigma0kBound 2`; README: `SRT²_k → RT¹ ↔ BΣ⁰₂` | README ambiguous | C01 |
| 1.3 forward direction (reworded) | exponent `n = 1`; step `n → n + 1` | base `RT^1_k` in `ACA₀` (indeed from `BΣ⁰₂`); step by the Erdős–Rado tree, now stated on the exponent | holds | none |
| 0.2 Weihrauch reducibility (notation fixed) | `P = Q`, `Φ`, `Ψ` projections | `X̂ = X`, `Y = Ŷ` read off `X ⊕ Ŷ`: reflexive | holds | none |

The rows for the untouched statements stand as in the previous review, of `9b84ae0`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SecondOrderArithmetic §1.1 | yes | yes | Turing ideals |
| 0.1 | SecondOrderArithmetic §1.2 | yes | yes | trees, paths |
| 0.1 | SecondOrderArithmetic §3.2 | yes | yes | relativised cone avoidance basis theorem, `IsPAOver` |
| 0.1 | ComputabilityTheory §3.1 | yes | yes | jump, low sets |
| 0.2 | SecondOrderArithmetic §1.1 | yes | yes | `IsTuringIdeal` for `≤_ω` |
| 0.2 | SecondOrderArithmetic §1.2 | yes | yes | binary trees, Scott sets |
| 0.2 | SecondOrderArithmetic §1.3 | yes | yes | jump ideals, for `KL ≡_ω TJ` |
| 0.2 | SecondOrderArithmetic §3.2 | yes | yes | low basis, PA degrees, low Scott sets |
| 0.2 | ComputabilityTheory §0.1 | yes | yes | codes and evaluation |
| 0.2 | ComputabilityTheory §0.2 | yes | yes | substitution of codes |
| 0.2 | ComputabilityTheory §1.1 | yes | yes | computable relative to an oracle |
| 0.2 | ComputabilityTheory §2.2 | yes | yes | joins, reducibility of sets |
| 0.2 | ComputabilityTheory §3.1 | yes | yes | jump |
| 1.2 | SecondOrderArithmetic §0.2, §0.3, §2.1, §2.5 | yes | yes | unchanged line; names added only |
| 1.3 | SecondOrderArithmetic §2.3 | yes | yes | finite sequences, `IsIncSeq` |
| 1.3 | SecondOrderArithmetic §2.4 | yes | yes | coded functions |
| 1.3 | SecondOrderArithmetic §3.4 | yes | yes | `ACA₀` normal form |
| 1.4 | SecondOrderArithmetic §3.1 | yes | yes | ω-models and ideals |
| 1.4 | SecondOrderArithmetic §3.2 | yes | yes | `cone_avoidance_basis_theorem` |
| 1.4 | SecondOrderArithmetic §3.3 | yes | yes | separations |
| 1.4 | ComputabilityTheory §3.2 | yes | yes | arithmetical hierarchy |
| 1.4 | ComputabilityTheory §4.3 | yes | yes | Limit Lemma |
| 2.2 | SecondOrderArithmetic §2.4, §2.5, §2.6, §3.4, §4.1 | yes | yes | unchanged line; names added only |
| 2.3 | SecondOrderArithmetic §2.4, §3.4, §4.1 | yes | yes | unchanged line; name added only |
| 3.1 | SecondOrderArithmetic §3.4, §4.2, §4.3 | yes | yes | unchanged line; names added only |
| 3.2 | SecondOrderArithmetic §4.3 | yes | yes | sequences of reals |
| 3.2 | SecondOrderArithmetic §4.4 | yes | yes | coded continuous functions |
| 3.3 | SecondOrderArithmetic §2.6 | yes | yes | `WKL0` |
| 3.3 | SecondOrderArithmetic §4.3 | yes | yes | |
| 3.3 | SecondOrderArithmetic §4.4 | yes | yes | coverings |
| 3.4 | SecondOrderArithmetic §2.6 | yes | yes | |
| 3.4 | SecondOrderArithmetic §4.3 | yes | yes | |
| 3.4 | SecondOrderArithmetic §4.4 | yes | yes | |
| 4.2 | SecondOrderArithmetic §3.1, §3.2, §3.3 | yes | yes | unchanged line |

- Source locators checked against the text: 0 (neither [S] nor [DM] is readable; see below). The one locator the change adds, [DM, Cor. 8.4.11], is unchecked.
- Supplier contract: the change removes four names from the SecondOrderArithmetic list; every name the list still carries occurs in that roadmap's `Suggested.lean` at its open head (0 missing), and none of the removed names is used elsewhere in the README.
- README and Lean: 0 of 84 declared names absent from the README; all 26 names the change adds to the README are declared.
- Cross-roadmap citations resolved: the rows above, against SecondOrderArithmetic at its open head (headings §0.1–§4.4 all present) and ComputabilityTheory on main (§0.1, §0.2, §1.1, §2.2, §3.1, §3.2, §4.3 present).
- Dependency check: `depcheck: 28 roadmaps, 113 edges, 0 problem(s)`; no upward or cyclic line.
- Elaboration: the file itself fails on the import (R01). The scratch copy with the supplier's file in front elaborates, `sorry` the only warning; `#print` of `Problem.AdmitsConeAvoidance` and `#check` of `rt2_admits_cone_avoidance` and `models_BSigma02_of_modelsSRT2` give the types in the table. No `set_option`, no `lemma`, no pull-request number in the folder.
- Pull request text: title and description read against this head; nothing contradicted (84 declarations, bundles as README targets, the new credit, the import and the dependency are all stated). No file changed outside the folder.
- Automatic checks: the import rule and the build both fail on line 9 (R01); nothing else failed.

Overlap check: read SecondOrderArithmetic, ComputabilityTheory, HigherRecursionTheory (and TypeTwoComputability); nothing shared. SecondOrderArithmetic's scope section assigns problems, reducibilities and the reversals to this roadmap.

Source independence: changed passages only; 0 passages compared with [S] or [DM] (neither readable), the changed sentences of 1.4 set against Monin–Patey (arXiv:1905.08427, §1.2) as in the previous review, none shared; largest share DM, 64 of 103 bracketed citations; contents not compared again (the change adds, removes and reorders no layer).

Research link: the headline targets are the equivalences with `WKL₀` and `ACA₀` of Simpson (2009) and the analysis of Ramsey's theorem for pairs (Seetapun; Cholak–Jockusch–Slaman; Chong–Lempp–Yang) as presented in Dzhafarov–Mummert (2022); Monin–Patey (arXiv:1905.08427, read) build on exactly this decomposition. Rests on the README's references and that text.

## Not verifiable

- [S] Simpson, *Subsystems of Second Order Arithmetic*: the publisher's page only; no legal copy. All [S] locators of the sample are unchecked.
- [DM] Dzhafarov–Mummert, *Reverse Mathematics*: paywalled; no legal copy. All [DM] locators of the sample are unchecked, among them Def. 3.6.7 (now cited at the relativised predicate), Cor. 8.4.11 (new) and Thm. 8.5.1.
- Cholak–Jockusch–Slaman (2001) and Chong–Lempp–Yang (2010): publishers' pages only; the new credits agree with Monin–Patey §1.2 as far as that text goes (the Chong–Lempp–Yang equivalence of `SRT²_k` and `D²_k`), the credit of `SRT²₂ → BΣ⁰₂` itself is unchecked.

## Source issues

- none

## For the human reviewers

- Not tested: [DM] has the largest share of the locators (64 of 103) and neither its text nor [S] could be read; wording and arrangement were not compared with either book.
- Dependency: every internal statement rests on SecondOrderArithmetic, an open pull request (#6048) of the same author, not on main; the description says so and keeps `Suggested.lean` importing that roadmap's module until it merges (R01, third round).
- Licence: the description states that the README and `Suggested.lean` were drafted with an AI assistant against the two books; no passage could be compared with them.
