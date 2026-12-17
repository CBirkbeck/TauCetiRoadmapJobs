# Review of EigenvalueAndSingularValueInequalities (pull request #7026 at 4bedce6)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 273 changed lines since `3102341`. The change removes from `Suggested.lean` the twenty-one theorems and three local definitions that the pinned Tau Ceti realises, and states 7.2 on Tau Ceti's `SimpleGraph.IsChordal`. Each removed statement was compared with the Tau Ceti declaration its README item names, and each is the same statement or a more general one. The changed statements were recomputed, the file elaborates with `sorry` as its only warning, and no README layer or item is removed. There is no finding and no small correction; there are two format notes, neither blocking. The cited books could not be read, which is left to the human reviewers.

## N01 — The first sentence about `Suggested.lean` still says the file states every headline that carries a Lean name

README lines 41–43 and the docstring of `Suggested.lean` (lines 22–25) say the file states "the headlines … that carry a Lean name". Twenty headlines that carry a Lean name (a short form of the Tau Ceti name) are no longer stated, as the sentence added at README lines 46–47 and docstring lines 45–48 explains. The wording "the headlines below that carry a Lean name and no *In Tau Ceti* line" would make the first sentence exact on its own.

## N02 — `#check @IsStarNormal` (`Suggested.lean`, line 246) pins a declaration that nothing now uses

3.5 is no longer restated, and the supplier line that named `IsStarNormal` was reworded, so neither a statement of the file nor the README uses it. The line could be dropped.

## Previous findings

The previous review of this folder (at the head of the part pull request whose repairs this one carries) had no finding. It had three small corrections:

- C01 (the description did not say that `Suggested.lean` loses declarations): repaired in this pull request's text, whose row for this folder reads "`Suggested.lean` uses Tau Ceti's definitions and drops restatements of proved results".
- C02 (nine Layer 3 and 4 theorems that Tau Ceti proves were still restated, and two README names differed from the library's): repaired. The nine are gone ("None of them is stated below."), and 4.1 and 4.2 now read `sum_comp_singularValues_add_le` and `norm_det_le_norm_det_of_two_smul_eq`, the names on their *In Tau Ceti* lines.
- C03 (a local copy of chordality): repaired. 7.2 reads `G.IsChordal ↔ …`, and `TauCeti.Combinatorics.SimpleGraph.Chordal.Basic` is imported.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| 7.2 Grone–Johnson–Sá–Wolkowicz, now on `SimpleGraph.IsChordal` | `cycleGraph 4` with diagonal 1, edges `0.9, 0.9, 0.9, -0.9`; `⊤` on `Fin 3`; empty `V` | edge minors `1 - 0.81 = 0.19 > 0`, no PD completion on a 401² grid of `(x, y)`; `⊤`: `B = A`; empty: both sides true | holds both ways | none |
| 7.1: Tau Ceti's `IsChordal` has PerfectAndChordalGraphs' definition | Tau Ceti `Combinatorics/SimpleGraph/Chordal/Basic.lean`; that roadmap's `Suggested.lean`, 1.1 | both `∀ n, 4 ≤ n → ¬ cycleGraph n ⊴ G` (`⊴` is `IsIndContained`) | identical | none |
| 5.4 Yamamoto on `T.eigenvalueModuli` | `diag(1, -2)`; `[[0,1],[0,0]]`; `i = 2 ≥ dim` | `sᵢ(Tᵐ)^(1/m) = (2, 1)` = moduli `(2, 1)`; `Tᵐ = 0` for `m ≥ 2`, limit `0` = `0`; `0^(1/m) = 0` = padding `0` | holds | none |
| 5.3 Lidskii for positive products on `.eigenvalueModuli` | `A = diag(2,1)`, `B = diag(1,3)`; `A` = projection on `e₁`, `B = [[1,1],[1,1]]/2` | moduli `(3,2)` vs `(6,1)`: `3 ≤ 6`, `6 = 6`; `AB` eigenvalues `1/2, 0` vs `(1,0)`: `1/2 ≤ 1`, `0 = 0` | holds | none |
| Sanity check on `TauCeti.IsWeaklyLogMajorizedBy` | `x = (1, 1/2)`, `y = (5/4, 1/4)`; Tau Ceti's five fields | `k = 1`: `1 ≤ 5/4`; `k = 2`: `1/2 > 5/16`; prefix sums `1 ≤ 5/4`, `3/2 ≤ 3/2` | negation true | none |
| Sanity check on `LinearMap.eigenvalueModuli` | `diag(1, -2)` on `ℂ²`; Tau Ceti body `sort (· ≥ ·)` of root norms | roots `{1, -2}`, sorted norms `[2, 1]`; by real part `[1, 2]` | true | none |
| 4.1 Rotfel'd, renamed `sum_comp_singularValues_add_le` | `f = √t`, `A = I`, `B = -I` on `ℂ¹`; `f ≡ 1`; `f = -t` | `0 ≤ 2`; Tau Ceti drops `f 0 = 0`: `n ≤ 2n`; README example `0 > -2n` | name matches; Tau Ceti stronger | none |
| 4.2 Ostrowski–Taussky, renamed `norm_det_le_norm_det_of_two_smul_eq` | `A = [[1,1],[-1,1]]`; `A = [[1,2],[0,1]]` | `H = I`: `1 ≤ 2`; `H = [[1,1],[1,1]]` PSD: `0 ≤ 1`; for PSD `H`, `‖det H‖ = re det H` | name matches; same statement | none |
| Lidskii and Lidskii–Mirsky (3.2, 3.3), untouched headlines | `T = diag(1,0)`, `S = diag(0,1)` | `λ(T+S) - λ(T) = (0,1)`, a permutation of `(1,0)`; `Φ(0,0) ≤ Φ(1,1) ≤ Φ(1,-1) = Φ(1,1)` | holds | none |
| Docstring: twenty headlines and the nilpotent check proved, none stated | the 23 README items with *In Tau Ceti* lines | 2 definitions + 21 theorems; Rotfel'd–Thompson has no Lean name, so 20; plus the nilpotent check; 13 `sorry` theorems are 10 open headlines and 3 checks | counts right | N01 |
| Nine dropped Layer 3–4 statements against Tau Ceti | flag lemma, Wielandt, normal Hoffman–Wielandt, Fan–Hoffman, unitary comparison, Thompson, Rotfel'd, Ky Fan real part, Ostrowski–Taussky | six identical; flag lemma without finite dimension, Ky Fan over `RCLike 𝕜`, Rotfel'd without `f 0 = 0` | all realised | none |
| Twelve dropped Layer 1, 2, 5, 6 statements and two definitions | Tau Ceti `LogMajorization`, `EigenvalueModuli`, `Triangularization`, `Compression`, `ExteriorPower/SingularValues`, `WeylMajorant`, `SingularValues/HermitianPart`, `Oppenheim` | identical, or more general: Schur over any field, Thompson's product with `A : F → E`, `B : E → F` | all realised | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.1 (changed sentence) | PerfectAndChordalGraphs §§1.1, 1.3, 1.4 | yes, on main | yes: the chordality definition, Dirac's two nonadjacent simplicial vertices for `[Finite V]`, `G ≠ ⊤`, and perfect elimination orderings | the same definition as Tau Ceti's `SimpleGraph.IsChordal` |
| Exact supplier contracts, From other roadmaps (changed bullet) | PerfectAndChordalGraphs §§1.1, 1.3, 1.4 | yes, on main | yes, as above | none |

- Library declarations opened at the pin (Tau Ceti `f98bd9c`): all 25 names on *In Tau Ceti* lines resolve. 18 were checked with `#check` in a probe file that imports `Suggested.lean`, and 7 by reading the namespaces of their files. `SimpleGraph.IsChordal` was read with `#print`.
- Source locators checked against a text: 0. The change alters no locator.
- Cross-roadmap citations resolved: 2, both of PerfectAndChordalGraphs §§1.1, 1.3, 1.4 on main.
- Record against the merge base: 7 layers at both ends, 0 headings removed, no README item removed. 24 Lean declarations removed and 0 added. Nothing changes outside the ten folders the pull request owns.
- Automatic checks: all passed, with one note on the bare `import Mathlib`, which is not raised. Elaboration of `Suggested.lean`: exit 0, 13 `sorry` warnings and nothing else. `#check @` of the 15 declarations matches the README. `IsPartiallyPosDef` and `IsPatternCompletion` do not carry `[Fintype V] [DecidableEq V]`, which their bodies do not use (untouched).
- Dependency check: `depcheck: 41 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Pull-request text: the row for this folder agrees with the diff. The claim that `Suggested.lean` equals the one at the head of the part pull request holds: the file is identical, and the README differs only by one Downstream-consumers line that main gained since.
- The two other open pull requests that change this folder merge cleanly with this head. The part pull request conflicts only in FactorRigidity and ReductiveGroups. No id is dropped or cited from an open revision.

Downstream use: 7.2 (Grone–Johnson–Sá–Wolkowicz), 6 clauses: finite vertex type → `[Fintype V] [DecidableEq V]`; pattern → `SimpleGraph V`; chordal → Tau Ceti `SimpleGraph.IsChordal`; partial positive definiteness → `IsPartiallyPosDef` (this file); completion → `IsPatternCompletion` (this file); positive definite → Mathlib `Matrix.PosDef`.

Overlap check: read OperatorTheory/Majorization, MeansMajorizationAndDiscreteInequalities, OperatorMonotoneFunctionsAndMatrixMeans. None of them mentions chordality, log-majorization or any of the 21 realised items, and the change adds no object. Chordality is owned by PerfectAndChordalGraphs §1.1 and realised as Tau Ceti's `SimpleGraph.IsChordal`. Nothing is shared.

Source independence: changed passages only. Five changed prose passages (README lines 46–47, the 7.1 sentence, two supplier-contract lines, the docstring paragraphs) describe the libraries and cite or paraphrase no source, so 0 passages were compared with 0 sources. Largest share: Bhatia 1997, 36 of 92 mentions of a source by name. Contents were not compared: no layer is added, removed or reordered, and the text could not be read.

Research link: by the README, 2.4 and 5.2 are inputs to the Oseledets theorem in SubadditiveAndMultiplicativeErgodicTheorems, 1.1 and 3.3 feed TraceInequalitiesAndQuantumEntropy, and Layer 7 is the Grone–Johnson–Sá–Wolkowicz completion theorem (Bakonyi–Woerdeman 2011, Thm 2.2.4). This rests on the README only.

Scope: mainstream mathematics — the change adds no section, target or source. The headlines rest on Springer monographs (Bhatia, GTM 169, 1997; Marshall–Olkin–Arnold, 2011; both verified by their Springer DOIs) and on Cambridge (Horn–Johnson 1985, 1991) and Princeton (Bakonyi–Woerdeman 2011) books, the last two venues as the README gives them.

## Not verifiable

- The seeded sample (1.1, 2.2, 2.4, 3.1, 3.2, 3.3, 3.5, 4.1, 4.2, 5.1, 5.2, 5.4, 6.1, 6.2, 7.2) falls on locators the change does not alter. Bhatia 1997 and Marshall–Olkin–Arnold 2011 are settled as paywalled, cited by locator only. Horn–Johnson 1985 and 1991 and Bakonyi–Woerdeman 2011 are publisher editions with no recorded text, and no fetch was made because this review edits no manifest.
- The description's rows for the nine other folders were not checked here.

## Source issues

- none

## For the human reviewers

- **Not tested.** Bhatia 1997 has the largest share of the source citations (36 of 92 mentions by name). Neither it nor the four other books was read, so wording and arrangement were not compared with them. This change adds no sourced text.
