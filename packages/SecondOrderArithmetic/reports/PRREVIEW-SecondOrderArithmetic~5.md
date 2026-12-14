# Review of SecondOrderArithmetic (pull request #6048 at 0e13dee)

**Verdict:** needs changes

**Summary.** Changes are needed: two findings. The first route named in 3.2 for the relativized Kleene tree rests on ComputabilityTheory §5.1, whose inseparable pair is unrelativized and cannot give the tree for a noncomputable oracle; and closure under primitive recursion, a headline of the summary, can be stated with carriers the Lean file already declares but is absent. The four findings of the previous review are repaired (the third up to the primitive-recursion statement). There are seven small corrections and two format notes. Neither cited book could be read from a legal place, so no source locator of the sample was checked against its text; that is left to the human reviewers.

## R01 (P2) — The inseparable pair of ComputabilityTheory §5.1 is unrelativized, so it cannot produce the Kleene tree relative to an arbitrary oracle

In 3.2 (README line 242) the tree "for any oracle `X`" is to be built "either from `ComputabilityTheory` `L5.1`'s computably inseparable c.e. sets (`TauCeti.diagonalFiber`) or via 2-valued `X`-DNC functions". An implementer who takes the first route can prove the theorem only for computable `X`.

ComputabilityTheory §5.1 on main, and `TauCeti/Computability/Inseparable.lean` at the pin, define `diagonalFiber b = {e | b ∈ (ofNat Code e).eval e}` with Mathlib's oracle-free `Nat.Partrec.Code`, and `Set.ComputablyInseparable` excludes only computable separators. For `X = ∅′` both fibres are computable in `X`, so `X` computes a separator, and the tree of separators has an `X`-computable path. The statement `exists_infinite_binaryTree_no_computable_path` is true; this route to it is not.

Restrict the §5.1 route to `X = ∅` (which is all that 3.3 needs for `REC`), and give the tree of 2-valued `X`-DNC functions (over the single-oracle codes of ComputabilityTheory §0.1) as the route for general `X`; or state the relativized pair `{e | Φ_e^X(e) = b}` as a target of 3.2.

## R02 (P2) — Closure under primitive recursion is a headline that can be stated with the file's own carriers, and is absent

The third headline of the summary lists primitive recursion (target 2.4, [S, II.3.4]). The module docstring of `Suggested.lean` leaves it out because it "needs the recursion / course-of-values operator API". That is an input of the proof, not of the statement: `IsCodedFun` and `IsCodedFun2` are declared in the file (and used by no statement), and the following elaborates against it with `sorry` as the only warning:

```lean
theorem exists_primrec {N : Type w} [L2.Structure N] {M : SecondOrder.Model N} [M ⊨ RCA0]
    (U P : SecondOrder.CodedSet M) (hU : ∀ x : N, x ∈ U) (f : N → N) (g : N → N → N)
    (hf : M.IsCodedFun P f) (hg : M.IsCodedFun2 U P g) :
    ∃ h : N → N → N, M.IsCodedFun2 U P h ∧ ∀ n ∈ P, h L2.zero n = f n ∧
      ∀ m : N, h (L2.add m L2.one) n = g (L2.pair (h m n) m) n := by sorry
```

Here `P` is the coded set of parameters (`N^k` in 2.4) and `g` takes the pair `(h(m, n̄), m)`. State it (the name is a suggestion) and drop the first bullet of the docstring's list. The second bullet, the Archimedean ordered field, is right to leave out: it needs the field operations as data.

## C01 — `computableIn_iff_turingReducible_pathSet` is four lines from a lemma the pinned Tau Ceti already has

As a target it asks an implementer for almost nothing. `TauCeti.ArithmeticalHierarchy.isSigma_zero_mem_iff_turingReducible` (`TauCeti/Computability/Hierarchy/Basic.lean`) states `IsSigma Z 0 (· ∈ C) ↔ TuringReducible C.oracle Z.oracle`, and `IsSigma Z 0` unfolds to a `ComputableIn {Z.oracle}` Boolean matrix; rewriting with it and taking `b = f` closes the statement on a scratch copy of the file. Mark it as a bridging sanity check that cites that lemma, or move it to the README as a Check of 3.2.

## C02 — `IsTree` restates Mathlib's `Descriptive.tree`

`Mathlib/SetTheory/Descriptive/Tree.lean` at the pin defines `Descriptive.tree A`, the complete sublattice of prefix-closed sets of `List A`, with `Descriptive.Tree.mem_of_prefix`. On a scratch copy, `IsTree T ↔ T ∈ Descriptive.tree α` is proved in two lines. A reader of 1.2 is not told that the library has the object. Define `IsTree T` as `T ∈ Descriptive.tree α` (or say in 1.2 that it is that predicate) and list `Descriptive.tree` under "From Mathlib".

## C03 — Several declarations of `Suggested.lean` serve no stated headline, and one contradicts the README

No `sorry`'d statement uses `L2.numOfNat`, `IsFinitelyBranching`, the `List ℕ` abbreviations `IsNatTree`, `IsNatPath`, `encodeNatTree`, `CodedSet.Infinite`, `L2.ExtendsSeq`, `L2.IsIncSeq`, `CodedSet.IsFinitelyBranchingTree` or `L2.realZeroSet`; and `CodedSet.ext`, `mem_mk`, `coe_mk`, `models_RCA0_of_models_WKL0` and `Model.models_WKL0_iff` hold by unfolding. They ask an implementer for nothing and hide the 35 targets. The README keeps them as definitions of 0.1, 1.2 and 2.3; the Lean file would lose nothing without them (`IsCodedFun`, `IsCodedFun2` earn their place once R02 is stated).

In 0.3 (line 70) the README says subsystem implications are kept "as plain theorems rather than typeclass instances", while the file declares `instance instModelRCA0OfModelWKL0`. Make the two agree.

## C04 — The Check of 3.4 on `ACA₀′` needs its model to satisfy `PA`

Line 277 says that "in a nonstandard model `M` whose sets are those arithmetically definable over `M`, `M ⊨ ACA₀` holds". For a nonstandard model of `IΣ₁` that is not a model of `PA`, the definable sets do not satisfy the induction axiom, so `ACA₀` fails. Write "a nonstandard model of `PA`".

## C05 — 4.4 names the conditions on a code of a continuous function without stating them

Line 333 defines coded continuous functions by a relation `Φ(a, b, c, d)` "obeying consistency, openness, and local modulus conditions". These are the objects ReverseMathematics consumes for the intermediate value theorem, Heine–Borel and uniform continuity, and the README does not say what the three conditions are, nor whether a code must be defined at every point of `[0, 1]`. State each condition as a formula, and say whether totality on the domain is part of the definition or a hypothesis of the theorems.

## C06 — Tree locators disagree between the README and the docstrings, and fall outside the chapters the reference list names

2.3 cites coded trees and paths to [S, I.6.5, I.10.1]; the docstrings of `CodedSet.IsNatTree`, `IsInfiniteNatTree`, `IsFinitelyBranchingTree` and `IsNatPath` cite [S, III.7.1]. The reference list says the material in scope covers "I.2–3, I.7–10, II.1–6, III.1, IV.1, IV.4, and VIII.1–2", which contains neither I.6 nor III.7. Use one locator in both files and bring the list of chapters into line with it.

## C07 — The `*Needs:*` line of 4.3 omits the injective enumeration it uses

The Specker construction takes "a computable injection `f : ℕ → ℕ` with noncomputable range (e.g., enumerating `∅'`)". That an infinite c.e. set is the range of an injective total computable function is ComputabilityTheory §1.2; the line lists only §3.1. Add §1.2.

## N01 — The private helper theorems and the anonymous instances of `Suggested.lean` carry no docstring

About 48 private `realize_*` and `model_*` lemmas and the `Bot`, `Top`, `Min`, `Max`, `Zero`, `One`, `Add`, `Mul` instances. A line each, or one sentence in the module docstring saying what they are for.

## N02 — Conventions 1–2 and 0.1 still read as an inventory of Lean declarations

Instance names and remarks on typeclass diamonds stand where a reader looks for the language, the models and the satisfaction relation; they would sit better in docstrings.

## Questions for the author

Neither book could be read from a legal place, so these are questions, not requests.

- 3.2 cites [S, I.8.8] for Kleene's tree and 4.3 cites [S, II.4.7] for the Specker sequence. Are those the items, or is the tree in I.10/VIII.2.15 only and the failure of monotone convergence in `REC` inside the reversal of III.2?
- [DM, 5.6.2] is cited for two different statements: the ω-models of `WKL₀` are the Scott sets (3.1), and `ACA₀` is equivalent to `Σ⁰₁` comprehension (3.4). Which does it state?
- 2.5 cites [S, II.3.10] for `Π⁰₁` induction, `Σ⁰₁` and `Π⁰₁` minimization and `Σ⁰₁` bounding together. Does that one item give all four, or are some of them exercises of II.3?
- 0.3 cites [S, II.1.3] for `Σ⁰ₖ` and `Π⁰ₖ` induction at every `k`, and Convention 5 says `PA⁻` has "fourteen" axioms in [DM, 5.3.2]. Are the general `k` and the count the sources'?

## Verified sound

Previous findings at this head: R01 repaired (line 208 now reads "`∀ k ≥ lh(s), ∃ t ∈ T, lh(t) = k ∧ s ⊆ t`"); R02 repaired (line 169: "conversely every triple `k, m, n ∈ N` defines a bounded set"); R03 repaired for `models_pi01Ind`, `models_sigma01Bound`, `existsUnique_codesFiniteSet`, `models_ACA0_iff_range`, `models_WKL0_iff_boundedKonig`, partly for primitive recursion (R02 above); R04 repaired (no `set_option` in the file). Earlier small corrections: the pin clause and `use_principle` are gone, the DNC bullet is in 3.2, 0.3 no longer lists `WKL₀` targets, line 21 names 3.1, the description names `low_basis_theorem` and `exists_low_scottSet`; nothing is declared under `FirstOrder.Language` any more.

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `Model`, `Realize`, `Entails`, `Model.isSatisfiable` | `(ℕ, {∅})`; finite `N`; `L2` in `Type 0` | carrier and sets nonempty by fields; `recModel : Model ℕ` lies in the universe of `Entails`; extensionality is first-order, survives an elementary substructure | sound | none |
| 0.2 `IsSigma00`, `IsArithLevel` | `∃x θ` at levels 1, 2; `bExN`; prenex of `(∀x φ) → ψ` | level 1 by `sigma00, lift, exN`; level 2 by `lift` twice; `bExN` is `imp`/`bAllN`; prenex matrix quantifier-free | monotone in `k`; prenex claim true | none |
| 0.3 basic axioms, `RCA0`, `ACA0`, schemes | 8 sentences on `ℕ`; `(ℕ, {∅})`; `Σ⁰₀` formula in `sigma0kInd 1` | `m·(n+1) = m·n + m`; `ltSucc` iff; `{∅}` lacks `ℕ`; `Σ⁰₀` reaches level 1 by `lift` | sound | none |
| 1.1 `IsTuringIdeal`, `REC` | `S = {∅}`; increasing chain | `ℕ ≤_T ∅` but `ℕ ∉ {∅}`; joins land in `A (max i j)` | sound | none |
| 1.2 `IsTree`, `IsScottSet` | `T = ∅`; `Set.univ`; `{Y ≤_T ∅′}` | `∅` not infinite; König gives a path; relativized tree has no `∅′`-path | sound; `IsTree T ↔ T ∈ Descriptive.tree α` proved | C02 |
| 1.3 `IsJumpIdeal`, `ARITH` | `n = 0`; `IsSigma ∅ 0`; principal ideal | `jump^[0] ∅ = ∅`; level 0 is `ComputableIn`; `⋃Σ⁰ₙ = ⋃Δ⁰ₙ₊₁` by pinned Post lemma; `X′ ≰_T X` for every `X` | sound | none |
| 2.1 arithmetic | `m = 0, n = 1`; `n = 1` | `k = 0 < 1`, `0+0+1 = 1`; predecessor `0 < 1` | sound | none |
| 2.2 pairing, `CodesFiniteSet` | `c < 4` in `ℕ`; `X = ∅`; `n = 0` | pairs give `0, 1, 2`, not `3` (decided in Lean); `∅` has code `0`; `n = 0` codes `{i < k}` | sound; triple form true | none |
| 2.3 `IsSeqCode`, `IsInfiniteNatTree` remark | `l = 0`; tree `{⟨⟩, ⟨x⟩, ⟨x,y⟩ : f(y) = x}` with `f : N → a`, bounded fibres | `s = 0`; `l ≤ k ≤ s`; tree unbounded, finitely branching, no node of length 3 | sound; remark on `BΣ⁰₂` true | C06 |
| 2.4 primitive recursion, `IsCodedFun2` | parameters in a coded set `P` | statement elaborates with `IsCodedFun`, `IsCodedFun2` | statable, absent | R02 |
| 2.5 `exists_bounded_sigma01_set`, `exists_least_sigma01`, `models_pi01Ind`, `models_sigma01Bound` | `IΣ₁ ⟺ IΠ₁ ⟺ LΣ₁ ⟺ LΠ₁`; `BΣ₁` | all from `Σ⁰₁` induction; `BΣ₂` not in `IΣ₁`; multi-quantifier `Σ⁰₁` contracts by a bound on the maximum | sound | question (locator) |
| 2.6 `WKL`, `ModelsWKL`, sketch | `T = 2^{<ℕ}`, `s = ⟨0⟩`, `k ≥ 1` | `satisfies_WKL` proved in file; repaired set contains `⟨0⟩` | sound | none |
| 3.1 three ω-model theorems | `{∅}`, `REC`, `univ` | `{∅}`: neither side; `REC`: Turing ideal only; `univ`: all three; codings of trees and paths computably interchangeable | sound | question (DM 5.6.2) |
| 3.2 Kleene tree, low basis, cone avoidance, PA/DNC₂ | `X = ∅`, `X = ∅′`; `P` not above `T` | `∅′` separates the diagonal fibres; `(Y⊕∅)′ ≤ ∅′` gives `Y.Low`; DNC₂ route queries indices only | statements sound; first route false for `X = ∅′` | R01, C01 |
| 3.3 separations | `recModel`; low Scott set | Kleene tree in `REC` without path; `∅′` not low, so `∅′ ∉ S` | sound | none |
| 3.4 normal forms and Checks | `Π⁰₁` separation; `IΣ₁` model with definable sets; `g`-bounded trees | first witness decides a `Δ⁰₁` separator; induction fails without `PA`; code bound makes the two notions of infinite agree | theorems sound; Check needs `PA` | C04 |
| 4.1 `RatRep`, `RatEq`, `IsCodedRat` | codes of `0` and `1` in `ℕ` | `((0,0),1) = 1`, `((1,0),1) = 11` (decided in Lean), both least in their class | sound | none |
| 4.2 `Eq`, `Le`, `Lt`, `equivalence_eq` | cross-multiplied bounds; transitivity | `p(a₁d₂+b₂d₁) ≤ p(a₂d₁+b₁d₂) + 2d₁d₂`; error `2^{-k+1} + 4·2^{-k-i}` for all `i` | match 4.2 | none |
| 4.3 nested intervals, uncountability, Specker, `DistLeInv` | `p = 0`; `B = 1` | `err = d₁d₂(pm + 2p)` gives `1/p + 2/2^m`; limit by `Σ⁰₁` search; `realOneSet` is a valid coded real | sound | C07, question (locator) |
| 4.4 open sets, continuous functions | membership `∃n, aₙ < x < bₙ` | `Σ⁰₁` since `<_ℝ` is `Σ⁰₁`; conditions on `Φ` not stated | open sets sound; definition of codes incomplete | C05 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ComputabilityTheory §2.2 | yes | yes | `Set.oracle`, `Set.join`, `turingReducible_empty_iff`, `oracle_compl_turingEquivalent` at the pin |
| 1.3 | ComputabilityTheory §3.1, §3.2 | yes | yes | jump and `not_jump_turingReducible`; Post lemmas at the pin |
| 3.1 | ComputabilityTheory §0.2, §1.1, §3.2 | yes | yes | use, c.e. in `Z`, `isSigma_succ_iff_exists_code` |
| 3.2 | ComputabilityTheory §0.1, §0.2, §1.1, §3.1, §3.2 | yes | yes | `encodeCode`, `eval`, `Set.Low` |
| 3.2 | ComputabilityTheory §5.1 | yes | no | unrelativized pair; R01 |
| 3.3 | ComputabilityTheory §3.1 | yes | yes | `Set.not_low_jump` |
| 4.3 | ComputabilityTheory §3.1 | yes | partly | injective enumeration is §1.2; C07 |

- Downstream use: `omegaModel S hS ⊨ WKL0 ↔ IsScottSet S`, 4 clauses: `omegaModel` → 0.1; `WKL0` → 2.6; `IsScottSet` → 1.2; comparison of tree codings → 2.3 with 1.2.
- Downstream use: over `RCA₀`, `ACA₀` iff every bounded monotone `CodedRealSeq` converges (ReverseMathematics 3.1), 4 clauses: `[M ⊨ RCA0]`, `ACA0` → 0.3; `≤` on `CodedReal` → 4.2; `nth`, `ConvergesTo` → 4.3; elaborates on a scratch copy with no further hypothesis.
- Downstream use: a coded continuous `f : [0, 1] → ℝ` with `f(0) < 0 < f(1)` has a zero (ReverseMathematics 3.2), 3 clauses: `<_ℝ` → 4.2; evaluation → 4.4; code of `f` → 4.4, conditions unstated (C05).
- Source locators checked against the text: 0 of the sample (76 bracketed citations name [S], 35 name [DM]); see Not verifiable.
- Library declarations opened at the pins: all names of the Tau Ceti contract under `TauCeti/Computability/` (found), `isSatisfiable_iff_isFinitelySatisfiable` and `exists_elementaryEmbedding_card_eq` (`Mathlib/ModelTheory/Satisfiability.lean`), `ComputableIn` (`Mathlib/Computability/RecursiveIn.lean`), `Descriptive.tree` (`Mathlib/SetTheory/Descriptive/Tree.lean`).
- Cross-roadmap citations resolved: 7 sections of ComputabilityTheory on main (§0.1, §0.2, §1.1, §2.2, §3.1, §3.2, §5.1), all present. Dependency check: `depcheck: 24 roadmaps, 100 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with 35 `sorry` warnings and no other message. One-tactic probe (`rfl`, `Iff.rfl`, `simp`, `infer_instance`, `simp_all`) on all 35: none closes. Scratch statements for R02, C01, C02 and the monotone-convergence clause elaborate.
- Elaborated types compared with binders: the 35 declarations under a `variable [L2.Structure N]` all carry the instance.
- No change outside the folder; no machine path, `set_option` or sorry'd data in the files. The description agrees with the head.

Overlap check: read ReverseMathematics, HigherRecursionTheory, ComputabilityTheory, SaturationAndQuantifierElimination, TypeTwoComputability; nothing shared (ReverseMathematics consumes this roadmap's sections and owns none of them; ComputabilityTheory states no Scott set, basis theorem or PA degree).

Source independence: 0 passages compared with 0 sources, since neither [S] nor [DM] could be read; largest share [S], 76 of 89 bracketed citations; contents not compared with [S]: its table of contents could not be read. By the README's own locators, 2.1–2.5 and 4.1–4.4 run through [S] II.2.1 to II.6.5 in increasing order, an order the `*Needs:*` chain 2.1 → 2.2 → 2.3 → 2.4 → 2.5 → 4.1 → 4.2 → 4.3 → 4.4 forces; Layers 0, 1 and 3 and section 2.6 draw on other chapters and on [DM].

Research link: the base theories of reverse mathematics (Simpson 2009) with the Jockusch–Soare low basis theorem and the ω-model characterizations used throughout Dzhafarov–Mummert 2022; consumed by the open ReverseMathematics roadmap for Ramsey-theoretic and analytic reversals. Rests on the README's summary, 3.2 and its references.

## Not verifiable

- Every locator into [S] (Simpson, *Subsystems of Second Order Arithmetic*), including all fifteen sampled targets: the publisher's page is not an open copy, and the first chapter on the author's former pages was refused because the address does not name the author. No cached copy.
- Every locator into [DM] (Dzhafarov–Mummert, *Reverse Mathematics*): the DOI resolves only to a paywalled page. No cached copy.

Automatic checks set aside as false positives: Mathlib's compactness theorem `FirstOrder.Language.Theory.isSatisfiable_iff_isFinitelySatisfiable`, named in 0.4, was read as a declaration of this roadmap's own (it exists at the pin); 35 declarations were reported as having lost the binder `[L2.Structure N]`, which their elaborated types carry.

## Source issues

- none

## For the human reviewers

- Not tested: [S] has the largest share of the locators (76 of 89 bracketed citations) and neither it nor [DM] could be read; wording, locators and arrangement were not compared with either book.
- Licence: the README's references name two external Lean formalisations as prior art (`FormalizedFormalLogic/Foundation`, `Mathias-Stout/Many-sorted-model-theory`); the declarations of `Suggested.lean` were not compared with them.
- Licence: the description says the text and the Lean file were drafted with AI assistance checked against [S] and [DM]; with both unreadable here, closeness of wording to them is untested.
