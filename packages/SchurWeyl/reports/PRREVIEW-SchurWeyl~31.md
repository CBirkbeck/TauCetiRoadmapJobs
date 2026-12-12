# Review of SchurWeyl (pull request #5317 at 9a0f7e4)
Folder: `TauCetiRoadmap/RepresentationTheory/SchurWeyl/`
**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 111 lines changed since `3b74168`, together with the title and description as they now stand. The one small correction of the previous review is repaired: §§7.1–7.2 keep their statements in words and name the pinned Tau Ceti carriers and the pinned finite rule on *In Tau Ceti:* lines, `Suggested.lean` drops its own copies and the `sorry` restatement, and `littlewoodRichardson` now counts with `TauCeti.LRTableau` as §7.10 does. No finding, no small correction and no format note. One point of testing is left for the human reviewers.

## Previous findings

- none: the previous report (of `3b74168`) had no finding. Its small correction C01 is repaired: "*In Tau Ceti:* `TauCeti.SkewSemistandardYoungTableau.readingWord`, `List.IsLatticeWord`, `TauCeti.LRTableau`, `TauCeti.diagramSchurPoly_mul_diagramSchurPoly_eq_sum_natCard_lrTableau`" (§7.2), and `c^κ_(μ,ν)` is one count throughout Layer 7.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| `littlewoodRichardson`, coefficient `Nat.card (TauCeti.LRTableau μ κ ν)` with `ℕ`-scalar action | `μ = ν = (1)`; one variable; `σ` empty with `n = m = 0` and `n = m = 1`; zero ring | `κ = (2)`, `(1,1)`: one skew cell holding `0`, count `1` each, `s₁² = s₂ + s₁₁`; one variable: `x·x = x² + 0`; `1·1 = 1 • 1`; `0 = 0`; `0 = 0` | holds |
| Argument order in `littlewoodRichardson` | pinned `abbrev LRTableau (inner outer μ)`; pinned rule has `LRTableau lam (ofPartition ν) μ` for `s_lam s_μ` | Lean: inner `μ`, outer `κ`, content `ν`; pinned rule at `lam := μ`, `μ := ν`: the same triple | agrees with §7.2 and §7.10 |
| `ℕ`-action against the former cast to `R` | `c • p` and `(c : R) • p` in `MvPolynomial σ R` | both are `p` added `c` times; over `𝔽₂` with `c = 2` both `0` | same statement as at `3b74168` |
| §7.1 skew tableaux against `TauCeti.SkewSemistandardYoungTableau` | fields of the pinned structure; shape `(2)/(1)`; `inner ≰ outer` | pinned: zero on `inner` and off `outer`, rows weak, columns strict on skew cells, carries `inner ≤ outer`; README: the same three conditions for `inner ≤ outer`; one cell, any entry; no tableau | same object |
| §7.1 bullet, content on straight shapes | pinned `content_botEquiv`; `μ = (2)`, entries `0 1` | `SemistandardYoungTableau.content (botEquiv μ T) = T.content`; both sides `{0 ↦ 1, 1 ↦ 1}` | the bullet is the pinned theorem |
| §7.2 reading word and ballot condition against the pin | `readingWord`, `List.IsLatticeWord`; word `0 1 0` and `1 0` | rows `range (colLen 0)` from the top, each reversed; every prefix `p` has `count (i+1) ≤ count i`; `0 1 0` passes, `1 0` fails at prefix `1` | agrees with the prose |
| §7.2 diagram-indexed rule against the pin | pinned theorem's statement | `diagramSchurPoly N R lam * diagramSchurPoly N R μ = ∑ ν ⊢ |lam|+|μ|, Nat.card (LRTableau lam ν μ) • …` over `CommSemiring` | the prose bullet is that theorem |
| `littlewoodRichardson` as a target | `simp`; `exact?` | `simp` leaves the goal (scalars rewritten to a product); `exact?` finds no library lemma; the route needs `schurPoly_eq_rename` and a reindexing of the sum | not padding |
| Module docstring, new "not restated" paragraph | the five names at the pin | all declared: `Combinatorics/Young/SkewTableau.lean`, `Combinatorics/Young/RobinsonSchensted.lean`, `Combinatorics/Young/LittlewoodRichardson/Basic.lean`, `RingTheory/MvPolynomial/Symmetric/Schur/LittlewoodRichardson.lean` | true |

Rows for the untouched statements stand as in the previous review, of `3b74168`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §7.1 | Tau Ceti `SkewSemistandardYoungTableau`, `.content`, `.content_botEquiv` | yes, at the pin | yes | no other roadmap cited |
| §7.2 | SchurWeyl §7.1; Tau Ceti `readingWord`, `List.IsLatticeWord`, `LRTableau`, the pinned rule | yes | yes | internal and library only |
| §§8.1, 8.3, Layer 8 Dependencies, consumer and contract lines | ClassicalGroups §2.2 | yes, on `main`: "2.2 Young symmetrizers and the Schur functor" in its Layer 2 | yes | the change from "Layer 2" came with the merge of `main`; ClassicalGroups is not changed by this pull request |

- Source locators checked: none; the changed passages add or alter no locator. The seeded target 7.1 is changed in its names only; its locators are untouched (below).
- Library declarations opened at the pin (9): the seven named on the two *In Tau Ceti:* lines, with `SkewSemistandardYoungTableau.botEquiv` and `TauCeti.schurPoly_eq_rename`.
- Cross-roadmap citations resolved: TensorProductCombinatorics at this head cites SchurWeyl §§7.1, 7.2, 7.5, 7.11 by section and none of the removed Lean names; no README or `Suggested.lean` in the repository names `skewCells`, `skewReadingCells`, `IsBallotWord`, `skewContent`, `lrCoefficient` or `diagramLittlewoodRichardson`.
- Record against the merge base: 0 layers removed or retitled, 0 headings removed; §§7.1–7.2 keep every statement, with prose in place of the eight names that left `Suggested.lean`.
- Elaboration of `Suggested.lean`: 51 `sorry` warnings, no error, no `set_option`, no `lemma`. Elaborated type of `littlewoodRichardson` compared with §7.2: `σ` with `Fintype`, `R` with `CommSemiring`, `μ ⊢ n`, `ν ⊢ m`, sum over `κ ⊢ n + m`; all binders explicit, none lost. No other declaration changed.
- Dependency check: `depcheck: 37 roadmaps, 165 edges, 0 problem(s)`; no UPWARD or CYCLE line. Automatic checks: every check passed. No file changed outside the folders the pull request owns.
- Pull request text against the head: the note on SchurWeyl's `Suggested.lean` lists the seven carriers and `diagramLittlewoodRichardson` that leave the file (8 removed, `stableLittlewoodRichardson` added), the restated `littlewoodRichardson`, and the *In Tau Ceti:* lines of §§7.1–7.2; "What this does" names the record of §§7.1–7.2; the shared-folder paragraph states the order with #3027. All as the head has them.

Overlap check: read SymmetricFunctions, ClassicalGroups, ModularSchurWeyl (on `main`); nothing shared: the change moves no ownership, and the skew and Littlewood–Richardson tableaux stay SchurWeyl §§7.1–7.2's items, now realised by Tau Ceti. The open pull requests listed as closest were not given as checkouts, so ownership against them was not checked. #3027 also changes this README and the two heads conflict; the description states that whichever merges second is rebased onto the first.

Source independence: changed passages only; 5 passages compared (the opening sentences of §7.1 and of §7.2, the two *In Tau Ceti:* lines, the docstring of `littlewoodRichardson`, the new docstring paragraph) with 0 sources: they reword the roadmap's own text and cite no source. The largest share of the README's locators is Procesi (1976, 1984), uncertified and not read. The diff adds, removes and reorders no layer, so the arrangement was not compared.

Research link: §§7.10–7.11 are the Littlewood–Richardson rule in `Λ` and Schützenberger's evacuation under RSK (Fulton 1997; Macdonald I.9; Stanley EC2 A1). TensorProductCombinatorics uses them for Grassmannian structure constants and its crystal involution (Henriques–Kamnitzer). Layer 10 states the Procesi–Razmyslov, Donkin and Zubkov matrix-invariant theorems. Rests on the README's references and consumer list.

## Not verifiable

- §7.1's locators (Fulton, *Young Tableaux*, §§1.1–1.2, 2.1, 3.1–3.2, Appendix A.1; Haiman's notes, lectures 33–36): the book is not among the readable texts; the change leaves these locators as they were.
- The other seeded targets (4.2, 5.1, 7.4, 7.7, 9.1, 9.3, 9.7, 9.8, 10.2, 10.4, 10.5, 10.7, 10.8, 10.12) lie in text the change neither touches nor affects, so their locators were not re-read in this incremental round.
- Procesi 1976, Procesi 1984 and Domokos–Kuzmin–Zubkov 2002 are uncertified (paywalled), so they were not read.

Automatic checks set aside as false positives: the supplier gap reported as inherited from `main`. The `gap:` token in §10.10 and in the consumer list names a gap that NonabelianLevelStructures declares against LanglandsParameterStacks and that §10.10 meets; this roadmap declares no gap.

## Source issues

- none

## For the human reviewers

- Not tested: Procesi (1976, 1984) has the largest share of the README's locators but is uncertified and was not read. The changed passages cite no source, so their comparison did not need it.
