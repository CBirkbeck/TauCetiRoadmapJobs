Triage (claude) of REPORT-SecondOrderArithmetic~1 at 935eb38
Verdict: rejected

## Evidence

**What the roadmap asserts.** In `TauCetiRoadmap/SecondOrderArithmetic/Suggested.lean` (unchanged between
`4c65d8f2458d` and `935eb38`; only `STATUS.md` and `PROGRESS.md` of the folder differ) the anchor is

    theorem SecondOrder.Model.satisfies_WKL {N : Type w} [L2.Structure N] (M : Model N) :
        M ⊨ WKL ↔ M.ModelsWKL

It is not a `sorry` target: the file header lists it among the "six proved semantic characterizations"
serving as sanity checks, and the file carries its full proof. Both sides of the equivalence are built
from definitions the file itself states with real bodies:

- `L2.BetaMem`, `L2.IsCanonBeta`, `L2.SeqAt`, `L2.IsSeqCode`, `L2.IsBinarySeqCode`, `L2.IsSeqPrefix`
  (section `Coding`) are written with bounded quantifiers only, each witness bounded by `s + 1`
  (or `n + 1`, `s + t + 1`), e.g. `SeqAt s i j := ∃ k < s + 1, ∃ m < s + 1, ∃ n < s + 1,
  IsCanonBeta s k m n ∧ BetaMem k m n (pair i j)`.
- `L2.seqAtFormula`, `L2.isSeqCodeFormula`, `L2.isBinarySeqCodeFormula`, `L2.isSeqPrefixFormula` are the
  same bounded quantifiers as `L2.bExN` / `L2.bAllN` syntax, and the private `realize_*` lemmas are
  hypothesis-free and closed by `simp` unfolding of both sides.
- `ModelsWKL`, `CodedSet.IsInfiniteBinaryTree`, `CodedSet.IsPath` use these bounded predicates.

I read the definitions, the four `realize_*` lemmas and the proof of `satisfies_WKL` in the file. With
these definitions the formula and the semantic predicate are the same bounded statement in every
`L2`-structure, whatever `lt` is; no axiom of the model is needed, and the degenerate case the report
names (empty order relation) makes both sides degenerate together. So the statement, as the roadmap
writes it, is true for every model and needs no hypothesis. (I did not re-elaborate the file; it is on
main and its proof of this theorem is a `simp`/`dsimp` unfolding followed by a reordering of
conjuncts and quantifiers, which I followed by hand.)

**What the report describes.** The Tau Ceti pin of the roadmap repository (`cfcbe3f`) has no
`SecondOrderArithmetic/Coding` folder, so I read the library declarations at the merge commit
`8a5d9b5` named in the issue, as data:

- `TauCeti/SecondOrderArithmetic/Coding/Sequence/Basic.lean`: `SeqAt s i j := ∃ k m n, IsCanonBeta s k m n ∧
  BetaMem k m n (pair i j)`, `IsSeqCode`, `IsBinarySeqCode`, `IsSeqPrefix` likewise with unbounded
  `∃ k m n`, `∃ l₁ l₂`, `∀ i j`; `Coding/FiniteSet.lean`: `IsCanonBeta` with unbounded `∀ c' k' m' n'`.
- `Coding/Sequence/Formula.lean`: `realize_seqAtFormula`, `realize_isSeqCodeFormula`,
  `realize_isBinarySeqCodeFormula`, `realize_isSeqPrefixFormula` each take
  `(hB : M ⊨ basicAxioms) (hI : M ⊨ sigma0kInd 0)`.
- `Subsystems/WKL.lean` (the commit's patch): `satisfies_WKL (hB) (hI) : M ⊨ WKL ↔ M.ModelsWKL` and the
  hypothesis-free `models_WKL0_iff : M ⊨ WKL0 ↔ M ⊨ RCA0 ∧ M.ModelsWKL`.

The reporter's facts are accurate, and for the library's definitions the hypotheses are needed. Worked
by hand: take `N = ℕ` with the usual `0, 1, +, ·`, empty `lt`, and `sets = {{0}}`. Every bounded
existential in `WKL` is false, so the third tree clause fails and `M ⊨ WKL` holds vacuously. With the
library's unbounded predicates, `BetaMem` is always false (it contains `lt i k`), `IsCanonBeta c k m n`
reduces to `c = pair k (pair m n)`, so `0 = pair 0 (pair 0 0)` is a (binary) sequence code of every
length and a prefix of itself; `{0}` is an infinite binary tree, while `{0}` is not the graph of a total
function, so there is no path and `ModelsWKL` fails.

**Why this is not an error of the roadmap.** The hypothesis is missing only relative to a definition the
roadmap does not make. The roadmap's own §2.3 predicates in `Suggested.lean` are the bounded ones (the
README, §2.3, calls them `Σ⁰₀`-definable predicates and §2.6 asks for `Model.satisfies_WKL` over them),
and for those the unconditional statement is correct and proved. The library implemented §2.3 with
unbounded quantifiers, which agree with the bounded ones exactly in models of `basicAxioms` and `Σ⁰₀`
induction; the two extra hypotheses of the library's `satisfies_WKL` are the price of that
implementation choice, not a defect in the pinned statement. Had the library kept the pin's bounded
definitions, the pinned statement would have been provable verbatim. The consumers the README names
(`WKL₀ := RCA₀ ∪ {WKL}`, "every model of `WKL₀` satisfies `RCA₀` and `ModelsWKL`") are unaffected either
way, as the reporter also says.

Taken from the reporter and verified: the library definitions and lemma signatures quoted above. Not
taken on trust: the claim that the pinned statement "only works" for the pin's definitions is true but
is the roadmap's statement doing what it says, so it does not make the anchor wrong.

A person answering the issue may still wish to note in `STATUS.md` that the library's
`satisfies_WKL` carries `basicAxioms` and `Σ⁰₀` induction hypotheses because its §2.3 predicates are
unbounded; that is a record of a divergence in the implementation, not a correction of the roadmap.
