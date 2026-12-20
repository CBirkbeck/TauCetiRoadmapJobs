# Review of RiffleShufflesAndFiniteFieldPolynomials (pull request #6060 at 4610b53)

**Verdict:** accepted

**Summary.** An incremental re-review of the 99 lines changed since `ee30c80`. Accepted: no finding. The change renames the supplier of `standardize` and `descentSet` to WordAndPermutationStatistics §1.1 throughout, repoints the `*Needs:*` lines of 1.3 and 3.1 and the Layer 1 dependencies to it (the earlier review's first small correction), and takes in `main` (the status files and `core = true`); no statement changes. The supplier section exists at this head with both definitions, character for character the copies here; the file elaborates; the dependency and section checks are clean. There are three small corrections (one on the pull request's description, two carried in untouched text) and one format note, none blocking. One point is left to the human reviewers.

## C01 — The description says this roadmap gains only "citations of the new roadmaps", but two of its definitions change owner and one is restated

The last bullet of "Changes to existing roadmaps" lists this roadmap with three others under "citations of the new roadmaps". On `main`, 1.1 defines `standardize` and `descentSet`; at this head 1.1 takes both from WordAndPermutationStatistics §1.1 (a new supplier, with its own subsection in the supplier contracts), and `descentSet` in `Suggested.lean` is restated on words `Fin n → α` instead of permutations, with 1.1 and 1.2 now written with `descentSet ⇑w⁻¹`. A reader of the description alone does not learn that a roadmap on `main` now depends on one this pull request adds.

Text that would be right: "**RiffleShufflesAndFiniteFieldPolynomials**: `standardize` and `descentSet` are taken from WordAndPermutationStatistics §1.1 (a new supplier); the descent set is now that of a word, a permutation being read as `⇑u`; no statement changes."

## C02 — Untouched text: "Scope and ownership", "Not treated" (line 507): the pinned Tau Ceti has the Robinson–Schensted–Knuth correspondence

The parenthesis "no Robinson–Schensted–Knuth correspondence is available at the pins" is still there. `TauCeti.rsk` (`TauCeti/Combinatorics/Young/RSK.lean`) and `TauCeti.robinsonSchenstedKnuthEquiv` (`TauCeti/Combinatorics/Young/KnuthCorrespondence.lean`) exist at the pin. Drop the parenthesis, or say what is in fact not planned (the Schur-measure law of the shape). Carried from the two earlier reviews; this change does not touch the sentence.

## C03 — Untouched text: 1.2 and 1.3 and their Lean statements: the hypotheses `q ≥ 1` and `a, b ≥ 1` are not needed

Recomputed at this head: with Lean's truncated subtraction the formula of 1.2 holds at `q = 0` for every `n ≤ 4` (mass `0 = C(n − 1 − d, n)/0ⁿ` for `n ≥ 1`, and `1 = C(0, 0)/0⁰` for `n = 0`). The hypotheses would be dropped, or said to be kept for uniformity with Layer 4. Carried; unchanged text.

## N01 — Untouched text: Conventions (line 57) and 1.3 write multiplicative convolution as `∗`

Mathlib writes `∗ₘ` for `Measure.mconv` and `∗` for the additive `Measure.conv`; the Lean statement uses `∗ₘ`. Carried.

## Previous findings

- The previous report (of `ee30c80`) had no finding (no R-numbered remark).
- Its C01 — repaired: 1.3 and 3.1 now read "*Needs:* WordAndPermutationStatistics §1.1 (`standardize`)", and Layer 1's Dependencies open "Layer 1 uses WordAndPermutationStatistics §1.1 for the standardization and the descent set of a word".
- Its C02, C03 — not repaired (untouched text): C02 and C03 above.
- Its N01 — no longer applies: the supplier's two definitions now bind `{n : ℕ} {α : Type*} [LinearOrder α]` in their own signatures, so "copied verbatim" holds for the whole declarations. Its N02 — not repaired: N01 above.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| WordAndPermutationStatistics §1.1 `standardize`, as cited by the changed lines | `1 1 0`; all words `q ≤ 3`, `n ≤ 4` | `1 1 0 ↦ 1 2 0` (the supplier's Check); descent set `{1}` for the word and for its standardization; `descentSet ⇑(standardize i) = descentSet i` for every word | supplier's section states what 1.1, 1.3, 3.1 use | none |
| 1.2 Bayer–Diaconis with `#(descentSet ⇑w⁻¹)` (cited supplier definitions; statement unchanged) | all `q ≤ 3`, `n ≤ 4`, every `w`: 136 pairs; `q = 0`; `n = 0` | class size equals `C(q+n−1−d, n)` in all 136; `q = 2`, `n = 3`: counts `4,1,1,1,1,0` of 8; `q = 0`, `n = 0`: `1 = C(0,0)` | true, also at `q = 0` | C03 |
| Copies of `standardize`, `descentSet` in `Suggested.lean` against the supplier's file | the two declarations, line by line | signatures and bodies identical (`(Tuple.sort w)⁻¹`; `(range n).filter fun j ↦ ∃ h : j + 1 < n, w ⟨j + 1, h⟩ < w ⟨j, by omega⟩`) | verbatim | none |
| Record: README on `main` against the head | layers 1–4, items 1.1–4.2 | 4 layers, 9 items at both; the folder differs from `main` only in the 39 + 28 lines of the README and the Lean file | nothing removed or renumbered | none |

The rows for the untouched statements (1.1, 1.3, 2.1–4.2) stand as in the previous review, of `ee30c80`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.1 (and Conventions, Scope, supplier contracts) | WordAndPermutationStatistics §1.1 | yes, at this pull request's head (`### 1.1 Descent statistics of words`) | yes: defines `descentSet w` (zero-indexed, strict) and `standardize w` as the inverse of `Tuple.sort w` | a roadmap this pull request adds; its `*Needs:*` lines do not cite this roadmap, which it names as a downstream consumer only |
| 1.3 | WordAndPermutationStatistics §1.1 | yes | yes: `standardize` and its description by `Tuple.eq_sort_iff` | the route of 1.3 uses the definition only |
| 3.1 | WordAndPermutationStatistics §1.1 | yes | yes: `standardize` | — |
| 1.1 | SymmetricFunctions 5.1 | yes, on `main` and at this head | yes: `fundamentalQuasisymmetric` | unchanged citation |
| 3.1 | CombinatoricsOfWords 2.1 | yes, on `main` | yes: `IsLyndon` | unchanged citation on a reflowed line |

- Seeded sample: none of the nine targets' statements or locators lies in a changed passage (the changes are the supplier's name on lines of 1.1, 1.3, 3.1); the locators stand as verified at the earlier heads. Source locators newly checked: 0.
- Library declarations opened at the pin: `TauCeti.rsk`, `TauCeti.robinsonSchenstedKnuthEquiv` (files above); `Equiv.Perm.descentCount` (`TauCeti/Combinatorics/Enumerative/Eulerian.lean`). The pinned Tau Ceti has no `standardize` and no `riffleShuffle`, so no item of this README is realised at the pin.
- Cross-roadmap citations resolved: 5 (table above). No name of the form "PermutationStatistics" without "WordAnd" remains in the folder.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Section check: `sections: 0 finding(s) against 04537b094da9 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration of `Suggested.lean`: no error; nine `sorry` warnings and nothing else. No declaration added, removed or restated since `ee30c80` (docstrings only), so the signatures and the one-tactic probe of the previous review stand.
- `metadata.toml`: `topic = "math.CO"`, `core = true`; correct for a combinatorics roadmap.
- Outside the listed roadmap folders the pull request adds one file, `goals/fingerprint-changes/EnumerativeCombinatorics.toml`; its entry for this roadmap is `editorial` with the note that the two definitions are taken from a supplier unchanged, which agrees with the diff (no statement to prove changes).

Overlap check: read CombinatoricsOfWords, RandomWalksOnFiniteGroups, PerfectSamplingAndMixingTimes (main), FactorizationStatisticsOfRandomPolynomials (open head) and WordAndPermutationStatistics (this pull request); standardization and the descent set of a word: owner WordAndPermutationStatistics §1.1, cited here; riffle shuffles, the Gessel–Reutenauer bijection and `I_q(d) = L(q, d)`: owner this roadmap; nothing else shared.

Source independence: changed passages only: 5 passages (the two Conventions items, the opening of 1.1, the Layer 1 Dependencies sentence, the supplier-contract entry) compared with 2 sources (Stanley2001 §2, Fulman1998 §1), none shared; largest share Fulman1998, 8 of 20 locators, unchanged; the arrangement was not compared, since the change adds, removes and reorders no layer.

Research link: Layer 3 is the theorem of Diaconis, McGrath and Pitman (1995) through the bijection of Gessel and Reutenauer (1993); Layer 1 is the Bayer–Diaconis (1992) law in the form of Stanley (2001), Theorem 2.1; Fulman (2000, 2001) extends it to shuffles with cuts. Rests on the README's sources, of which Stanley2001 and Fulman1998 were read.

Scope: mainstream mathematics — the revision adds no section, target or source. Headlines: Bayer–Diaconis (Ann. Appl. Probab. 2, 1992), Gessel–Reutenauer (JCTA 64, 1993), Diaconis–McGrath–Pitman (Combinatorica 15, 1995), Stanley (Ann. Comb. 5, 2001); venues as the references give them, not confirmed at the publishers (the arXiv records carry no journal reference).

## Not verifiable

- The journal venues of the sources were not confirmed from the publishers' pages; the arXiv records of Stanley2001 and Fulman1998 were opened and give no journal reference.
- The supplier's source for the two definitions (Stanley, *Enumerative Combinatorics* 1, §1.4 and §1.7) was not opened: this folder cites the supplier's section and uses the definitions only.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside its roadmap folders flagged the file under `goals/fingerprint-changes/`, which the repository's own rules require of any pull request that changes a section of a roadmap on `main`.

## Source issues

- none

## For the human reviewers

- Supplier in the same pull request: this revision of a roadmap on `main` takes `standardize` and `descentSet` from WordAndPermutationStatistics §1.1, a roadmap the same pull request adds; the two reach `main` together or not at all.
