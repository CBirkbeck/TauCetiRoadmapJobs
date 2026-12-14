# Review of SecondOrderArithmetic (pull request #6048 at 9bc6032)

**Verdict:** needs changes

**Summary.** Changes are needed: four findings. Two sentences of the README state false mathematics (the set used in the sketch of `ACA₀ ⊨ WKL₀` in 2.6, and the converse half of the finite-set coding theorem in 2.2); several headline theorems that can be stated with the file's own carriers are absent from `Suggested.lean`; and the file carries a `set_option`. There are four small corrections and two format notes. Neither cited book could be read from a legal place, so no source locator was checked against its text; that, and the two external Lean formalisations the README names, are left to the human reviewers.

## R01 (P2) — The set that the sketch of `ACA₀ ⊨ WKL₀` in 2.6 takes by arithmetical comprehension contains at most the empty sequence

The route in 2.6 (README line 209) builds the leftmost path from the set `{s ∈ T | ∀ k ∃ t ∈ T, lh(t) = k ∧ s ⊆ t}`. An implementer who follows it gets a set from which no path can be selected.

Take `T` the full binary tree and `s = ⟨0⟩`. At `k = 0` the only `t` of length `0` is `⟨⟩`, and `⟨0⟩ ⊆ ⟨⟩` is false, so `s` is not in the set; the same holds for every nonempty `s`, in every tree. The set intended is that of the nodes with extensions of every greater length.

Quantify over `k ≥ lh(s)` (or write `lh(t) = lh(s) + k`).

## R02 (P2) — The converse in the finite-set coding theorem of 2.2 is false as stated: not every number is a code

In 2.2 (README line 170) the theorem ends "conversely every `c ∈ N` decodes to a bounded set in `M.sets`". With the pairing `(i, j) = (i + j)² + i` of the same section a code is a number of the form `(k, (m, n))`, and Convention 7 already notes that the pairing is not surjective.

In `ℕ`: `(i, j) = 3` would need `i + j ≤ 1`, which gives only the values `0`, `1`, `2`; so `3` is not a pair, and `L2.RepresentsFiniteSet 3 X` in `Suggested.lean` fails for every `X`. What the later sections use is the statement for triples: for all `k, m, n` the set `{i < k | m(i + 1) + 1 ∣ n}` exists (by `Σ⁰₀` comprehension) and is bounded.

State the converse for every triple `k, m, n`, or for every `c` of the form `(k, (m, n))`.

## R03 (P2) — Headline theorems that can be stated with the file's own carriers are absent from `Suggested.lean`, and its docstring names none as left out

The summary's third headline lists finite-set coding, `Π⁰₁` induction, `Σ⁰₁` bounding, the equivalence of `WKL₀` with bounded König's lemma, and the equivalence of `ACA₀` with the existence of the range of every injective function (targets 2.2, 2.5, 3.4). None is stated in the Lean file, so the acceptance test does not test them; the module docstring says only that the file "is not an exhaustive checklist". The carriers are there: `pi0kInd`, `sigma0kBound` and `L2.CodesFiniteSet` are declared and no statement uses them.

Each of the following elaborates against the file as it stands (with `sorry` as the only warning):

```lean
theorem models_pi01Ind {N : Type w} [L2.Structure N] {M : SecondOrder.Model N} [M ⊨ RCA0] :
    M ⊨ pi0kInd 1 := by sorry
theorem models_sigma01Bound {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] : M ⊨ sigma0kBound 1 := by sorry
theorem existsUnique_codesFiniteSet {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] (X : SecondOrder.CodedSet M) (hX : ∃ k : N, ∀ i ∈ X, L2.lt i k) :
    ∃! c : N, L2.CodesFiniteSet c (X : Set N) := by sorry
theorem models_ACA0_iff_range {N : Type w} [L2.Structure N] {M : SecondOrder.Model N}
    [M ⊨ RCA0] : M ⊨ ACA0 ↔ ∀ f : SecondOrder.CodedSet M, f.IsNatSeq →
      (∀ i j k : N, L2.pair i k ∈ f → L2.pair j k ∈ f → i = j) →
      ∃ X : SecondOrder.CodedSet M, ∀ n : N, n ∈ X ↔ ∃ m : N, L2.pair m n ∈ f := by sorry
```

Bounded König's lemma elaborates in the same way, with `T.IsInfiniteNatTree`, a bound `g` with `g.IsNatSeq`, and `f.IsNatPath T`. State these (the names are suggestions), and name in the module docstring each headline that is left out with the carrier it lacks: closure under primitive recursion, and the Archimedean ordered field of coded reals, which needs the field operations.

## R04 (P2) — `Suggested.lean` sets an option

Line 43 is `set_option autoImplicit false`; a roadmap's Lean file carries no `set_option` of any kind. The file does not need it: with the line deleted it elaborates with the same 27 `sorry` warnings and nothing else. Delete the line.

## C01 — Most of `Suggested.lean` is a proved implementation, part of it declared in Mathlib's namespace

Of about 430 declarations, 27 are `sorry`'d targets; the rest are definitions and proved lemmas (the `relabel_*`, `realize_*`, `subst_*`, `liftAt_*` families, `card_L2`, `le_def`, `omegaModel_sets`, and so on). As targets they ask an implementer for nothing, and they hide the 27 statements the file exists for. Twenty of them are declared under `_root_.FirstOrder.Language` (for example `Term.realize_liftAt_self`, `BoundedFormula.toSecondOrder`, `LHom.onSecondOrder`), where a later Mathlib declaration of the same name would break the file.

The smallest repair keeps the definitions the 27 targets and the statements of R03 need, and marks the five proved `satisfies_*Instance` characterizations and `satisfies_WKL` as sanity checks that the schemes mean what the README says (they are worth keeping: they are what makes `RCA0`, `ACA0` and `WKL` trustworthy). The simp lemmas would go to Tau Ceti with the implementation, and the `FirstOrder.Language` declarations into this roadmap's namespace.

## C02 — The supplier contract for the arithmetical hierarchy describes an older pin

The contract (README line 375) says the hierarchy modules are "ahead of the repository's current `lake-manifest.json` pin `2fd255d9`". The manifest at this head pins Tau Ceti at `f98bd9c`, where `TauCeti/Computability/Hierarchy/Basic.lean`, `Hierarchy/Post.lean` and `Hierarchy/NormalForm/Basic.lean` exist with `IsSigma`, `IsPi`, `IsDelta`, `isSigma_succ_iff_exists_recursiveIn_domain`, `isDelta_succ_mem_iff_turingReducible_iterate_jump` and `not_isPi_succ_iterate_jump`. Drop the clause about the pin (it is also a sentence about the state of a branch, which a README does not carry). In the last contract line, `use_principle` is not a declaration at the pin; `TauCeti.Oracle.Single.Code.evaln_eq_some_of_eqOn` is.

## C03 — Four dependency statements disagree with where things are defined

- 1.2 asks for the characterization of Scott sets by 2-valued DNC functions and PA degrees, but those notions (`IsDNC2`, `IsPAOver`) and their equivalence are targets of 3.2, which itself needs 1.2. Move that bullet to 3.2, or the two definitions to 1.2 (with ComputabilityTheory §0.1 in its `*Needs:*`).
- 0.3 lists `models_RCA0_of_models_WKL0`, `models_WKL0_of_models_ACA0` and the `WKL0` instance among its targets, though `WKL0` is defined in 2.6, which states them again and needs 2.3 and 2.4. Leave them to 2.6.
- "How to read the build" (line 21) says Layer 4 needs Layers 1 and 2; 4.3 needs 3.1, as the layer's own Dependencies paragraph says.
- 0.1 needs Mathlib's `FirstOrder.Language` and `FirstOrder.Language.Term`, not only "`Set`, `Fin`".

## C04 — The description names a declaration that does not exist

The Layer 3 bullet of the description reads "relativized low basis theorem (`IsLowScottSet`)". Neither file declares `IsLowScottSet`; the statement is `exists_low_scottSet`, and the low basis theorem is `low_basis_theorem`. The right text: "relativized low basis theorem (`low_basis_theorem`) and a Scott set of low sets (`exists_low_scottSet`)".

## N01 — Seven names in code font are declared nowhere

`L.OneSorted`, `M.toFirstOrder`, `φ.toFirstOrder`, `A.toSecondOrder` (0.4), `negDual` (0.2), `arithInd` (0.3) and `IsLub` (4.3) are not in `Suggested.lean`, so a reader cannot tell a proposed name from a declaration. Write them as proposed names in prose, or declare them.

## N02 — Conventions 1–2 and 0.1 read as an inventory of Lean declarations

Attribute lists (`@[ext]`, `@[simp]`), instance names and remarks on typeclass diamonds fill the paragraphs in which a reader looks for the language, the models and the satisfaction relation. The mathematics would read more easily with those moved to docstrings.

## Questions for the author

Neither book could be read from a legal place, so these are questions, not requests.

- 3.2 cites [S, I.8.8] for Kleene's tree. The README's own reference list places I.8 in the introductory chapter on mathematics within `RCA₀`; is the tree not in I.10 or VIII.2.15 only?
- 4.3 cites [S, II.4.7] for the Specker sequence and [S, II.4.8], [S, II.4.9] for nested intervals and uncountability. Is the failure of monotone convergence in `REC` stated in II.4, or only inside the reversal in III.2?
- 2.1 says [S, II.2.1] lists "twenty-five" properties. Is that count the source's?
- 0.3 cites [S, II.1.3] and [S, II.1.4] for `Σ⁰ₖ`/`Π⁰ₖ` induction and `Δ⁰ₖ` comprehension at every `k`. Do those items go beyond `k = 1`? If not, say that the general schemes are this roadmap's.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 0.1 `Model`, `omegaModel`, `Entails` | `(ℕ, {∅})`; model in a larger universe | carrier and `sets` nonempty by fields; `Entails` over `Type 0` for `L2`, `recModel : Model ℕ` lies there | sound | none |
| 0.3 basic axioms, `RCA0`, `ACA0` | 8 sentences against `ℕ`; `(ℕ, {∅})` | `mulSucc` reads `m·(n+1) = m·n + m`; `ltSucc` an iff; `{∅}` lacks `ℕ`, fails `Δ⁰₁`-CA | sound | none |
| 0.3 `indInstance`, `caInstance`, `sepInstance`, `boundInstance` | proved characterizations read | each iff is the scheme with parameters `ρ`, `σ`; bound `y < w` strict | sound | none |
| 0.2 `IsArithLevel` | `∃x θ` with `θ` bounded, at levels 1 and 2 | level 1 by `sigma00`, `lift`, `exN`; level 2 by `lift` twice then `exN` | monotone in `k` | none |
| 1.2 `IsScottSet` | `Set.univ`; `{Y ≤_T ∅'}` | König gives a path; relativized Kleene tree has no `∅'`-computable path | sound | C03 (bullet 3) |
| 1.3 `ARITH`, `IsJumpIdeal` | `n = 0`; Post form | `jump^[0] ∅ = ∅` gives `REC ⊆ ARITH`; `⋃ Σ⁰ₙ = ⋃ Δ⁰ₙ₊₁` by the pinned Post theorem | sound | C02 |
| 2.1 arithmetic | `m < n → ∃ k < n, m+k+1 = n` at `m=0, n=1` | `k = 0 < 1` | sound | question (count) |
| 2.2 finite-set coding | `c = 0, 1, 2, 3` | `0=(0,(0,0))`, `1=(0,(0,1))`, `2=(1,0)`, `3` not a pair | converse false | R02 |
| 2.3 `IsSeqCode`, `IsSeqPrefix` | empty sequence; length bound | `s = 0, l = 0` holds; `lh(s) ≤ k ≤ s`, so bound `l₁ < s+1` loses nothing | sound | none |
| 2.4 minimization | hypothesis `∀n̄ ∃m f(m,n̄)=1` | total, so `μ` defined | sound | none |
| 2.5 induction/bounding Check | `IΣ⁰₁ ⟺ IΠ⁰₁ ⟺ LΣ⁰₁ ⟺ LΠ⁰₁` | all four from `Σ⁰₁` induction; `BΣ⁰₂` not in `IΣ₁` | sound | R03 |
| 2.6 `WKL`, `ModelsWKL`; sketch | `T = 2^{<ℕ}`, `s = ⟨0⟩`, `k = 0` | `satisfies_WKL` proved; sketch set excludes `⟨0⟩` | sketch false | R01 |
| 3.1 three ω-model theorems | `S = {∅}`, `REC`, `univ` | `{∅}`: not an ideal, not `RCA₀`; `REC`: both; `univ`: all three | sound | none |
| 3.2 low basis, cone avoidance, PA/DNC₂ | `X = ∅`; `P` not assumed above `X` | `(Y⊕∅)' ≤ ∅'` gives `Y.Low`; DNC₂ route queries indices only, needs no `X ≤_T P` | sound | none |
| 3.3 separations | `recModel`; low Scott set | Kleene tree in `REC` without path; `∅'` not low, so not a jump ideal | sound | none |
| 3.4 normal forms; `Π⁰₁` separation Check | reduction for `Σ⁰₁` | complements cover `N`, reduce to a `Δ⁰₁` partition | sound | R03 |
| 4.2 `RatEq`, `RatDistLeInv`, `CodedReal.Eq`, `Le` | cross-multiplied | `a₁d₂+b₂d₁ = a₂d₁+b₁d₂`; `p·|lhs−rhs| ≤ d₁d₂`; `Eq` bound `2/2ᵏ` | match 4.2 | none |
| 4.3 nested intervals, Specker, `DistLeInv` | `p = 0`; hypotheses | `err = d₁d₂(pm+2p)` gives `1/p + 2/2ᵐ`; `p = 0` guarded; limit found by `Σ⁰₁` search | sound | question (locator) |
| 4.4 open sets, continuous functions | membership `∃n, aₙ < x < bₙ` | `Σ⁰₁` since `<_ℝ` is `Σ⁰₁` | sound; no Lean | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 | ComputabilityTheory §2.2 | yes | yes | oracle, join, empty oracle; `oracle_compl_turingEquivalent` at the pin |
| 1.2 | ComputabilityTheory §1.1 | yes | yes | c.e. and computable in an oracle |
| 1.3 | ComputabilityTheory §3.1, §3.2 | yes | yes | jump and its non-reducibility; Post's theorem |
| 3.1 | ComputabilityTheory §0.2, §1.1, §3.2 | yes | yes | use, relative c.e., Post |
| 3.2 | ComputabilityTheory §0.1, §0.2, §1.1, §3.1, §3.2, §5.1 | yes | yes | codes and `encodeCode`, inseparable diagonal fibres |
| 3.3 | ComputabilityTheory §3.1 | yes | yes | `Set.not_low_jump` |

- Downstream use: `omegaModel S hS ⊨ WKL0 ↔ IsScottSet S`, 4 clauses: `omegaModel` → 0.1; `WKL0` → 2.6; `IsScottSet` → 1.2; tree coding comparison → 2.3 with 1.2.
- Downstream use: over `RCA₀`, `WKL₀ ⟺ Σ⁰₁` separation `⟺` bounded König's lemma, 4 clauses: `[M ⊨ RCA0]` → 0.3; `sigma01Sep` → 0.3; bounded trees and paths → 2.3; the Lean statement of the third → absent (R03).
- Downstream use: nested interval completeness in `M ⊨ RCA₀`, 3 clauses: `CodedRealSeq`, `nth` → 4.3; `≤` on `CodedReal` → 4.2; `ConvergesTo` → 4.3.
- Source locators checked against the text: 0 of about 109 (74 into [S], 35 into [DM]); see Not verifiable.
- Library declarations opened at the pins: the Tau Ceti names of the supplier contracts under `TauCeti/Computability/` (all found except `use_principle`), 7 Mathlib names (all found).
- Cross-roadmap citations resolved: 14 section citations of ComputabilityTheory on main, all found. Dependency check: `depcheck: 28 roadmaps, 116 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with 27 `sorry` warnings and no other message; the same without line 43. Five absent headline statements elaborated separately against the file. One-tactic probe (`rfl`, `simp`, `infer_instance`) on 10 of the `sorry`'d theorems: none closes.
- Elaborated types of all declarations compared with their binders: no hypothesis lost.
- Ownership: Scott sets, Turing and jump ideals, the low basis and cone avoidance theorems, PA degrees and `L₂` are stated in no roadmap on main and in no other open roadmap; this roadmap owns them. The open ReverseMathematics roadmap consumes them and owns none.

Overlap check: read ReverseMathematics, HigherRecursionTheory, ComputabilityTheory; nothing shared (ReverseMathematics cites this roadmap's sections; HigherRecursionTheory's Kleene basis theorem is the `Σ¹₁` one).

Source independence: 0 passages compared with 0 sources, since neither [S] nor [DM] could be read; largest share [S], about 74 of 109 locators; contents not compared: the table of contents of [S] could not be read. By the README's own locators, 2.1–2.5 and 4.1–4.4 run through [S] II.2.1 to II.6.5 in increasing order, an order the `*Needs:*` chain 2.1 → 2.2 → 2.3 → 2.4 → 2.5 → 4.1 → 4.2 → 4.3 → 4.4 forces; Layers 0, 1 and 3 draw on other chapters and on [DM].

Research link: the base theory of reverse mathematics (Friedman; Simpson 2009), with the Jockusch–Soare low basis theorem and the ω-model characterizations used throughout Dzhafarov–Mummert 2022; consumed by the open ReverseMathematics roadmap for Ramsey-theoretic and analytic reversals. Rests on the README's summary, 3.2 and its references.

## Not verifiable

- Every locator into [S] (Simpson, *Subsystems of Second Order Arithmetic*): the publisher's page is not an open copy, and the chapter on the author's page was refused because its address does not name the author. No cached copy.
- Every locator into [DM] (Dzhafarov–Mummert, *Reverse Mathematics*): the DOI resolves only to a paywalled page. No cached copy.
- The Post-theorem form of `ARITH` in 1.3 was read against the pinned declarations, not elaborated.

Automatic checks set aside as false positives: two library names in the README were read as this roadmap's own declarations (Mathlib's compactness theorem `FirstOrder.Language.Theory.isSatisfiable_iff_isFinitelySatisfiable` and Tau Ceti's `not_isPi_succ_iterate_jump`; both exist at the pins); 46 declarations were reported as having lost an instance binder (`[L2.Structure N]`, `[CompatibleArith M]`) that their elaborated types do carry.

## Source issues

- none

## For the human reviewers

- Not tested: [S] has the largest share of the locators (about 74 of 109) and neither it nor [DM] could be read; wording, locators and arrangement were not compared with either book.
- Licence: the README's references name two external Lean formalisations as prior art (`FormalizedFormalLogic/Foundation`, `Mathias-Stout/Many-sorted-model-theory`); the roughly 400 implemented declarations of `Suggested.lean` were not compared with them.
- Licence: the description says the text and the Lean file were drafted with AI assistance checked against [S] and [DM]; with both unreadable here, closeness of wording to them is untested.
