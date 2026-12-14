# Review of ReverseMathematics (pull request #6049 at 9b84ae0)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings. `Suggested.lean` still does not build at this head, because it imports the module of another roadmap (the first finding of the previous review, unchanged), and the predicate `Problem.AdmitsConeAvoidance` is not the relativised notion that Seetapun's ω-model construction in 1.4 uses, as an explicit problem shows. The other findings of the previous review are repaired (the `set_option` is gone, the Jockusch–Stephan statement now has `A ≤_T X`). There are three small corrections and four format notes, none blocking. Neither cited book could be read legally, so no locator into [S] or [DM] was checked against its text; that is left to the human reviewers.

## R01 (P1) — `Suggested.lean` does not build: it imports the module of another roadmap

Raised as R01 in the previous review and unchanged. Line 9 is `public import TauCetiRoadmap.SecondOrderArithmetic.Suggested`; that folder is not in the repository at this head, and `lake build TauCetiRoadmap.ReverseMathematics.Suggested` stops with "bad import 'TauCetiRoadmap.SecondOrderArithmetic.Suggested'". So at this head the acceptance test tests nothing. Waiting for SecondOrderArithmetic to merge does not settle it: a roadmap's Lean file is stated against the pinned Mathlib and Tau Ceti only and imports no roadmap's module, on main or not.

(For information: with the text of SecondOrderArithmetic's file at its open head placed in front of this file in a scratch copy, everything elaborates with `sorry` as the only warning, and none of the 29 sorried theorems closes by `rfl`, `trivial`, `simp` or `infer_instance`. The statements are well formed; it is the import that is not allowed.)

The smallest change: remove the import and keep what is statable from Mathlib and the `TauCeti.Computability.*` modules alone: `Problem`, `≤_c`, `≤_sc`, `≤_W`, `≤_sW`, the problems `id`, `tj`, `rt`, `srt2`, `coh`, the three `RT¹` colour-count statements and Seetapun's theorem `rt2_admits_cone_avoidance`. Every headline whose statement needs `SecondOrder.Model`, `CodedSet`, `CodedReal`, `RCA0`/`WKL0`/`ACA0`, `IsTuringIdeal` (so `≤_ω`) or the tree predicates behind `Problem.wkl` and `Problem.kl` is not statable at the pins: name each in the module docstring with the carrier it lacks and state nothing in its place. The README keeps all of them as targets, citing SecondOrderArithmetic by section as it does now.

## R02 (P2) — `AdmitsConeAvoidance` fixes the base set to the instance itself, so it is weaker than the notion the ω-model construction of 1.4 needs

In 0.1 (line 44) and in `Suggested.lean` (line 121) the predicate reads: for all `C`, `X` with `C ≰_T X` and `X` an instance, some solution `Y` has `C ≰_T Y ⊕ X`. The construction in 1.4 ("deduce an `ω`-model of `RCA₀ + ∀ k, RT²_k` omitting `∅'`") needs more: for every `A` with `C ≰_T A` and every `A`-computable instance `X`, a solution `Y` with `C ≰_T A ⊕ Y`; otherwise the next step of the ideal `A₀ ≤_T A₁ ≤_T …` may compute `C`. That is the form of `cone_avoidance_basis_theorem` in SecondOrderArithmetic §3.2 (an oracle `X` and an `X`-computable tree), and of this README's own jump-coding, PA-coding and preservation notions (lines 44 and 66), which all quantify over `A`.

The two forms differ. Let `G₀, G₁, G₂` be mutually arithmetically generic and let `P` have the single instance `∅` with solutions `{G₀, G₁}`. The README's predicate holds for `P`: `G₀, G₁` form a minimal pair, so a noncomputable `C` is not computable from both. The relativised form fails: take `A = (G₂ Δ G₀) ⊕ (G₂ Δ G₁)` and `C = G₂`. Then `(G₂ Δ G₀, G₂ Δ G₁, G₂)` is again mutually generic, so `C ≰_T A`; but `A ⊕ G₀` and `A ⊕ G₁` both compute `G₂`. So `P.AdmitsConeAvoidance` holds while no Turing ideal containing `A` and closed under `P` omits `C`. (For `RT²` the stated theorem over all `k` does give the relativised form, by padding a `k`-colouring `c ≤_T A` to the `2k`-colouring `(c(x, y), A(x))`, which is Turing equivalent to `A`; the README does not say so, and the predicate is declared for every problem.)

The smallest change, in 0.1 and in the Lean definition: `∀ A C X, ¬ C ≤_T A → X ∈ P.instances → X ≤_T A → ∃ Y ∈ P.solutions X, ¬ C ≤_T Y ⊕ A`. The docstring cites [DM, Def. 3.6.7], which I could not read; please check the definition against it.

## C01 — "Strict" in 4.2 claims separations that no layer states

The third bullet of 4.2 (line 248) calls `SRT²₂` and `COH` "a strict CJS decomposition of `RT²₂`". That `COH` and `SRT²₂` are each strictly weaker than `RT²₂` over `RCA₀` are theorems of Hirschfeldt–Jockusch–Kjos-Hanssen–Lempp–Slaman and of Chong–Slaman–Yang (so Monin–Patey, arXiv:1905.08427, §1.2); neither is a target of Layers 0–4, and the scope section places the Chong–Slaman–Yang results outside the roadmap. Drop "strict", or state the two separations as targets with locators.

## C02 — Section 0.2 has no `*Needs:*` line

"How to read the build" says every numbered subsection carries its `*Needs:*`; 0.2 ends at the separation theorem without one. Its statements use Turing ideals (SecondOrderArithmetic §1.1), jump ideals (§1.3, for `KL ≡_ω TJ`), `IsPAOver` and the low basis theorem (§3.2), and from ComputabilityTheory the substitution of codes (§0.2), joins (§2.2) and the jump (§3.1). The layer's Dependencies paragraph (line 75) names only SecondOrderArithmetic Layer 1, although 0.1 and 0.2 both use §3.2. Add the line and extend the paragraph.

## C03 — The description still reports the earlier, larger Lean file

The description says "`0` `simpNF`/`docBlame` failures across `225` decls". At this head `Suggested.lean` has 84 declarations, 29 of them sorried theorems. It would read "across `84` decls" (or drop the count). The description's Layer 4 line also says "`List.TFAE` Big Three reversal bundles (`README.md`)": correct, and worth saying outright that the bundles are README targets only and are not in `Suggested.lean`.

## N01 — A pull-request number in the module docstring

`Suggested.lean` line 14: "builds on `SecondOrderArithmetic` (`#6048`)". Name the roadmap only.

## N02 — Twenty-six Lean names do not appear in the README

Among them every headline equivalence (`modelsPrimeIdeal_iff_models_WKL0`, `modelsMCT_iff_models_ACA0`, `modelsHeineBorel_iff_models_WKL0`, `modelsRT_iff_models_ACA0`, `zoo_omegaModel_separations`, the three `rt1_*` statements) and the six external coding predicates (`IsColoringSet`, `IsHomogeneousFor`, …). A reader cannot match a prose target to its formal statement; name each at its target, as 1.1 and 1.4 already do.

## N03 — Four `*Needs:*` lines list a neighbouring section that the target does not use

3.2 (IVT) lists 3.1; 3.3 (Heine–Borel) lists 3.2; 3.4 lists 3.2; 1.3 lists 1.1 and 1.2. An implementer of Heine–Borel is told to wait for IVT. List only what the statement and its route use.

## N04 — Three slips of notation

Line 56 writes "`ComputesCharFun X.oracle Φ X'` holds for some `X̂`" (`X'` for `X̂`; `X'` reads as the jump). Line 105 uses `RT(0)` and `RT(k) → RT(k + 1)` without saying that `k` is here the exponent, while `k` is the number of colours everywhere else. The docstring of `models_BSigma02_of_modelsSRT2` cites "[DM, §6.5.8", the README "Thm. 6.5.8".

## Questions for the author

- The summary (line 8), 1.4 (line 115), 4.2 and the docstring of `models_BSigma02_of_modelsSRT2` attribute `SRT²₂ → BΣ⁰₂` to Chong–Lempp–Yang. As I remember the literature, that implication is Cholak–Jockusch–Slaman's, and Chong–Lempp–Yang proved `D²₂ → BΣ⁰₂` and `PART ↔ BΣ⁰₂`; Monin–Patey (arXiv:1905.08427, §1.2) credit Chong–Lempp–Yang with the equivalence of `SRT²_k` and `D²_k` over `RCA₀`. Neither original paper could be read (both behind the publishers' pages). Would "Cholak–Jockusch–Slaman; Chong–Lempp–Yang for `D²₂`" be the right credit?
- Does [DM, Thm. 8.5.1] state the decomposition for an internal `k`, as `modelsRT2_iff_modelsSRT2_and_COH` does, or for standard `k`? The internal form is derivable (see the table), so nothing depends on the answer except the locator.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `Problem`, `rt`, `srt2`, `coh` | `rt 0 k`, `rt n 0`; homogeneous colour `≥ k` | instances `∅` (clauses `1 ≤ n`, `1 ≤ k`); colour forced `< k` by the second clause of `IsColoringSet` | holds | none |
| 0.1 jump coding ↔ `tj ≤_c P`; PA coding ↔ `wkl ≤_c P` | unfolded both; universal `A`-computable tree | same formula; `Ŷ ⊕ A` computes a `DNC₂(A)` function, so is PA over `A` | holds | none |
| 0.1 `AdmitsConeAvoidance` | `P` with instance `∅`, solutions `{G₀, G₁}`; `A = (G₂ΔG₀) ⊕ (G₂ΔG₁)`, `C = G₂` | README form: true (minimal pair); relativised form: `A ⊕ Gᵢ ≥_T G₂`, false | differ | R02 |
| 0.2 five reducibilities, implications | `≤_sW → ≤_W → ≤_c → ≤_ω`, `≤_sW → ≤_sc`; `P ≤_c id` | each by substitution of codes or ideal closure; `P ≤_c id` unfolds to `AdmitsComputableSolutions` | holds | none |
| 0.2 `tj ≤_sW kl`, `kl ≰_c tj`, `kl ≡_ω tj` | path coding `f(2e) = X(e)`, `f(2e+1)` = halting stage; `Π⁰₁(∅')` class of PA-over-`∅'` paths | `X'` computed from the path alone; no `∅'`-computable path; jump ideal ⇔ closed under `KL` | holds | none |
| 0.2 `coh ≰_ω wkl`, `wkl ≰_c coh` | low Scott set; p-cohesive set | cohesive `G` has `G' ≫ ∅'`, not low; MP §1.2 | holds | none |
| 0.2 separation theorem for `≤_ω` | chain `A = A₀ ≤_T A₁ ≤_T …` in `C` | ideal `⊆ C` models `Q`; a solution `Y ≤_T Aᵢ` of the bad instance gives `A ⊕ Y ∈ C`, contradiction | holds | none |
| 0.2 `rt 1 k ≤_c rt 1 j`; `≰_sc`, `≰_W` | `j = 0`, `k = 0`, `j = 1`; bi-immune colouring, `Y' = ℕ` | `j = 0`: no instance, reduction false, `hj` needed; `j = 1`: no computable homogeneous set | holds | none |
| 1.1 `ModelsKL M ↔ M ⊨ ACA0` | "infinite" = a node of every length (SecondOrderArithmetic `IsInfiniteNatTree`) | fewer trees than "infinite as a set"; the reversal tree has a node of every length | holds | none |
| 1.2 Hirst; `RT¹_k` for standard `k` | ω-models; Lean `ModelsRT1` | every ω-model has `RT¹` and `BΣ⁰₂`; Lean: `∀ k > 0`, internal `k`, `sigma0kBound 2` | agree | none |
| 1.3 `RT^n_k ↔ ACA₀` | binders in Lean | README: standard `n ≥ 3`, `k ≥ 2`; Lean: `n k : ℕ` through `numOfNat` | agree | none |
| 1.4 `SRT²_k → BΣ⁰₂`, internal `k ≥ 2` | 2-colouring read as `k`-colouring | `IsColoring c 2 2 → IsColoring c 2 k`; homogeneous colour `< 2` | holds | none |
| 1.4 CJS, internal `k` | `SRT²_k ∧ COH → RT²_k` | bound over `i < k` of stabilisation points is `BΠ⁰₁`; supplied by `SRT²_k → BΣ⁰₂` | derivable | question |
| 1.4 `SRT²_k ↔ D²_k`; `COH ≤_W RT²₂` | thinning with `BΣ⁰₂`; colouring by lexicographic comparison of `⟨R₀(x),…,R_x(x)⟩` | `D²_k → D²₂ → BΣ⁰₂`; a homogeneous set is itself cohesive | holds | none |
| 1.4 Jockusch–Stephan | `A = ∅`; previous counterexample `X = ∅''`, `A` 3-generic | now excluded by `A ≤_T X`; `A = ∅` gives the degrees with jump PA over `∅'` (MP §1.2) | repaired | none |
| 1.4 Seetapun, `not_RCA0_RT2_entails_ACA0` | weak predicate + padding to `2k` colours | `d = (c, A)` has `d ≡_T A`; `H` homogeneous for `d` is so for `c`, `∅' ≰_T H ⊕ A` | holds | R02 |
| 2.1 completeness ↔ `WKL₀` | — | carriers in prose only; no Lean statement; locators unread | not computed | none |
| 2.2 prime / maximal ideals | `IsMaximalIdeal` vs maximality; `𝔽₂`; `1 ∈ I` | `r ∉ Max → ∃ s, rs − 1 ∈ Max` ⇔ maximal for proper ideals; zero ideal of `𝔽₂` qualifies; improper excluded | definition right | none |
| 2.3 `IsBasis` | `V = {0}`; `0 ∈ E` | `E = ∅`: `l = 0` unique; `0 ∈ E`: `0` has representations `l = 0` and `l = 1`, excluded | holds | none |
| 3.1 `ModelsMCT`, `ModelsBW` | constant sequence; subsequence clause | converges with `n = 0`; `g` total, strictly increasing, limit through `DistLeInv` | holds | none |
| 3.2 IVT | README vs description | both: `IVT ≤_c Id`, `IVT ≰_W Id` | agree | none |
| 3.3 `ModelsHeineBorel` | `a = b`; real endpoints | one point, one interval, `n = i + 1`; real-endpoint coverings as SecondOrderArithmetic §4.4 | holds | none |
| 3.3 disjunctive Heine–Borel `≡_c wkl` | covering instance; non-covering instance | cover bound `ℓ` is a number; uncovered points form a nonempty `Π⁰₁` class | holds | none |
| 3.4 bounded / supremum / uniformly continuous | item 3 "has a supremum" | an unbounded `f` has none, so item 3 gives item 2 | consistent | none |
| 4.1 bundles | Lean vs README | README: 10 and 10 items; Lean: none, docstring names the missing carriers | consistent | none |
| 4.2 `zoo_omegaModel_separations` | each of 8 conjuncts | `id ≤_ω P` trivially; REC; low Scott set; Jockusch's colouring; jump ideals; Seetapun | holds | none |
| 4.2 "strict CJS decomposition" | targets of Layers 0–4 | no target separates `SRT²₂` or `COH` from `RT²₂`; MP §1.2 credits others | unowned word | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions 1 | SecondOrderArithmetic §4 | yes | yes | coded `ℤ`, `ℚ`, `ℝ` |
| Conventions 2 | SecondOrderArithmetic §0.4 | yes | yes | compactness, Löwenheim–Skolem |
| Conventions 2 | SecondOrderArithmetic §0.1 | yes | yes | `Theory.Entails` |
| 0.1 | SecondOrderArithmetic §1.1 | yes | yes | `IsTuringIdeal` |
| 0.1 | SecondOrderArithmetic §1.2 | yes | yes | trees, `encodeTree`, `IsPath` |
| 0.1 | SecondOrderArithmetic §3.2 | yes | yes | low basis, cone avoidance basis, `IsPAOver` |
| 0.1 | ComputabilityTheory §3.1 | yes | yes | jump, low sets |
| 0.2 | (no `*Needs:*` line) | — | — | C02 |
| 1.1 | SecondOrderArithmetic §2.3 | yes | yes | coded trees, finitely branching, paths |
| 1.1 | SecondOrderArithmetic §2.4 | yes | yes | coded functions |
| 1.1 | SecondOrderArithmetic §3.4 | yes | yes | range of injections ↔ `ACA₀` |
| 1.2 | SecondOrderArithmetic §0.2 | yes | yes | formula classes |
| 1.2 | SecondOrderArithmetic §0.3 | yes | yes | `sigma0kBound` |
| 1.2 | SecondOrderArithmetic §2.1 | yes | yes | ordered-semiring laws in `RCA₀` |
| 1.2 | SecondOrderArithmetic §2.5 | yes | yes | `BΣ⁰₁`, `Π⁰₁` induction |
| 1.3 | SecondOrderArithmetic §2.3 | yes | yes | `IsIncSeq` |
| 1.3 | SecondOrderArithmetic §2.4 | yes | yes | |
| 1.3 | SecondOrderArithmetic §3.4 | yes | yes | |
| 1.4 | SecondOrderArithmetic §3.1 | yes | yes | ω-models and ideals |
| 1.4 | SecondOrderArithmetic §3.2 | yes | yes | `cone_avoidance_basis_theorem`, relativised |
| 1.4 | SecondOrderArithmetic §3.3 | yes | yes | |
| 1.4 | ComputabilityTheory §3.2 | yes | yes | arithmetical hierarchy |
| 1.4 | ComputabilityTheory §4.3 | yes | yes | Limit Lemma |
| 2.1 | SecondOrderArithmetic §2.3 | yes | yes | |
| 2.1 | SecondOrderArithmetic §2.6 | yes | yes | `WKL0` |
| 2.1 | SecondOrderArithmetic §3.4 | yes | yes | |
| 2.2 | SecondOrderArithmetic §2.4 | yes | yes | `IsCodedFun`, `IsCodedFun2` |
| 2.2 | SecondOrderArithmetic §2.5 | yes | yes | `Σ⁰₁` dichotomy |
| 2.2 | SecondOrderArithmetic §2.6 | yes | yes | |
| 2.2 | SecondOrderArithmetic §3.4 | yes | yes | `Σ⁰₁` separation |
| 2.2 | SecondOrderArithmetic §4.1 | yes | yes | coded `ℤ`, `ℚ` |
| 2.3 | SecondOrderArithmetic §2.4 | yes | yes | |
| 2.3 | SecondOrderArithmetic §3.4 | yes | yes | |
| 2.3 | SecondOrderArithmetic §4.1 | yes | yes | |
| 3.1 | SecondOrderArithmetic §3.4 | yes | yes | |
| 3.1 | SecondOrderArithmetic §4.2 | yes | yes | `CodedReal` |
| 3.1 | SecondOrderArithmetic §4.3 | yes | yes | `ConvergesTo`, subsequences, least upper bounds |
| 3.2 | SecondOrderArithmetic §4.3 | yes | yes | |
| 3.2 | SecondOrderArithmetic §4.4 | yes | yes | coded continuous functions |
| 3.3 | SecondOrderArithmetic §2.6 | yes | yes | |
| 3.3 | SecondOrderArithmetic §4.3 | yes | yes | |
| 3.3 | SecondOrderArithmetic §4.4 | yes | yes | coverings, both endpoint forms |
| 3.4 | SecondOrderArithmetic §2.6 | yes | yes | |
| 3.4 | SecondOrderArithmetic §4.3 | yes | yes | |
| 3.4 | SecondOrderArithmetic §4.4 | yes | yes | |
| 4.1 | SecondOrderArithmetic §3.3 | yes | yes | both separations |
| 4.2 | SecondOrderArithmetic §3.1 | yes | yes | |
| 4.2 | SecondOrderArithmetic §3.2 | yes | yes | |
| 4.2 | SecondOrderArithmetic §3.3 | yes | yes | |

Previous findings at this head: R01 not repaired (R01 above); R02 repaired (no `set_option` in the file); R03 repaired (line 117: "for sets `A, X` with `A ≤_T X`", and the `X ⊕ A` form); C01, C02, C03, C04, C05, C06 repaired (description and summary name only stated results; `use_principle` gone; 84 declarations, no proved API; bundles dropped and named in the docstring; `PART`, `IPHP`, `D²_k`, the product `Q * P` and the separation theorem now stated); N01–N05 repaired, except that 0.2 lost its `*Needs:*` line (C02).

Downstream use: `WKL₀` bundle (4.1), 10 clauses: `WKL0` → SecondOrderArithmetic §2.6; bounded König, `Σ⁰₁` separation → SecondOrderArithmetic §3.4; Lindenbaum, completeness → 2.1; prime ideals → 2.2; Heine–Borel → 3.3; bounded, extreme value, uniform continuity → 3.4 with SecondOrderArithmetic §4.4. In Lean: not stated, and the docstring names the missing carriers (first-order syntax of 2.1, continuous functions of 3.4); the three single equivalences are stated.

Downstream use: Seetapun's theorem (1.4), 3 clauses: `Problem.rt 2 k` → 0.1; cone avoidance → 0.1 (R02: unrelativised); `k ≥ 1` → hypothesis. In Lean: `rt2_admits_cone_avoidance`, statable from the pinned modules alone.

Downstream use: `RT²_k ↔ SRT²_k ∧ COH` (1.4), 4 clauses: `ModelsRT`, `ModelsSRT2`, `ModelsCOH` → 1.3, 1.4; model of `RCA₀` → SecondOrderArithmetic §0.3. In Lean: stated with `k : N` internal and `L2.lt L2.one k`; not statable at the pins without the import (R01).

- The README names no downstream consumer; the three statements above are taken from its headline bullets.
- Source locators checked against the text: 0 of [S] and [DM] (neither readable); 3 statements of 1.4 compared with Monin–Patey, arXiv:1905.08427, §1.2 (MP lines 64–98).
- Library declarations opened at the Tau Ceti pin `f98bd9c`: 19 of the contract, all present (`Set.turingReducible_jump` and `Set.not_jump_turingReducible` in `Jump/Basic.lean`, `turingReducible_empty_iff` in `TuringDegree.lean`, `evaln_eq_some_of_eqOn` in `SingleOracle/Evaln.lean`, `Code.subst`, `eval_subst`, `IsSigma`, `Converges`, both Limit Lemma forms); `Set.oracle : Set ℕ → ℕ →. ℕ` and `Code.eval : (ℕ →. ℕ) → Code → ℕ →. ℕ` checked by `#check`.
- Cross-roadmap citations resolved: 48 rows above against SecondOrderArithmetic at its open head and ComputabilityTheory on main; every name of the SecondOrderArithmetic contract (lines 291–295) occurs in that roadmap's `Suggested.lean`.
- Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`; no upward or cyclic line. SecondOrderArithmetic is an open new roadmap of the same author and is named in the description.
- Elaboration: the file itself fails on the import (R01). A scratch copy with SecondOrderArithmetic's file in front elaborates, `sorry` the only warning; `#check` of seven declarations (among them `modelsRT2_iff_modelsSRT2_and_COH`, `modelsRT_iff_models_ACA0`, `CodedVectorSpace.IsBasis`) shows every binder of the README statement present, none lost. One-tactic probe on the 29 sorried theorems: none closes.
- Duplication: no instance–solution problems, Weihrauch reducibility, coded rings or reversal statements in the pinned Mathlib or Tau Ceti, on main, or at the open heads.
- Automatic checks: the import rule and the build both fail on line 9 (R01); nothing else failed.

Overlap check: read SecondOrderArithmetic, ComputabilityTheory, HigherRecursionTheory (and TypeTwoComputability, which leaves Weihrauch reducibility outside its scope); nothing shared. SecondOrderArithmetic's scope section assigns problems, reducibilities and all reversals to this roadmap.

Source independence: 3 passages compared with 1 source (Monin–Patey, arXiv:1905.08427), none shared; neither [S] nor [DM] could be read, so no passage was compared with them; largest share DM, 62 of 101 bracketed citations; contents compared with DM: not done from the text. By the README's own locators the layers do not map one to one onto either book (Layer 0 ↔ DM Chs. 3–4; Layers 1–3 each draw on both books; Layer 4 on neither alone).

Research link: the headline targets are the equivalences with `WKL₀` and `ACA₀` of Simpson (2009) and the analysis of Ramsey's theorem for pairs (Seetapun; Cholak–Jockusch–Slaman; Chong–Lempp–Yang) as presented in Dzhafarov–Mummert (2022); Monin–Patey (arXiv:1905.08427, read) build on exactly this decomposition. Rests on the README's references and that text.

## Not verifiable

- [S] Simpson, *Subsystems of Second Order Arithmetic*: the DOI leads to the publisher's page only; the first chapter on a university page is not on a page that names its author; no legal copy. All [S] locators of the sample (II.6.6, III.2.1–2, III.4.1–3, III.5.1–5, III.7.1–6, IV.1.1–2, IV.2.1–3, IV.3.1–3, IV.6.1–4, I.9–I.10) are unchecked.
- [DM] Dzhafarov–Mummert, *Reverse Mathematics*: paywalled publisher, no legal copy. All [DM] locators of the sample (Chs. 3, 4, 6, 8, 10) are unchecked, among them Def. 3.6.7 (R02), Thm. 8.4.13 and Thm. 8.5.1.
- Chong–Lempp–Yang (2010) and Cholak–Jockusch–Slaman (2001): publishers' pages only; the attribution in the first question is unchecked.

## Source issues

- none

## For the human reviewers

- Not tested: [DM] has the largest share of the locators (62 of 101) and neither its text nor [S] could be read; wording and arrangement were not compared with either book.
- Dependency: every internal statement rests on SecondOrderArithmetic, an open pull request (#6048) of the same author, not on main; the description says so.
- Licence: the description states that the README and `Suggested.lean` were drafted with an AI assistant against the two books; no passage could be compared with them.
