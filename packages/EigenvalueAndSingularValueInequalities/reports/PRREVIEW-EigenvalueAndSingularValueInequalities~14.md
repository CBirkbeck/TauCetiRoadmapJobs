# Review of EigenvalueAndSingularValueInequalities (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 273 changed lines since `3102341`. The change removes from `Suggested.lean` the twenty-one theorems and three local definitions that the pinned Tau Ceti realises, states 7.2 on Tau Ceti's `SimpleGraph.IsChordal`, and renames two README items to the library's names. Each changed statement was recomputed on instances, a sample of the removed statements was set beside the Tau Ceti declarations the README names, the file elaborates with `sorry` as its only warning, and no README layer or item is removed. There is no finding and no small correction; two format notes remain from the previous round, neither blocking. The cited books could not be read, which is left to the human reviewers.

## N01 — The first sentence about `Suggested.lean` still says the file states every headline that carries a Lean name

In the Summary (README lines 41–43) and in the docstring of `Suggested.lean` (lines 22–25) the file is said to state "the headlines … that carry a Lean name". Twenty headlines with a Lean name are no longer stated, as the sentence added at README lines 46–47 and the docstring's last paragraph explain. "The headlines below that carry a Lean name and no *In Tau Ceti* line" would make the first sentence exact on its own.

## N02 — `#check @IsStarNormal` (`Suggested.lean`, line 246) pins a declaration that nothing in the file or the README's supplier list now uses

3.5 is no longer restated and the supplier line that named `IsStarNormal` was reworded, so the line could be dropped.

## Previous findings

The previous review read this same head and had no finding and no small correction. Its two format notes (the wording of the first sentence about `Suggested.lean`, and the `#check @IsStarNormal` line) are unchanged in the text and are repeated above as N01 and N02.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 7.2 Grone–Johnson–Sá–Wolkowicz, now on `SimpleGraph.IsChordal` | `cycleGraph 4`, diagonal 1, edges `0.9, 0.9, 0.9, -0.9`; empty `V`; clique meeting an induced cycle | minor `{0,1,2}` forces `x ∈ (0.62, 1)`, minor `{0,2,3}` forces `x ∈ (-1, -0.62)`: disjoint; empty: both sides true; block `diag([[1,c],[c,1]], I)` positive definite | holds both ways | none |
| 7.1: Tau Ceti's `IsChordal` has PerfectAndChordalGraphs' definition | Tau Ceti `Combinatorics/SimpleGraph/Chordal/Basic.lean`; that roadmap's `Suggested.lean` | both `∀ n, 4 ≤ n → ¬ cycleGraph n ⊴ G`, with `⊴` the notation for `IsIndContained` | identical | none |
| 5.4 Yamamoto on `T.eigenvalueModuli` | `diag(1, -2)`; `[[0,1],[0,0]]`; `i ≥ dim` | `s(Tᵐ)^(1/m) = (2, 1)` = moduli `(2, 1)`; `Tᵐ = 0` for `m ≥ 2`: `0 = 0`; `0^(1/m) = 0` = padding `0` | holds | none |
| 5.3 Lidskii for positive products on `.eigenvalueModuli` | `A = diag(2,1)`, `B = diag(1,3)`; `n = 0`; `k > n` | moduli of `AB`: `(3,2)`; `λ↓(A)λ↓(B) = (6,1)`: `3 ≤ 6`, `6 = 6`; `n = 0`: `1 = 1`; `k > n`: `0 ≤` full product | holds | none |
| Sanity check on `TauCeti.IsWeaklyLogMajorizedBy` | `x = (1, 1/2)`, `y = (5/4, 1/4)`; Tau Ceti's five fields | `k = 2`: `1/2 > 5/16`; prefix sums `1 ≤ 5/4`, `3/2 ≤ 3/2` | negation true | none |
| Sanity check on `LinearMap.eigenvalueModuli` | `diag(1, -2)` on `ℂ²`; Tau Ceti body `sort (· ≥ ·)` of root norms, `getD i 0` | norms `{1, 2}` sorted `[2, 1]`; by real part `[1, 2]` | true | none |
| 4.1 Rotfel'd, renamed `sum_comp_singularValues_add_le` | `f = √t`, `A = I`, `B = -I` on `ℂ¹`; `f ≡ 1`; `f = -t` | `0 ≤ 2`; Tau Ceti has no `f 0 = 0`: `n ≤ 2n`; README example `0 > -2n` | name matches; Tau Ceti's is stronger | none |
| 4.2 Ostrowski–Taussky, renamed `norm_det_le_norm_det_of_two_smul_eq` | `A = [[1,1],[-1,1]]`; `A = [[1,2],[0,1]]` | `H = I`: `1 ≤ 2`; `H = [[1,1],[1,1]]`: `0 ≤ 1`; for semidefinite `H`, `‖det H‖ = det H` | name matches; same statement | none |
| Docstring: twenty headlines and the nilpotent check proved, none stated | the 23 README items with *In Tau Ceti* lines; the 24 removed declarations | 2 definitions + 21 theorems, one (Rotfel'd–Thompson) without a Lean name: 20; removed: 3 definitions, 20 headlines, 1 check; 13 `sorry` left: 10 headlines, 3 checks | counts right | N01 |
| Removed statements against Tau Ceti (sample of 12) | log-majorization structure and `mul`, eigenvalue moduli, Schur invariant form, Wielandt, normal Hoffman–Wielandt, Rotfel'd, Ky Fan real part, Ostrowski–Taussky, Thompson's product, Oppenheim, chordality | fields and bodies identical; more general: moduli on any `ℂ`-module, Schur over a field `K`, Ky Fan over `RCLike 𝕜`, Thompson with `A : F → E`, `B : E → F` | all realised | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 (changed sentence) | PerfectAndChordalGraphs §§1.1, 1.3, 1.4 | yes, on main | yes: the chordality definition; two nonadjacent simplicial vertices for `[Finite V]`, `G ≠ ⊤`; perfect elimination orderings for `[Finite V]` | the definition is the one of Tau Ceti's `SimpleGraph.IsChordal` |
| Exact supplier contracts, From other roadmaps (changed bullet) | PerfectAndChordalGraphs §§1.1, 1.3, 1.4 | yes, on main | yes, as above | none |

- Library declarations opened at the pin (Tau Ceti `f98bd9c`): the 25 names on *In Tau Ceti* lines, each found in its file by name and namespace; 12 statements read in full against the removed restatements; `SimpleGraph.IsChordal` read in `Combinatorics/SimpleGraph/Chordal/Basic.lean`.
- The ten remaining headlines (Lidskii's majorization, Lidskii–Mirsky, converse interlacing, Yamamoto, positive products, Gelfand–Naimark, Horn's converse, Hadamard singular values, 7.2, 7.3) were searched for in the pinned Tau Ceti by subject: none is there.
- Source locators checked against a text: 0. The change alters no locator.
- Cross-roadmap citations resolved: 2, both of PerfectAndChordalGraphs §§1.1, 1.3, 1.4 on main.
- Record against the merge base: 7 layers at both ends, 0 headings removed, no README item removed; 24 Lean declarations removed, 0 added. Nothing changes outside the ten folders the pull request owns.
- Automatic checks: all passed, with one note on the bare `import Mathlib`, not raised. Elaboration of `Suggested.lean`: exit 0, 13 `sorry` warnings and nothing else. The elaborated types match the README; `IsPartiallyPosDef` and `IsPatternCompletion` do not carry `[Fintype V] [DecidableEq V]`, which their bodies do not use (untouched).
- Dependency check: `depcheck: 39 roadmaps, 127 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull-request text: the row for this folder agrees with the diff, and `Suggested.lean` is identical to the one at the head of the part pull request, as the description says. The two other open pull requests that change this folder merge cleanly with this head; the part pull request conflicts only in other folders. No id is dropped or cited from an open revision.

Downstream use: 7.2 (Grone–Johnson–Sá–Wolkowicz), 6 clauses: finite vertex type → `[Fintype V] [DecidableEq V]`; pattern → Mathlib `SimpleGraph V`; chordal → Tau Ceti `SimpleGraph.IsChordal`; partial positive definiteness → `IsPartiallyPosDef` (this file); completion → `IsPatternCompletion` (this file); positive definite → Mathlib `Matrix.PosDef`.

Overlap check: read OperatorTheory/Majorization, MeansMajorizationAndDiscreteInequalities, OperatorMonotoneFunctionsAndMatrixMeans; nothing shared. The change adds no object; chordality is owned by PerfectAndChordalGraphs §1.1 and realised as Tau Ceti's `SimpleGraph.IsChordal`. Outside this roadmap, weak log-majorization, eigenvalue moduli and positive definite completions are named only by consumers on main (TraceInequalitiesAndQuantumEntropy, MatrixFactorizationsAndSparseElimination).

Source independence: changed passages only. The five changed prose passages (README lines 46–47, the 7.1 sentence, two supplier-contract lines, the docstring paragraphs) describe the libraries and cite or paraphrase no source, so 0 passages were compared with 0 sources. Largest share: Bhatia 1997, 32 of 83 citations by name in the layers. Contents were not compared: no layer is added, removed or reordered, and the text could not be read.

Research link: by the README, 2.4 and 5.2 are inputs to the Oseledets theorem in SubadditiveAndMultiplicativeErgodicTheorems, 1.1 and 3.3 feed TraceInequalitiesAndQuantumEntropy, and Layer 7 is the Grone–Johnson–Sá–Wolkowicz completion theorem (Bakonyi–Woerdeman 2011, Thm 2.2.4). This rests on the README only.

Scope: mainstream mathematics — the change adds no section, target or source. The headlines rest on Springer monographs (Bhatia, GTM 169, 1997; Marshall–Olkin–Arnold, 2011; both verified by their Springer DOIs) and on Cambridge (Horn–Johnson 1985, 1991) and Princeton (Bakonyi–Woerdeman 2011) books, the last two venues as the README gives them.

## Not verifiable

- The seeded sample (1.1, 2.1, 2.2, 3.1, 3.2, 3.4, 4.1, 5.2, 5.3, 5.4, 5.5, 6.1, 7.1, 7.2, 7.3) falls on locators the change does not alter. Bhatia 1997 and Marshall–Olkin–Arnold 2011 are settled as paywalled and cited by locator only. Horn–Johnson 1985 and 1991 and Bakonyi–Woerdeman 2011 are publisher editions with no recorded text, and no fetch was made because this review edits no manifest. The statements of the sample that the change touches were checked by computation instead (the table above).
- The description's rows for the nine other folders were not checked here.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bhatia 1997 has the largest share of the source citations (32 of 83 by name in the layers). Neither it nor the four other books was read, so wording and arrangement were not compared with them. This change adds no sourced text.
