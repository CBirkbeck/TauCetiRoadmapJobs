# Review of MobiusFunctionsOfLattices (pull request #10647 at 1ca1608)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `ea3a862`. The change adds one `*In Tau Ceti:*` line to 5.1; the declaration it names was opened at the pinned Tau Ceti and does prove the theorem of 5.1 as stated, so the statement, its Checks and the `editorial` classification stand, and there is no finding. Three small corrections (the line's commit and line number, the restatement of 5.1 left in `Suggested.lean`, the note of the fingerprint record), one carried remark on untouched text, and one format note; none blocks. Nothing new is left for a human beyond the unread Rota locators.

## C01 — The new line of 5.1 locates the declaration by a commit and a line number that the pinned Tau Ceti does not have

A reader who opens `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean` at the pin finds `IncidenceAlgebra.mu_eq_zero_of_forall_covBy_le` at line 370, not 430 (README line 368); line 430 belongs to a later commit of that file, of which the pin is an ancestor, and it will move again with the next change to the file. An `*In Tau Ceti:*` line states a fact at the pin, by name. The name and the file are right and suffice: `` *In Tau Ceti:* `IncidenceAlgebra.mu_eq_zero_of_forall_covBy_le` (`TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean`). `` Drop "Tau Ceti `main` commit …, line 430".

## C02 — `Suggested.lean` still states 5.1 with `sorry`, although the README now records that the library proves it

With the new line the README says 5.1 is done, while the acceptance file keeps it as an open target (`mu_eq_zero_of_forall_covBy_le`, `Suggested.lean` line 95), so it asks an implementer for nothing. Checked on a scratch copy: with `import TauCeti.Combinatorics.Enumerative.IncidenceAlgebra`, the term `IncidenceAlgebra.mu_eq_zero_of_forall_covBy_le hsu hut hu` closes it. The smallest repair is to take that one declaration (and the `section Atoms` wrapper, if nothing else uses it) out of `Suggested.lean`; the README's 5.1 keeps its statement, route and Checks as the record.

## C03 — The note of the fingerprint record describes a text the head does not have

The note in `goals/fingerprint-changes/MobiusFunctionsOfLattices-in-tauceti-5-1.toml` reads "Name the declarations … that prove the indicated parts of 5.1, and state what is not covered". The head names one declaration, for the whole theorem of the section, and the README states nothing as not covered (that list is only in the pull request's description). A note that would be right: "Name the Tau Ceti declaration that proves the theorem of 5.1. The mathematical statement is unchanged." The kind `editorial` is right.

## C04 — Untouched text: `Suggested.lean`, 2.3 (`mu_sign`, line 62): the hypothesis `s ≤ t` is not needed for the Lean statement

Carried from the earlier review; this change does not touch it. When `s ≰ t`, Mathlib's `IncidenceAlgebra.apply_eq_zero_of_not_le` gives `μ(s, t) = 0` and the inequality reads `0 ≤ 0`. The hypothesis could be dropped, or kept so that the Lean reads as the README's "for all `s ≤ t`".

## N01 — The Scope and `### From Tau Ceti` do not yet mention the declaration 5.1 now names

The Scope bullet on Tau Ceti (README line 549) still describes only P. Hall's theorem as "5.1 for `s = ⊥`", and 5.1 keeps the sentence on that case above the new line. Both remain true; a clause in the Scope bullet naming `IncidenceAlgebra.mu_eq_zero_of_forall_covBy_le` would keep the two places in step.

## Questions for the author

- Still open from the previous review: were the locators into [Rota] (§3, Prop. 5, p. 345; §5, Example 1, the Corollary of Prop. 4 and Example 2; §7, Thm. 4 and Example 1) read in the paper? The article resolves only to the publisher's paywalled page, so they could not be checked here. Untouched by this change.

## Previous findings

The previous report had no finding. Its one small correction (the unused hypothesis of `mu_sign`) is not repaired and lies in untouched text: C04 above.

## Citations of the changed sections

The changed section 5.1 cites no other roadmap on its `*Needs:*` line (Mathlib `IncidenceAlgebra.mu_eq_neg_sum_Ico_of_ne`, `IncidenceAlgebra.sum_Icc_mu_right` only), so no row is owed. The library declaration the new line names:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.1 (`*In Tau Ceti:*`) | Tau Ceti `IncidenceAlgebra.mu_eq_zero_of_forall_covBy_le` | yes, `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean` at the pin | yes, in greater generality (row below) | record line, not a supply |

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| 5.1 against the named declaration (signature at the pin) | hypotheses side by side; scratch elaboration | pin: `[AddCommGroup 𝕜] [One 𝕜] [SemilatticeSup L] [LocallyFiniteOrder L] [DecidableEq L]`, `s ≤ u → u < t → (∀ a, s ⋖ a → a ≤ t → a ≤ u) → mu 𝕜 s t = 0` / README: locally finite lattice, `s ≤ u < t`, atoms of `[s, t]` below `u` | declaration implies 5.1 (lattice ⊂ join-semilattice, `𝕜 = ℤ`); one term closes the `Suggested.lean` statement | C02 |
| 5.1 Check, chain `0̂ < x < 1̂` | `Fin 3`, `s = 0`, `u = 1`, `t = 2`, elaborated with the declaration | only `a` with `0 ⋖ a` is `1 ≤ u`; `μ(0, 2) = −(μ(0,0) + μ(0,1)) = −(1 − 1) = 0` / declaration gives `0` | agrees | none |
| 5.1 Check, pentagon | `[0̂, b]` with `u = a`; `[0̂, 1̂]` | `[0̂, b]`: only atom `a ≤ u`, `μ = 0` / declaration applies, `0`. `[0̂, 1̂]`: atoms `a`, `c`; `u ≥ a, c` forces `u = 1̂`, no `u < t`; `μ = −(1 − 1 − 1 + 0) = 1` | declaration does not apply where `μ ≠ 0` | none |
| 5.1, `s = t` | `u` with `s ≤ u < s` | none exists / `μ(s, s) = 1` | hypothesis `u < t` excludes it in README and Lean alike | none |
| Fingerprint kind of 5.1 (`editorial`) | statement of 5.1 at `ea3a862` and at the head | identical hypotheses and conclusion; the 4 added lines are a record line | editorial is right | none |
| Tau Ceti sentence "gives the case `s = ⊥`" (affected, untouched) | against the new line | `le_of_mu_ne_zero_of_forall_covBy_le` derives the general case from that P. Hall theorem on `Set.Icc s t` at the pin | still true, now subsumed | N01 |

The rows of the earlier reviews for the untouched statements stand as in those reviews.

- Source locators: the change adds or alters none; those of 5.1 ([EC1, Cor. 3.9.5], [Ardila, §4.5.4, (22)]) stand as read earlier.
- Library declarations opened at the pin (Tau Ceti `cfcbe3f`): `IncidenceAlgebra.mu_eq_zero_of_forall_covBy_le`, `IncidenceAlgebra.le_of_mu_ne_zero_of_forall_covBy_le`, `TauCeti.exists_finset_isAtom_sup_eq_of_mu_ne_zero`, all in `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean`; the commit the README names is a descendant of the pin and has the same declaration at its line 430.
- Dependency check: `depcheck: 165 roadmaps, 1140 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ea3a8629d98c (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (12 theorems); the file is unchanged by this pull request; no `set_option`, no sorried data. All automatic checks passed.
- Record against the merge base: 6 layers before and after; no heading, layer, item or Lean declaration removed; the 5.1 item keeps its full statement, route and Checks. `metadata.toml` has `core = true`. Outside the folder only the pull request's own fingerprint record changes.
- The pull request's text: the title is true of the head; the description's first sentence lists what the Tau Ceti file does not state (the induction route, the pentagon value `μ(0̂, 1̂) = 1`, the case `s = t`), which is true; no section, declaration or supplier is added or removed.
- Downstream use: not repeated (review of a change; no statement changes).
- Filed text: none found.

Overlap check: read GradedPosetsAndGeometricLattices, IncidenceAlgebrasAndBinomialPosets, LabelledPosetsAndRankSelection (main) and EulerianPosetsAndCdIndex as far as 5.1 bears on them; the vanishing theorem of 5.1: this roadmap, realised in Tau Ceti; nothing shared. The other open pull request that touches this folder's repository state merges cleanly with this one.

Source independence: changed passages only: 1 passage (the new line of 5.1) compared with 1 source (the docstring of the Tau Ceti declaration), none shared; Rota not readable; largest share EC1, 28 of 43 bracketed citations; contents not compared, since the change adds, removes and reorders no layer.

Research link: Rota's sign theorem and the Möbius functions of subspace and partition lattices (Rota 1964; Stanley, EC1 §§3.9–3.10) and the R-labeling theorem for rank-selected Möbius invariants (Stanley; Wachs 2007, §3.4, as precursor of the Björner–Wachs shellability theorem) are stated here; IncidenceAlgebrasAndBinomialPosets, GradedPosetsAndGeometricLattices and LabelledPosetsAndRankSelection use them. Rests on the README, Wachs and those roadmaps.

Scope: mainstream mathematics — combinatorics of posets; headline targets in Stanley, *Enumerative Combinatorics 1*, 2nd ed., Cambridge University Press 2012 (author's version read), Rota, Z. Wahrscheinlichkeitstheorie 2 (1964) (venue from Ardila's bibliography), Ardila, CRC Handbook 2015 and Wachs, IAS/Park City 13, AMS 2007 (arXiv texts read); no author matches the pull request's; built directly on Mathlib's incidence algebra.

## Filed text

Filed text: none found.

## Not verifiable

- The six locators into Rota 1964 (§3, Prop. 5; §5, Example 1, the Corollary of Prop. 4 and Example 2; §7, Thm. 4 and Example 1, with their pages): the article resolves only to the publisher's paywalled page; nothing else was searched. Untouched by this change.

## Source issues

- none

## For the human reviewers

- **Not tested.** The six locators into Rota 1964 were not read (paywalled); the change does not touch them.
