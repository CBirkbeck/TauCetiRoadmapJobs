# Review of ReverseMathematics (pull request #6049 at c7e998d)

**Verdict:** accepted

**Summary.** Accepted: no finding. The statements added since the last review (`KL ≡_sW WKL * TJ` for the two-answer compositional product, `KL ≰_c TJ`, `KL ≡_ω TJ`, the rational-field basis principle, the radical-ideal reversal) were recomputed and hold as stated, the targeted build succeeds with `sorry` as its only warning, and no sorried theorem closes in one tactic. There are two small corrections (a result credited to the wrong paper, a count in the description) and two format notes, none blocking. The locators into the two books remain unread, and the README now asserts four errata in one of them: that is put to the author as a question and to the human reviewers.

## C01 — The identity `f' ≡_W f * lim` is credited to [BP], which does not state it

In 0.2 (line 65) and in the docstring of `kl_strongWeihrauchEquivalent_wkl_compProd_tj`, the text reads "`f' ≡_W f * lim` in [BP]". A reader who opens Brattka–Pauly for it finds nothing: the paper defines the compositional product and the jump of a represented space (before its Theorem 6.11) but has no statement relating `f'` to `f ⋆ lim`. The statement is in [BGP]: Proposition 6.14 of the arXiv version (1707.03202v4) gives `f' ≡_sW f ∗_s lim` for every `f`, and `f' ≡_W f ∗ lim` when `f` is a cylinder. The two neighbouring credits are right: `KL ≡_sW WKL'` is Theorem 5.13 of [BR] (arXiv 1508.00471v5) and `KL ≡_sW C'_{2^ℕ}` is Theorem 8.10 of [BGP]. Smallest change: write "`f' ≡_sW f ∗_s lim` in [BGP, Prop. 6.14]" in both places, and keep [BP] for the definition of the product only; theorem numbers for [BR] and [BGP] would make the other two credits checkable as well.

## C02 — The description counts 37 `sorry` in `ReverseMathematics`; the head has 38

The description says "`35` `sorry`s in `SecondOrderArithmetic`, `37` in `ReverseMathematics`". The build of this head reports 73 such warnings, 35 in the supplier and 38 in `TauCetiRoadmap/ReverseMathematics/Suggested.lean`, which has 38 sorried theorems. The sentence should read `38`.

## N01 — `Suggested.lean` still imports another roadmap's module

Line 9 of `TauCetiRoadmap/ReverseMathematics/Suggested.lean` is `public import TauCetiRoadmap.SecondOrderArithmetic.Suggested`; the project's form is imports of Mathlib modules and individual `TauCeti.*` modules only. The module docstring explains the import, the supplier is on main, and the file builds. Unchanged since the last review; left to the human reviewers.

## N02 — "stage-tagged enumerated ball codes" is not the supplier's term

In 3.2 (line 197) the codes of continuous functions are called "stage-tagged enumerated ball codes" of `SecondOrderArithmetic §4.4`. That section calls them coded rational approximation sets `Φ ⊆ N × ℚ × ℚ⁺ × ℚ × ℚ⁺` and uses no such phrase; "the codes `Φ` of `SecondOrderArithmetic §4.4`, whose first coordinate is an enumeration index" would let a reader find them.

## Questions for the author

- The README asserts four errata in [DM]: that Prop. 4.2.9 claims `KL ≡_c TJ` (0.2 and 1.1), that Def. 4.5.11 drops the original input (0.2), that Lemma 8.5.3 uses `b + 1 ∈ S` (1.4), and that the relativization of Thm. 8.4.13 needs `A ≤_T X` (1.4). The statements the roadmap makes in their place are correct (rows below), but I could not read the book: is each of these in the authors' published errata, or checked against the printed text? If Prop. 4.2.9 states something else (for instance the equivalence for computably bounded trees), "falsely claims" should go.
- Is [DM, Thm. 8.5.1] stated for an internal number of colours `k`, as `modelsRT2_iff_modelsSRT2_and_COH` is, or for standard `k` only? The internal form is sound by the argument the README gives (the common bound over `i < k` is an instance of `BΠ⁰₁`, available from `SRT²_k`); the locator could not be read. (Carried over from the previous review.)

## Previous findings

- N01 of the previous review (import of the supplier's module) — not changed; it is N01 here. The previous review had no finding and no small correction.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `Problem`, `Problem.of`, benchmark problems | `n = 0`, `k = 0` in `rt`; `X ∉ instances` | `IsColoringSet` demands `1 ≤ n ∧ 1 ≤ k`: instances empty, totality vacuous; `of` gives `solutions X = ∅` off instances | sound | none |
| 0.1 `ModelsProblem`, characterizations via `Id`, `TJ`, `WKL` | `P ≤_c Id`; `TJ ≤_c P`; `WKL ≤_c P` with `T` = tree of `DNC₂^A` | each unfolds to the stated predicate: `∃ Y ≤_T X`; `A' ≤_T Y ⊕ A`; `Y ⊕ A ≫ A` | agree | none |
| 0.2 five reducibilities, chain `≤_sW → ≤_W → ≤_c → ≤_ω` | `Ψ(Ŷ)` to `Ψ(X ⊕ Ŷ)` by substitution; ideal `S` closed under `≤_T`, join | `X̂ ≤_T X ∈ S`, `Ŷ ∈ S`, `Y ≤_T X ⊕ Ŷ ∈ S` | holds | none |
| 0.2 `KL ≡_sW WKL * TJ` (`Problem.compProd`) | `≤`: `Z = ∅, U = T`; `T'` decides `∃ child ≥ a`, so the unary-block binary tree has exactly the coded paths of `T`. `≥`: tree of (first halting stage or "never", bit) guesses | wrong "never" guesses die at the halting stage; ≤ 4 children per node; path yields `U'` and a path of `W` without the instance | both directions hold | none |
| 0.2 `KL ≰_c TJ`, `KL ≡_ω TJ` | `Z = U = ∅`, `W` a `∅'`-computable tree with no `∅'`-computable path (`SecondOrderArithmetic §3.2`, relativized) | computable finitely branching `T` whose paths compute paths of `W`; `KL ≤_c TJ` would give a `∅'`-computable path. Jump ideal: `T''` computes a path | hold | none |
| 0.2 general `≤_ω` separation | `C` downward closed, `A ∈ C` witnessing failure for `P` | ideal generated by iterated `Q`-solutions stays in `C`; a `P`-solution `Y ∈ S` gives `A ⊕ Y ∈ C`, contradiction | holds | none |
| 1.1 `ModelsKL`, bridge, `KL ↔ ACA₀` | external infinite + finite child sets vs internal all heights + bounded labels, in an ω-model | equivalent in `ℕ` (König); `IsSeqCode` uses the least β-code, so codes are unique and translation is computable | bridge sound | none |
| 1.2 `IsColoring`, `ModelsRT1`, Hirst | two codes for one tuple; non-pair `v = 3` | `IsCanonBeta` forces one code per tuple, so colourings are of tuples; `(i+j)²+i` takes 0,1,2,4,5,6,9: 3 is no pair | sound | none |
| 1.2 `RT¹_k ≤_c RT¹_j`, `≰_W`, `≰_sc` | `j = 1`; bi-immune 2-colouring | `≤_c`: constant colouring, colour class `≤_T X`. `≰_sc`: `Y' = ℕ` forces a computable homogeneous set. `≰_W`: discontinuity | as stated | none |
| 1.3 `RT^n_k ↔ ACA₀`, `n ≥ 3, k ≥ 2` standard | Lean binders `hn : 3 ≤ n`, `hk : 2 ≤ k` over `ℕ`, `numOfNat` | README "each fixed standard"; Lean the same | agree | none |
| 1.4 `SRT²_k → BΣ⁰₂`, internal `k > 1` | 2-colouring read as `k`-colouring | clause 4 of `IsColoring` bounds colours by 2, so uniqueness and homogeneity transfer; then CJS for `k = 2` | holds | none |
| 1.4 `RT²_k ↔ SRT²_k ∧ COH`, internal `k` | cohesive `G` for `R_{x,i} = {y : c(x,y) = i}`, `k` nonstandard | `∀ i < k ∃ b` (Π⁰₁ matrix) needs `BΠ⁰₁ = BΣ⁰₂`, supplied by `SRT²_k` | holds | none |
| 1.4 Seetapun witnesses, `not_RCA0_RT2_entails_ACA0` | `k = 0` in cone avoidance; `REC` | `k = 0`: no instances, vacuous; ideal omitting `∅'` is not a jump ideal, so not a model of `ACA₀` | hold | none |
| 2.1 completeness bundle (README only) | — | not in Lean; named in the module docstring as lacking coded syntax | consistent | none |
| 2.2 ideals; prime ↔ `WKL₀`, maximal ↔ `ACA₀`; radical reversal | `x_{f(m)}^{m+1} = 0`, `x_{g(m)}^{m+1} = 1`, proper radical `I` | `x_{f(m)} ∈ I`; `x_{g(m)} ∈ I` would give `1 ∈ I`: `{n : x_n ∈ I}` separates the ranges | holds | none |
| 2.3 `IsBasis`, `IsCodedRatField`, basis ↔ `ACA₀` | zero space; `v = 0`; product formula | `E = ∅`, `l = 0`; uniqueness at 0 is independence; `(a₁−b₁)(a₂−b₂) = (a₁a₂+b₁b₂) − (a₁b₂+b₁a₂)`; `e_{2n}, e_{2n+1}` dependent iff `n ∈ range f` | sound | none |
| 3.1 `ModelsMCT`, `ModelsBW` | definitions against `ConvergesTo`, `DistLeInv` | bounded monotone ⇒ coded limit; strictly increasing coded `g` with tail within `1/p` | match README | none |
| 3.2 IVT, `f_t = min(3x−1,0) + max(3x−2,0) + t` | `t = ±ε`, `t = 0`, `x = 0, 1` | roots `(1−t)/3` and `(2−t)/3`; zero set `[1/3, 2/3]` at 0; `f(0) = t−1 < 0 < 1+t = f(1)`; gap `1/3 > 2/16` | as stated | none |
| 3.3 `ModelsHeineBorel` | `a = b` | one interval covers; `<` is `¬ ≥`, invariant under real equality | sound | none |
| 3.4 uniform continuity bundle (README only) | — | not in Lean; docstring names the missing carrier | consistent | none |
| 4.1 bundles (README only) | items against 1.1–3.4 | every item is a target above or `SecondOrderArithmetic §3.4` | consistent | none |
| 4.2 `zoo_omegaModel_separations`, `WKL`/`COH` | `REC`; low Scott set; Seetapun ideal; universal `COH` instance | `Id ≤_ω` anything; `REC ⊭ WKL, RT²₂`; low `G` has `G' ≡ ∅'`, not PA over `∅'` | hold | none |
| C01 credit of `f' ≡ f * lim` | [BP], [BGP], [BR] searched | [BP]: absent; BGP17 line 732 Prop. 6.14; BR15 line 1152 Thm 5.13; BGP17 line 1402 Thm 8.10 | misattributed | C01 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SecondOrderArithmetic §1.1, §1.2, §3.2 | yes | yes | Turing ideals, trees and Scott sets, basis theorems and PA degrees |
| 0.1 | ComputabilityTheory §3.1 | yes | yes | jump, low sets |
| 0.2 | SecondOrderArithmetic §1.1, §1.2, §1.3, §3.2 | yes | yes | jump ideals; relativized Kleene tree for `KL ≰_c TJ` |
| 0.2 | ComputabilityTheory §0.1, §0.2, §1.1, §2.2, §3.1 | yes | yes | codes, substitution, c.e., joins, jump |
| 1.1 | SecondOrderArithmetic §2.3, §2.4, §3.4 | yes | yes | `IsFinitelyBranchingTree` (§2.3), normal form of `ACA₀` by ranges (§3.4) |
| 1.2 | SecondOrderArithmetic §0.2, §0.3, §2.1, §2.3, §2.5 | yes | yes | `sigma0kBound` (§0.3); the pairing guard is in §2.5 at this head |
| 1.3 | SecondOrderArithmetic §2.3, §2.4, §3.4 | yes | yes | |
| 1.4 | SecondOrderArithmetic §3.1, §3.2, §3.3 | yes | yes | `cone_avoidance_basis_theorem`, countable family |
| 1.4 | ComputabilityTheory §3.2, §4.3 | yes | yes | hierarchy, Limit Lemma |
| 2.1 | SecondOrderArithmetic §2.3, §2.6, §3.4 | yes | yes | |
| 2.2 | SecondOrderArithmetic §2.4, §2.5, §2.6, §3.4, §4.1 | yes | yes | `Σ⁰₁` enumeration dichotomy [S, II.3.7] is in §2.5 |
| 2.3 | SecondOrderArithmetic §2.4, §3.4, §4.1 | yes | yes | coded rationals |
| 3.1 | SecondOrderArithmetic §3.4, §4.2, §4.3 | yes | yes | |
| 3.2 | SecondOrderArithmetic §4.3, §4.4 | yes | yes | `Σ⁰₁`-definability of `{x : f(x) > y}`; see N02 for the name |
| 3.3 | SecondOrderArithmetic §2.6, §4.3, §4.4 | yes | yes | coverings with real or rational endpoints |
| 3.4 | SecondOrderArithmetic §2.6, §4.3, §4.4 | yes | yes | |
| 4.1 | SecondOrderArithmetic §3.3 | yes | yes | separations |
| 4.2 | SecondOrderArithmetic §3.1, §3.2, §3.3 | yes | yes | `exists_low_scottSet` |

- Downstream use: `modelsHeineBorel_iff_models_WKL0`, 4 clauses: model of `RCA0` → SecondOrderArithmetic §0.3; coded reals and sequences → §§4.2–4.3 (`CodedReal`, `CodedRealSeq.nth`); covering predicate → 3.3 (`ModelsHeineBorel`); `WKL0` → §2.6.
- Downstream use: `modelsRT2_iff_modelsSRT2_and_COH`, 5 clauses: `RCA0` → §0.3; internal `k > 1` → `L2.lt`; colourings and homogeneity → 1.2; stability, `ModelsSRT2`, `ModelsCOH` → 1.4; sequence codes → §2.3 (`IsSeqCode`, `IsIncSeq`).
- Downstream use: `exists_turingIdeal_models_rt2_not_jump`, 3 clauses: `IsTuringIdeal` → §1.1; `Set.jump` → `TauCeti/Computability/Jump/Basic.lean`; `ModelsProblem`, `Problem.rt` → 0.1.
- Source locators checked against the text: 3 (BR15 Thm 5.13; BGP17 Prop. 6.14 and Thm 8.10); the 129 locators into [S] and [DM] are unread (below).
- Library declarations opened at the pin: 24 names of the Tau Ceti contract found in `TauCeti/Computability/` (`TuringDegree.lean`, `Join.lean`, `Jump/Basic.lean`, `Jump/Low.lean`, `SingleOracle/Code.lean`, `SingleOracle/Substitution/Basic.lean`, `Approximation/Jump.lean`, `Hierarchy/Limit.lean`, `Hierarchy/Basic.lean`); `Descriptive.tree` in `Mathlib/SetTheory/Descriptive/Tree.lean`. Neither pinned library has Weihrauch reducibility or instance–solution problems; Tau Ceti's Ramsey files are finite graph Ramsey numbers.
- Cross-roadmap citations resolved: 18 rows above, against SecondOrderArithmetic at this head (10 lines differ from main, all read) and ComputabilityTheory on main.
- Dependency check: `depcheck: 36 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake build TauCetiRoadmap.ReverseMathematics.Suggested` completes (18402 jobs), 38 `sorry` warnings in the file and no other; no `set_option`, no `lemma`, no pull-request number or path in the folder. Signatures were compared with the README by reading each declaration (all binders are explicit in each signature; no section variable is relied on by a sorried theorem).
- One-tactic probe: all 38 sorried theorems tried with `rfl`, `trivial`, `simp` with the Layer 0 definitions unfolded, and `infer_instance` on a copy of the file: none closes.
- Automatic checks: all pass except the import rule (N01).

Overlap check: read SecondOrderArithmetic, ComputabilityTheory, HigherRecursionTheory and TypeTwoComputability; nothing shared. SecondOrderArithmetic's scope hands problems, reducibilities and reversals to this roadmap; TypeTwoComputability places Weihrauch reducibility outside itself.

Source independence: 3 passages compared with 2 sources ([BR], [BGP]), none shared (the README's argument for `KL ≡_sW WKL * TJ` is direct, the paper's goes through Bolzano–Weierstrass); largest share DM, 81 of about 138 locators; its text and contents could not be read, and by the chapter numbers of the README's own locators the layers are not its chapters (Layer 0 takes Chs. 3–4, Layer 1 Chs. 6 and 8 with [S, III.7], Layers 2–3 mostly [S]).

Research link: the targets are the `WKL₀` and `ACA₀` equivalences of Simpson (2009), the analysis of Ramsey's theorem for pairs (Seetapun; Cholak–Jockusch–Slaman 2001; Chong–Lempp–Yang 2010) as in Dzhafarov–Mummert (2022), and the Weihrauch degree of König's lemma (Brattka–Rakotoniaina 2017, Thm 5.13, read). Rests on the README's references and that text.

## Not verifiable

- [S] Simpson, *Subsystems of Second Order Arithmetic*: no legal copy; all 48 locators, including every sampled one into it, are unchecked.
- [DM] Dzhafarov–Mummert, *Reverse Mathematics*: the DOI resolves to a paywalled page; all 81 locators are unchecked, and so are the four errata the README asserts (Prop. 4.2.9, Def. 4.5.11, Lemma 8.5.3, Thm. 8.4.13). A web search found no published errata list.
- The credits to Cholak–Jockusch–Slaman and Chong–Lempp–Yang were not checked against the papers.

## Source issues

- none

## For the human reviewers

- Not tested: [DM] has the largest share of the locators (81 of about 138) and neither it nor [S] could be read; wording and arrangement were not compared with either book.
- Licence/sources: the README states that [DM] Prop. 4.2.9, Def. 4.5.11, Lemma 8.5.3 and Thm. 8.4.13 are in error (README lines 60, 65, 91, 119, 120); none could be checked against the book.
- Import: `TauCetiRoadmap/ReverseMathematics/Suggested.lean` line 9 imports `TauCetiRoadmap.SecondOrderArithmetic.Suggested` (on main); every internal statement uses its carriers (N01).
- Licence: the description says the files were drafted with an AI assistant against the two books; no passage could be compared with them.
