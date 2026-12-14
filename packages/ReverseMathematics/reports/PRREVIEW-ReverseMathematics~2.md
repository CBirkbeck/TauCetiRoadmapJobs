# Review of ReverseMathematics (pull request #6049 at 455843a)

**Verdict:** needs changes

**Summary.** Changes are needed: three findings. One sentence of mathematics is false as written (the Jockusch–Stephan characterisation in 1.4 lacks the hypothesis that `X` computes `A`), and `Suggested.lean` does not build at this head because it imports another roadmap's module, and it carries a `set_option`. There are six small corrections and five format notes, none blocking. Neither cited book could be read legally, so no source locator was checked against its text; that, and the dependence on the open SecondOrderArithmetic roadmap, are left for the human reviewers.

## R01 (P1) — `Suggested.lean` does not build: it imports the module of another roadmap, which is not in the repository at this head

The file is the roadmap's acceptance test, and at this head nothing in it is tested. Line 9 is `public import TauCetiRoadmap.SecondOrderArithmetic.Suggested`; the folder `TauCetiRoadmap/SecondOrderArithmetic/` does not exist at 455843a, and `lake build TauCetiRoadmap.ReverseMathematics.Suggested` stops with "bad import 'TauCetiRoadmap.SecondOrderArithmetic.Suggested'". The merge of SecondOrderArithmetic would not settle it: a roadmap's Lean file is stated against the pinned Mathlib and Tau Ceti only, and imports no roadmap's module, whether on main or still a pull request.

The smallest change: remove the import and keep what is statable from Mathlib and the `TauCeti.Computability.*` modules alone, namely `Problem`, the reducibilities `≤_c`, `≤_sc`, `≤_W`, `≤_sW`, the problems `id`, `tj`, `rt`, `srt2`, `coh`, and with them `rt1_computableReducible`, `rt1_not_strongComputableReducible_of_lt`, `rt1_not_weihrauchReducible_of_lt` and Seetapun's theorem `rt2_admits_cone_avoidance`. Everything whose statement needs `SecondOrder.Model`, `CodedSet`, `CodedReal`, `RCA0`/`WKL0`/`ACA0`, `IsTuringIdeal` (so `≤_ω`) or the tree predicates behind `Problem.wkl` and `Problem.kl` is not statable at the pins: name each such headline in the module docstring with the carrier it lacks, and state nothing in its place. The README keeps all of it as targets, citing SecondOrderArithmetic by section as it does now.

## R02 (P2) — `Suggested.lean` contains a `set_option`

Line 39 is `set_option autoImplicit false`. No `set_option` of any kind is allowed in the file; a statement must elaborate under the project's defaults. Delete the line (every binder in the file is already explicit, so nothing else should change).

## R03 (P2) — The Jockusch–Stephan characterisation in 1.4 is false without the hypothesis that `X` computes `A`

In the fourth bullet of 1.4 (line 119) the README states: "`IsPAOver X.jump A.jump` (`X' ≫ A'`) iff `X` computes a solution to every `A`-computable `COH` instance". As written, with `X` and `A` unrelated, the left side does not imply the right, and an implementer who states the target this way states a false theorem. `IsPAOver P X` in SecondOrderArithmetic §3.2 asks only that `P` compute a path through every infinite `X`-computable binary tree; it does not ask `X ≤_T P`.

Counterexample: let `A ≤_T ∅'''` be 3-generic and `X = ∅''`. Then `A'' ≡_T A ⊕ ∅'' ≤_T ∅''' = X'`, and `A''` computes a path through every infinite `A'`-computable binary tree, so `X' ≫ A'`. Take the `A`-computable instance with `R₀ = A` and `R_i = ∅` for `i > 0`. A cohesive `G ≤_T ∅''` would give an infinite `∅''`-computable set contained in `A` or in its complement; but for an infinite `∅''`-computable `B` the sets of strings putting some element of `B` out of, respectively into, the set are dense and `Σ⁰₃`, so a 3-generic meets both. Hence `X` computes no solution.

The smallest change: add the hypothesis `A ≤_T X`, or state both sides with `X ⊕ A` ("`(X ⊕ A)' ≫ A'` iff `X ⊕ A` computes a solution to every `A`-computable instance"), and check the cited theorem for which form it has.

## C01 — The description states IVT results the head no longer has, and lists Layer 4 separations that no layer states

The description says "`IVT` (`RCA₀`, `IVT ≤_c WKL`, `IVT ≰_W WKL`)". At the head, 3.2 states `IVTProblem ≤_c Problem.id` and `IVTProblem ≰_W Problem.id`. It would read: "`IVT` (`RCA₀`, `IVT ≤_c Id`, `IVT ≰_W Id`)".

The Layer 4 line lists "`DNC₂ ≡_c WKL`, `RT²₂ ≰_ω WKL`, `COH`/`SRT²₂` vs. `WKL`". Section 4.2 at the head states neither `DNC₂ ≡_c WKL` nor `RT²₂ ≰_ω WKL`, and nothing compares `SRT²₂` with `WKL`. Either drop the three from the description or add them to 4.2 as targets with locators.

## C02 — The opening summary names three results that no layer states

The third headline bullet (line 9) lists `DNC₂ ≡_c WKL`, `RT²₂ ≰_ω WKL` and "`ACA₀` as the ω-model characterization of sequential König's lemma". None of the three is a target of Layers 0–4: `DNC₂` occurs only there and in two supplier lists, `RT²₂ ≰_ω WKL` occurs only there, and no sequential König's lemma is defined. A reader takes the summary's statements to be ones the layers make. Remove them from the bullet, or state each as a target (in 0.2 or 4.2) with its hypotheses and a locator.

## C03 — Two entries of the Tau Ceti supplier contract do not match the pinned library

The last bullet under "From Tau Ceti" (line 289) says the arithmetical hierarchy is "on `TauCeti` `main` … ahead of the repository's current `lake-manifest.json` pin `2fd255d9`". The manifest pins Tau Ceti at `f98bd9c`, and `TauCeti/Computability/Hierarchy/Basic.lean` (with `IsSigma`) and `Hierarchy/Post.lean` are in it. Delete the parenthesis after the file names.

The bullet before it names `use_principle` in `SingleOracle/Stage.lean` or `SingleOracle/Agreement.lean`. No declaration of that name exists anywhere in the pinned Tau Ceti (`Agreement.lean` has `agreesAt_iff`, `agreementLength_eq_iff` and the like; `Stage.lean` has `evalStage`). Name the declaration that is meant, or drop the entry.

## C04 — Most of `Suggested.lean` is proved API, not headline statements, and its substitution helper restates a Tau Ceti declaration

Of the 196 declarations, 32 are `sorry`'d targets; the rest are proved lemmas and instances: `rfl` projections (`val_zero`, `ofCommRing_carrier`, `mem_addGraph`), reflexivity, symmetry and transitivity for ten relations, 47 `Trans` instances, the `CommRing`/`Field`/`Module` instances on element wrappers, and the `ofCommRing`/`ofField`/`ofModule` bridges with their `simp` lemmas. These ask an implementer for nothing and belong in the README as API bullets, where they already are (0.2, 2.2, 2.3). The five totality statements (`wkl_isTotal`, `kl_isTotal`, `rt_isTotal`, `srt2_isTotal`, `coh_isTotal`) are sanity checks on the problem definitions; mark them as such if they stay.

The private `substOracle` and `eval_substOracle` (lines 371–419) restate `TauCeti.Oracle.Single.Code.subst` and `TauCeti.Oracle.Single.Code.eval_subst` of `TauCeti/Computability/SingleOracle/Substitution/Basic.lean`; use those.

The smallest repair: keep the definitions the headline statements need and the headline statements, and let the README carry the rest.

## C05 — The two Big Three bundles are stated in `Suggested.lean` in a shortened form under the headline's name

`bigThree_WKL0_bundle` is a `List.TFAE` of three items (`M ⊨ WKL0`, `ModelsPrimeIdeal M`, `ModelsHeineBorel M`); the README's theorem in 4.1 has ten. The three-item form follows in one step from `modelsPrimeIdeal_iff_models_WKL0` and `modelsHeineBorel_iff_models_WKL0`, stated just above it, so it adds no target, and a reader who sees it proved may take the headline as done. The same holds for `bigThree_ACA0_bundle` against the list in 4.1 (least upper bound and Cauchy completeness are absent). The README says so in process terms: "`Suggested.lean` currently holds the partial `List.TFAE` bundle … to be extended once §2.1 and §3.4 land".

Would be right: the module docstring says that the full bundles are not statable and which carriers are missing (coded first-order syntax of 2.1, coded continuous functions of 3.4, the least-upper-bound and Cauchy predicates of 3.1), the shortened bundles are dropped or marked as corollaries of the single equivalences, and the two parentheses in 4.1 are removed.

## C06 — Several targets are named but not stated

An implementer without the two books cannot write these down:

- `PART` in 1.4 ("prove `PART ↔ BΣ⁰₂`") is never defined.
- `IPHP` in 1.2 and `IPHPProblem` in 0.1 ("infinitary pigeonhole principle variants") have no statement; nothing says how `IPHP` differs from `RT¹`.
- `D²_k` in 1.4 is described only as "limit-color diagonalization".
- `DisjHBT` in 3.3 and `IVTProblem` in 3.2 give no instances and no solutions.
- "finite-iteration reducibility (`≤_c` / `≤_W` with `m` applications of `Q`)" and `seqComp` in 0.2 have no definition.
- The "general separation theorem for `≤_ω`" in 0.2 (line 66) says a class "witnesses preservation for `Q` without witnessing solutions for `P`"; neither phrase is defined.
- The radical-ideal condition in 2.2 ends in a literal "`∀ n : N, ...`".

State each with its quantifiers, as 0.1 does for `CodesJump` and `CodesPA`.

## N01 — Process wording in the README

"the blueprint records" (Conventions 2), "`WKL₀` fast path … without waiting for Henkin witnesses" (2.1 (a)), "planned `CodedCommRing.ofGraphs`" and "planned `CodedVectorSpace.ofGraphs`" (2.2, 2.3), "currently holds … to be added once §3.1 lands" (4.1). A reader a year on cannot tell what these refer to; say what the target is, without its state.

## N02 — Eight names in code font are declared nowhere

`P.CodesJump`, `P.CodesPA`, `P.AdmitsLowSolutions`, `IPHPProblem`, `seqComp`, `IVTProblem`, `DisjHBT` and the two `ofGraphs` constructors appear in code font but `Suggested.lean` does not declare them, so a reader cannot tell a proposed name from an existing one. Write them as proposed names in prose, or declare them.

## N03 — Three supplier pointers are incomplete or point one section off

The `*Needs:*` line of 0.1 lists SecondOrderArithmetic §1.1 and §1.2, but its targets use the low basis theorem, the cone-avoidance basis theorem and `IsPAOver`, which are in §3.2. Section 1.2 uses "`PA⁻` from `SecondOrderArithmetic §2.1`": §2.1 is not on its `*Needs:*` line, and it proves the ordered-semiring laws in models of `RCA₀` rather than supplying a theory `PA⁻`. Conventions 2 cites `Theory.Entails` from §0.3 (it is defined in §0.1) and a bare "§0.4", which is SecondOrderArithmetic's; this roadmap has no 0.4.

## N04 — Two layer introductions describe the layer by a source's chapters

"This layer establishes Dzhafarov–Mummert's problem and reducibility hierarchy [DM, Chs. 3–4]" (Layer 0) and "This layer formalizes Simpson's Chapter III and Chapter IV reversals" (Layer 2). The layers are organised by subject, which is the roadmap's own; the sentences would say what the layer builds and leave the chapters to the locators.

## N05 — Three definitions in `Suggested.lean` obtain their data by `.choose`

`CodedCommRing.ofCommRingEquiv` (line 1347), `CodedField.instInv` (line 1408) and `CodedVectorSpace.ofModuleEquiv` (line 1833). If they stay after C04, take the datum as an argument or build it from the bijection directly. Several declarations (`srt2_isTotal`, `coh_isTotal`, `kl_not_computableReducible_tj` and others) have no docstring of their own.

## Questions for the author

- In 1.4 the Cholak–Jockusch–Slaman decomposition is stated "for every `k ≥ 2` (using Chong–Lempp–Yang when `k` is nonstandard)", and `modelsRT2_iff_modelsSRT2_and_COH` takes `k : N`. Does [DM, Thm. 8.5.1] state it for an internal `k`, or for `k = 2` or standard `k` only? I could derive the reverse direction for internal `k` (the bound over the `k` colours is `BΠ⁰₁`, which `SRT²_k` gives), but could not read the book to see what the locator supports.
- Which form does [DM, Thm. 8.4.13] have: `X ≥_T A`, or `X ⊕ A` on both sides (see R03)? The book could not be read.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 0.1 `Problem`, `id`, `tj`, `rt`, `coh` | `rt 0 k`, `rt n 0`; `P ≤_c id` | instances `∅` at `n=0` or `k=0`, totality vacuous; `P ≤_c id` unfolds to `AdmitsComputableSolutions` | holds | none |
| 0.1 `CodesJump ↔ tj ≤_c P`, `wkl ≤_c P ↔ CodesPA` | unfolded both sides; tree of `DNC₂(A)` functions | left and right are the same formula; `Y ⊕ T` PA over `T` computes a path of `T` | holds | none |
| 0.2 five reducibilities | `≤_sW → ≤_W → ≤_c → ≤_ω` on definitions | each implication by `X ≤_T X ⊕ Y'` and ideal closure under join | holds | none |
| 0.2 `rt 1 k ≰_sc rt 1 j`, `≰_W`, at `j = 1` | bi-immune colouring, `Y' = ℕ` | a computable homogeneous set would lie in a bi-immune set: none | holds | none |
| 0.2 `tj ≤_sW kl`, `kl ≡_ω tj`, `id <_ω wkl <_ω tj` | REC, low Scott set, jump ideals | REC fails `wkl`; low Scott set omits `∅'`; `T''` computes a path | holds | none |
| 1.1 `ModelsKL M ↔ M ⊨ ACA0` | tree of unbounded height vs infinite set | hypothesis here is "a node of every length"; reversal tree has one; `ACA₀` proves both forms | holds | none |
| 1.2 Hirst, `RT¹_k` in `RCA₀` | ω-models; standard `k` | every ω-model satisfies `RT¹` and `BΣ⁰₂`; fixed `k` by external induction | consistent | none |
| 1.3 `RT^n_k ↔ ACA₀`, `n ≥ 3`, `k ≥ 2` | Lean binders `n k : ℕ` via `numOfNat` | README: standard `n, k`; Lean: standard `n, k` | agree | none |
| 1.4 `SRT²_k → BΣ⁰₂`, internal `k ≥ 2` | 2-colouring read as `k`-colouring | `IsColoring c 2 2 → IsColoring c 2 k`; homogeneous colour `< 2` by pair injectivity | holds | none |
| 1.4 CJS, internal `k` | reverse direction | bounding over `i < k` needs `BΠ⁰₁`; given by `SRT²_k → BΣ⁰₂` | derivable; locator unread | question |
| 1.4 Jockusch–Stephan | `A` 3-generic `≤ ∅'''`, `X = ∅''` | left: `A'' ≤_T X'` true; right: no `∅''`-computable infinite subset of `A` or complement | fails | R03 |
| 1.4 Seetapun, `not_RCA0_RT2_entails_ACA0` | cone-avoiding ideal | ideal models `∀k RT²_k`, omits `∅'`, so not a jump ideal | holds | none |
| 2.1 completeness ↔ `WKL₀` | — | carriers in prose only; no Lean statement | not computed | none |
| 2.2 prime vs maximal ideals | `IsMaximalIdeal` vs Mathlib `IsMaximal`; finite ring `𝔽₂` | `r ∉ Max → ∃ s, rs − 1 ∈ Max` iff maximal (proof in file read); zero ideal of `𝔽₂` qualifies | definition right | none |
| 2.3 `IsBasis`, zero space | `V = {0}`, `E = ∅` | `l = 0` gives `v = 0`; `l > 0` forces `e ∈ ∅`; codes unique (canonical codes, SecondOrderArithmetic §2.3) | holds | none |
| 3.1 MCT, BW ↔ `ACA₀` | `ModelsBW` subsequence clause | `g` strictly increasing, limit by `DistLeInv`: the intended notion | holds | none |
| 3.2 IVT | description vs head | description: `≤_c WKL`, `≰_W WKL`; head: `≤_c Id`, `≰_W Id` | head consistent | C01 |
| 3.3 `ModelsHeineBorel` | `a = b`; real endpoints | one point covered by one interval, `n = i + 1`; real-endpoint form covered by SecondOrderArithmetic §4.4 | holds | none |
| 3.4 bounded / sup / uniformly continuous | item 3 "has a supremum" | unbounded `f` has none, so item 3 gives item 2 | consistent | none |
| 4.1 bundles | Lean list vs README list | WKL: 3 of 10 items; ACA: 9 of 11 | shortened | C05 |
| 4.2 `zoo_omegaModel_separations` | each of 8 conjuncts | REC; low Scott set; Jockusch colouring; `Π⁰₂` homogeneous sets in jump ideals; Seetapun | holds | none |
| Tau Ceti contract | pin `f98bd9c` | `Hierarchy/Basic.lean` present; `use_principle` absent | mismatch | C03 |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.1 | SecondOrderArithmetic §1.1 | yes | yes | `IsTuringIdeal` |
| 0.1 | SecondOrderArithmetic §1.2 | yes | yes | trees, `encodeTree`, `IsPath` |
| 0.1 | ComputabilityTheory §3.1 | yes | yes | `Set.jump`, `Set.Low` |
| 0.2 | SecondOrderArithmetic §1.1 | yes | yes | |
| 0.2 | SecondOrderArithmetic §1.2 | yes | yes | |
| 0.2 | SecondOrderArithmetic §1.3 | yes | yes | jump ideals |
| 0.2 | SecondOrderArithmetic §3.2 | yes | yes | `IsPAOver`, `IsDNC2`, both named lemmas |
| 0.2 | ComputabilityTheory §0.1 | yes | yes | codes and evaluation |
| 0.2 | ComputabilityTheory §0.2 | yes | yes | use and substitution |
| 0.2 | ComputabilityTheory §1.1 | yes | yes | |
| 0.2 | ComputabilityTheory §3.1 | yes | yes | |
| 1.1 | SecondOrderArithmetic §2.3 | yes | yes | coded trees and paths |
| 1.1 | SecondOrderArithmetic §2.4 | yes | yes | |
| 1.1 | SecondOrderArithmetic §3.4 | yes | yes | range of injections ↔ `ACA₀` |
| 1.2 | SecondOrderArithmetic §0.2 | yes | yes | |
| 1.2 | SecondOrderArithmetic §0.3 | yes | yes | `sigma0kBound` |
| 1.2 | SecondOrderArithmetic §2.5 | yes | yes | |
| 1.2 | SecondOrderArithmetic §2.1 (in text) | yes | partly | semiring laws in `RCA₀`, no `PA⁻`; N03 |
| 1.3 | SecondOrderArithmetic §2.3 | yes | yes | `IsIncSeq` |
| 1.3 | SecondOrderArithmetic §2.4 | yes | yes | |
| 1.3 | SecondOrderArithmetic §3.4 | yes | yes | |
| 1.4 | SecondOrderArithmetic §3.1 | yes | yes | |
| 1.4 | SecondOrderArithmetic §3.2 | yes | yes | `cone_avoidance_basis_theorem` |
| 1.4 | SecondOrderArithmetic §3.3 | yes | yes | |
| 1.4 | ComputabilityTheory §3.2 | yes | yes | |
| 1.4 | ComputabilityTheory §4.3 | yes | yes | Limit Lemma |
| 2.1 | SecondOrderArithmetic §2.3 | yes | yes | |
| 2.1 | SecondOrderArithmetic §2.6 | yes | yes | |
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
| 3.1 | SecondOrderArithmetic §4.2 | yes | yes | |
| 3.1 | SecondOrderArithmetic §4.3 | yes | yes | `ConvergesTo`, `IsLub` |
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
| Conventions 2 | SecondOrderArithmetic §0.3 | yes | partly | `Theory.Entails` is in §0.1; N03 |
| Conventions 2 | SecondOrderArithmetic §0.4 (bare "§0.4") | yes | yes | compactness transport |


Downstream use: WKL₀ bundle (4.1), 10 clauses: `WKL0` → SecondOrderArithmetic §2.6; bounded König, `Σ⁰₁` separation → SecondOrderArithmetic §3.4; Lindenbaum, completeness → 2.1; prime ideals → 2.2; Heine–Borel → 3.3; bounded, extreme value, uniform continuity → 3.4 with SecondOrderArithmetic §4.4. In Lean: three clauses only (C05).

Downstream use: Seetapun's theorem (1.4), 3 clauses: `Problem.rt 2 k` → 0.1; cone avoidance → 0.1; `k ≥ 1` → hypothesis. In Lean: `rt2_admits_cone_avoidance`, statable from the pinned modules alone.

Downstream use: `RT²_k ↔ SRT²_k ∧ COH` (1.4), 4 clauses: `ModelsRT`, `ModelsSRT2`, `ModelsCOH` → 1.3, 1.4; model of `RCA₀` → SecondOrderArithmetic §0.3. In Lean: stated, not statable at the pins (R01).
- The README names no downstream consumer; the three statements above were taken from its headline bullets.
- Source locators checked against the text: 0 (neither book readable).
- Library declarations opened at the Tau Ceti pin `f98bd9c`: 16 (`Set.join_turingReducible`, `Set.turingReducible_jump`, `Set.not_low_jump`, `Code.encodeCode`, `evalStage`, `Code.subst`, `Code.eval_subst`, `IsSigma`, `Converges`, both Limit Lemma forms and others); 1 absent (`use_principle`).
- Cross-roadmap citations resolved: 54 rows above; the 102 names of the SecondOrderArithmetic contract were each found in that roadmap's `Suggested.lean` at its open head.
- Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`; no upward or cyclic line. ReverseMathematics is in the merge order; SecondOrderArithmetic is an open new roadmap and is named in the description.
- Elaboration: not possible at this head (R01). Padding and signatures were decided by reading; no `#check` pass was run.
- Duplication: no instance–solution problems, Weihrauch reducibility, coded rings or reversal statements in the pinned Mathlib or Tau Ceti, on main, or at the open heads; one private helper duplicates Tau Ceti (C04).

Overlap check: read SecondOrderArithmetic, ComputabilityTheory, HigherRecursionTheory (and TypeTwoComputability, which leaves Weihrauch reducibility outside its scope); nothing shared. SecondOrderArithmetic's scope section assigns problems, reducibilities and all reversals to this roadmap.

Source independence: 0 passages compared with 0 sources, since neither [S] nor [DM] could be read; largest share DM, about 71 of 108 bracketed citations; contents compared with DM: not done from the text. By the README's own locators the layers do not map one to one onto either book (Layer 0 ↔ DM Chs. 3–4 only; Layers 1–3 each draw on both books).

Research link: the headline targets are the equivalences with `WKL₀` and `ACA₀` of Simpson (2009) and the analysis of Ramsey's theorem for pairs (Seetapun, Cholak–Jockusch–Slaman, Chong–Lempp–Yang) as given in Dzhafarov–Mummert (2022); this rests on the README's references and scope section, not on a text read.

## Not verifiable

- [S] Simpson, *Subsystems of Second Order Arithmetic*: the DOI resolves to the publisher's page only; no legal copy found. All [S] locators of the sample (II.6.6, III.2.1–2, III.4.1–3, III.5.1–5, III.7.1–6, IV.1.1–2, IV.2.1–3, IV.3.1–3, IV.6.1–4) are unchecked.
- [DM] Dzhafarov–Mummert, *Reverse Mathematics*: the DOI is with a paywalled publisher; no legal copy found. All [DM] locators of the sample (Chs. 3, 4, 6, 8, 10) are unchecked, among them Thm. 8.4.13 (R03) and Thm. 8.5.1 (first question).
- The elaborated types of the declarations: the file does not build at this head.

## Source issues

- none

## For the human reviewers

- Not tested: [DM] has the largest share of the locators (about 71 of 108) and neither its text nor [S] could be read; wording and arrangement were not compared with either book.
- Dependency: every internal statement rests on SecondOrderArithmetic, which is an open pull request (#6048) and not on main; the description says so.
- Licence: the description states that the README and `Suggested.lean` were drafted with an AI assistant against the two books; no passage could be compared with them.
