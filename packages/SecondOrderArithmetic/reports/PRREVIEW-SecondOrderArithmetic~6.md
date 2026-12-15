# Review of SecondOrderArithmetic (pull request #6048 at fb52553)

**Verdict:** accepted

**Summary.** Accepted: no finding remains. Both findings of the previous review are repaired: the unrelativized inseparable pair is now used only for `X = ∅`, with the tree of 2-valued `X`-DNC functions as the route for a general oracle, and closure under primitive recursion is stated as `exists_primrec`. There is one small correction and one format note, neither blocking. As before, neither cited book could be read from a legal place, so the source locators are left to the human reviewers.

## C01 — Eight definitions of `Suggested.lean` still serve no stated target

A reader of the Lean file cannot tell which definitions the 35 targets rest on. No `sorry`'d statement uses `L2.numOfNat`, `IsFinitelyBranching`, the `List ℕ` abbreviations `IsNatPath` and `encodeNatTree`, `CodedSet.Infinite`, `L2.ExtendsSeq`, `L2.IsIncSeq` or `CodedSet.IsFinitelyBranchingTree` (each occurs in the file only at its own declaration or in other unused definitions). The README keeps them as definitions of 0.1, 1.2 and 2.3, so the Lean file would lose nothing without them; or say in the module docstring that they are kept as the carriers of README definitions with no target of their own.

## N01 — The relativized inseparable pair of 3.2 uses one letter for a code and for its number

In 3.2 (README line 242), `{e | Code.eval X.oracle e e = Part.some b}` writes `e` both as a `TauCeti.Oracle.Single.Code` and as its input; `IsDNC2` in the Lean file writes `Code.eval X.oracle c c.encodeCode`. Writing the set the same way would let it be matched to the definition.

## Questions for the author

Neither book could be read from a legal place, so these remain questions, not requests.

- 3.2 cites [S, I.8.8] for Kleene's tree and 4.3 cites [S, II.4.7] for the Specker sequence. Are those the items, or is the tree in I.10/VIII.2.15 only and the failure of monotone convergence in `REC` inside the reversal of III.2?
- 0.3 cites [S, II.1.3] for `Σ⁰ₖ` and `Π⁰ₖ` induction at every `k`, and Convention 5 says `PA⁻` has "fourteen" axioms in [DM, 5.3.2]. Are the general `k` and the count the sources'?

## Previous findings

- R01 — repaired: "for `X = ∅` from `ComputabilityTheory` `L5.1`'s computably inseparable c.e. sets (`TauCeti.diagonalFiber`), and for general `X` via the tree of 2-valued `X`-DNC functions".
- R02 — repaired: `exists_primrec` is stated with `IsCodedFun`, `IsCodedFun2`; the docstring's list of omitted headlines now names only the Archimedean ordered field.
- C01 — repaired: the theorem is gone from the Lean file; 3.2 carries it as a Check that cites `isSigma_zero_mem_iff_turingReducible`, which the Tau Ceti contract now lists.
- C02 — repaired: `IsTree T := T ∈ Descriptive.tree α`; `Descriptive.tree` is in the `*Needs:*` of 1.2 and under "From Mathlib".
- C03 — partly repaired: `CodedSet.ext`, `mem_mk`, `coe_mk`, `models_RCA0_of_models_WKL0`, the instance, `models_WKL0_iff`, the `List ℕ` `IsNatTree` and `realZeroSet` are removed, and 0.3 now agrees with the file; eight unused definitions remain (C01 above).
- C04 — repaired: "in a nonstandard model `M` of `PA` whose sets are those arithmetically definable over `M`".
- C05 — repaired: 4.4 states consistency, domain refinement and codomain enlargement as formulas, defines `dom(Φ)`, and requires totality on `[0, 1]` (respectively `ℝ`).
- C06 — repaired: 2.3 cites [S, I.6.5, I.10.1, III.7.1], the four docstrings [S, I.6.5, III.7.1], and the reference list names I.6–10 and III.7.
- C07 — repaired: "*Needs:* 1.1, 3.1, 4.2; ComputabilityTheory §1.2, §3.1."
- N01 — repaired: the module docstring says what the private `realize_*`, `model_*` lemmas and the anonymous instances are for.
- N02 — partly repaired: Convention 2 and 0.1 no longer name `instCompatibleArithNat` or `SetLike.ext`; the rest is a matter of taste and is not raised again.
- Questions — two answered by sharper locators (2.5 now [S, Cor. II.3.10, Ex. II.3.14]; 3.1 cites [DM, §5.6.2] and 3.4 [DM, Thm. 5.6.2]); two stand above.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 2.4 `exists_primrec` | `P = ∅`; `f`, `g` arbitrary off their domains; one-tactic probe | `P = ∅`: graph of `h` is `∅`, coded by `Δ⁰₁` comprehension; `IsCodedFun2` constrains `h` on `U × P` only; `simp`, `rfl`, `infer_instance`, `simp_all`, `h := g` all fail | true ([S, II.3.4] with a parameter set); README and Lean both read `g((h(m, n̄), m), n̄)` | none |
| 1.2 `IsTree` via `Descriptive.tree` | `T = ∅`; prefix closure | `IsTree T ↔ ∀ σ τ, τ <+: σ → σ ∈ T → τ ∈ T` proved on a scratch copy with `Descriptive.Tree.mem_of_prefix`; `¬ IsInfiniteTree ∅` proved | same object as before | none |
| 3.2 Kleene tree routes | `X = ∅`; `X = ∅′` | `X = ∅`: separators of `diagonalFiber 0, 1` have no computable member; `X = ∅′`: the DNC₂ tree uses `Code.eval X.oracle`, so `X` computes no path | both routes sound for the oracles they are named for | N01 |
| 3.2 Check (`pathSet`) | `f` constant; `P = ∅` | `IsSigma P 0 (· ∈ pathSet f)` unfolds to a `ComputableIn {P.oracle}` Boolean function equal to `f`; lemma at the pin has exactly `IsSigma Z 0 (· ∈ C) ↔ TuringReducible C.oracle Z.oracle` | Check true | none |
| 2.6 parenthetical on `WKL0` | `WKL0 = RCA0 ∪ {WKL}` | `M ⊨ T ∪ {φ}` gives `M ⊨ T` and `M ⊨ φ`; `satisfies_WKL` (proved in file) gives `ModelsWKL` | true | none |
| 3.4 Check on `ACA₀′` | `M ⊨ PA` nonstandard; `M ⊨ IΣ₁` only | definable sets of a model of `PA` satisfy set induction and arithmetical comprehension; without `PA` induction fails | true as now stated | none |
| 4.3 `*Needs:*` | `∅′` | infinite c.e. (§1.2 gives an injective enumeration) and noncomputable (§3.1); `Σ 2^{-(f(i)+1)} ≤ 1` by injectivity | inputs all cited | none |
| 4.4 coded continuous functions | `Φ = ∅`; constant `c`: `Φ = {(a, r, b, s) : \|b − c\| < s}`; two neighbourhoods of one `x` | `∅` satisfies 1–3 with empty domain, so totality is needed and is stated; constant: 1 by `\|b − b′\| < s + s′`, 3 by `\|b′ − c\| < s′`; uniqueness of `f(x)` from 2 then 1 | definition determines the function | none |

The rows of the previous review, of `0e13dee`, stand for the untouched statements.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.2 | ComputabilityTheory §0.1, §0.2, §1.1, §3.1, §3.2 | yes | yes | single-oracle codes and `eval` for the DNC₂ tree; `Set.Low` |
| 3.2 | ComputabilityTheory §5.1 | yes | yes | now used for `X = ∅` only, which is what §5.1 states |
| 4.3 | ComputabilityTheory §1.2 | yes | yes | "an infinite set is c.e. iff it is the range of an injective total computable function" |
| 4.3 | ComputabilityTheory §3.1 | yes | yes | the jump is c.e. and not computable |

- Source locators checked against the text: 0 (changed locators: 2.3, 2.5, 3.1, 3.4, 4.4); see Not verifiable. The conditions of 4.4 agree with the standard definition of a code of a continuous partial function as I know it, not as read at the locator.
- Library declarations opened at the pins: `Descriptive.tree`, `Descriptive.Tree.mem_of_prefix` (`Mathlib/SetTheory/Descriptive/Tree.lean`); `TauCeti.ArithmeticalHierarchy.isSigma_zero_mem_iff_turingReducible` (`TauCeti/Computability/Hierarchy/Basic.lean`).
- Cross-roadmap citations resolved: ComputabilityTheory §1.2 and §5.1 on main, both present. Dependency check: `depcheck: 28 roadmaps, 113 edges, 0 problem(s)`.
- Elaboration: `Suggested.lean` elaborates with 35 `sorry` warnings and no other message; nothing that used the removed instance or theorems broke. Two scratch probes elaborate (the `IsTree` equivalence; the failed one-tactic attempts on `exists_primrec`).
- Automatic checks: one hit, set aside below; the bare `import Mathlib` is noted and is not a remark.
- Names removed from the Lean file (`models_RCA0_of_models_WKL0`, `Model.models_WKL0_iff`, `realZeroSet`, `instCompatibleArithNat`, `computableIn_iff_turingReducible_pathSet`, the `List ℕ` `IsNatTree`) no longer occur in the README as declarations. No change outside the folder; no `set_option`, sorry'd data or machine path.
- The description agrees with the head: it names `exists_primrec` and none of the removed declarations.

Overlap check: read ReverseMathematics, HigherRecursionTheory, ComputabilityTheory, SaturationAndQuantifierElimination, TypeTwoComputability; nothing shared (as in the previous review; the change adds no object, and no open pull request changes or drops anything this roadmap cites).

Source independence: changed passages only; 0 passages compared with 0 sources, since neither [S] nor [DM] could be read; largest share [S], as in the previous review (76 of 89 bracketed citations then); contents not compared with [S]. The diff adds, removes and reorders no layer.

Research link: the base theories of reverse mathematics (Simpson 2009) with the Jockusch–Soare low basis theorem and the ω-model characterizations used throughout Dzhafarov–Mummert 2022; consumed by the open ReverseMathematics roadmap for Ramsey-theoretic and analytic reversals. Rests on the README's summary, 3.2 and its references.

## Not verifiable

- Every locator into [S] (Simpson, *Subsystems of Second Order Arithmetic*), including the sampled targets that fall in changed passages (1.2, 2.3, 2.5, 2.6, 3.1, 3.2, 3.4, 4.3, 4.4): no legal copy was found in the previous round and none is cached; the search was not repeated.
- Every locator into [DM] (Dzhafarov–Mummert, *Reverse Mathematics*), including the new [DM, Def. 10.3.3] and [DM, §5.6.2]: paywalled, no cached copy.

Automatic checks set aside as false positives: Mathlib's compactness theorem `FirstOrder.Language.Theory.isSatisfiable_iff_isFinitelySatisfiable`, named under "From Mathlib", was read as a declaration of this roadmap's own (it exists at the pin).

## Source issues

- none

## For the human reviewers

- Not tested: [S] has the largest share of the locators and neither it nor [DM] could be read; wording, locators (including those this change sharpened) and arrangement were not compared with either book.
- Licence: the README's references name two external Lean formalisations as prior art (`FormalizedFormalLogic/Foundation`, `Mathias-Stout/Many-sorted-model-theory`); the declarations of `Suggested.lean` were not compared with them.
- Licence: the description says the text and the Lean file were drafted with AI assistance checked against [S] and [DM]; with both unreadable here, closeness of wording to them is untested.
