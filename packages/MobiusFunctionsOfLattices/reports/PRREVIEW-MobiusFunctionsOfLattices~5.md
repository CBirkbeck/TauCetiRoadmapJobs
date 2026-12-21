# Review of MobiusFunctionsOfLattices (pull request #6060 at b831d87)
**Verdict:** accepted

**Summary.** An incremental re-review of the 19 lines changed since `4610b53`; the previous review had no finding, and this one has none. Three of its four small corrections are repaired and the repairs are true: 5.1 and the Scope now name Tau Ceti's P. Hall theorem, which was opened at the pin and does give 5.1 for `s = ⊥`; the three citations of EulerianPosetsAndCdIndex carry section signs; the Scope says that ExponentialStructuresAndPartitionLattice §1.1 states a `Setoid` form of its own. One small correction in untouched text is carried (the unused hypothesis of `mu_sign`), no format note; the Rota locators remain unread, which is left to the humans.

## C01 — Untouched text: `Suggested.lean`, 2.3 (`mu_sign`, line 62): the hypothesis `s ≤ t` is not needed for the Lean statement

Carried from the earlier reviews; this head does not touch it. When `s ≰ t`, Mathlib's `IncidenceAlgebra.apply_eq_zero_of_not_le` gives `μ(s, t) = 0` and the inequality reads `0 ≤ 0`. The hypothesis could be dropped, or kept so that the Lean reads as the README's "for all `s ≤ t`".

## Questions for the author

- Still open from the previous review: were the locators into [Rota] (§3, Prop. 5, p. 345; §5, Example 1, the Corollary of Prop. 4 and Example 2; §7, Thm. 4 and Example 1) read in the paper? The article resolves only to the publisher's paywalled page, so they could not be checked here.

## Previous findings

The previous report (of `4610b53`) had no finding; its small corrections are accounted for here.

- C01 — repaired: the Scope reads "and the interval decomposition on `Finpartition`, with a `Setoid` form stated as a target of its own, to ExponentialStructuresAndPartitionLattice (its 1.1)"; that §1.1 has the bullet "The decomposition on `Setoid`".
- C02 — repaired: 5.1 has "Tau Ceti's `TauCeti.exists_finset_isAtom_sup_eq_of_mu_ne_zero` gives the case `s = ⊥`" after its statement, and the Scope bullet on Tau Ceti states P. Hall's theorem with its hypotheses.
- C03 — repaired: 6.2 reads "EulerianPosetsAndCdIndex §1.1" in its route and its *Needs* line, and the Layer 6 Dependencies read "EulerianPosetsAndCdIndex §§1.1 and 1.2".
- C04 — not repaired: `mu_sign` keeps `(hst : s ≤ t)`; untouched text, C01 above.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 6.2 (route and *Needs*) | EulerianPosetsAndCdIndex §1.1 | yes, `### 1.1 Values of the zeta polynomial` | yes: `Z(a, b; −m) = μ^m(a, b)` over `ℚ`, `eval_zetaPoly` | sign added |
| Layer 6 Dependencies | EulerianPosetsAndCdIndex §§1.1 and 1.2 | yes, `### 1.1`, `### 1.2 Flag vectors` | yes | sign added |
| Scope | ExponentialStructuresAndPartitionLattice 1.1 | yes | yes: the `Finpartition` decomposition and a bullet "The decomposition on `Setoid`" | ownership statement, not a supply |
| Scope, 5.1 | Tau Ceti `TauCeti.exists_finset_isAtom_sup_eq_of_mu_ne_zero` | yes, `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean` | yes (rows below) | pointer; 5.1's route does not use it |

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| 5.1, new sentence "gives the case `s = ⊥`" | chain `0̂ < x < 1̂`; pentagon at `b` and at `1̂`; `t = ⊥` | chain: atoms below `1̂` have supremum `x ≠ 1̂`, Hall gives `μ = 0` / 5.1 with `u = x`: `0`. Pentagon `[0̂, b]`: supremum `a ≠ b`, `0` / `0`; `[0̂, 1̂]`: `a ⊔ c = 1̂`, neither applies, `μ = 1`. `t = ⊥`: empty supremum `⊥`, `μ = 1`, no `u` | the derivation holds: a finite supremum of atoms below `t` is `≤ u < t` | none |
| Scope sentence on P. Hall's theorem | signature at the pin; `B₂`; `x = ⊥` | pin: `[SemilatticeSup α] [OrderBot α] [LocallyFiniteOrder α]`, `mu 𝕜 ⊥ x ≠ 0 → ∃ s, (∀ a ∈ s, IsAtom a) ∧ s.sup id = x` / README: "locally finite join-semilattice with `⊥`", "only if `x` is the supremum of a finite set of atoms". `B₂`: `μ(⊥, ⊤) = 1`, `⊤ = {1} ⊔ {2}` | hypotheses and direction agree | none |
| "which is 5.1 for `s = ⊥`" (both directions, in a lattice) | 4-chain `0̂ < x < y < 1̂` | Hall ⇒ 5.1 as in the first row; 5.1 ⇒ Hall: `u` = join of the finitely many atoms below `t`; chain at `y`: `u = x < y`, `μ(0̂, y) = 0` on both sides | equivalent for lattices | none |
| 6.2 with the signed citation (`m = 1` of EulerianPosetsAndCdIndex §1.1) | `B₂`; `n = 0` | `B₂`: `c₁ = 1`, `c₂ = 2`, `Z(−1) = −1 + 2 = 1` / `μ = 1`; `(−1)² μ = 1` / one maximal chain with descent set `{1}`. `n = 0`: `1` / `1` | sound; the cited section states it | none |
| Scope: `Setoid` form in ExponentialStructuresAndPartitionLattice §1.1 | `σ = π`; `1∣2∣3∣45 ≤ 123∣45` | point / empty-classes product is a point; 5 elements / `5 · 1` on both forms | the two forms agree | none |

The rows of the previous review for the untouched statements stand as in that review, of `4610b53`.

- Source locators: the diff adds or changes none; those of 5.1 and 6.2 ([EC1, Cor. 3.9.5], [Ardila, §4.5.4, (22)], [EC1, (3.54)], [Wachs, §3.4]) stand as read in the previous review.
- Library declarations opened at the pin: `TauCeti.exists_finset_isAtom_sup_eq_of_mu_ne_zero` and `IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero`, both in `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean`.
- Cross-roadmap citations resolved at this head: 3 (rows above), all found; the citation-sign check reports 0 problems.
- Dependency check: `depcheck: 66 roadmaps, 232 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against ef656da7170b (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (12, one per theorem); the file is unchanged since `4610b53`, no `set_option`, no sorried data.
- Fingerprints: 18 units of this folder, 16 recorded editorial and 2 strengthened (Layer 6, 6.3), all read by the check as recorded. 5.1 is editorial: the new sentence is a pointer to a library declaration and changes neither hypothesis nor conclusion; 6.2 is editorial: a section sign.
- Record against the merge base: 6 layers before and after; no heading, layer, item or Lean declaration removed. `metadata.toml` has `core = true`. Nothing changes outside the pull request's own folders and its record file.
- The pull request's text against this head: "Weisner's theorem by its current Tau Ceti name; the Scope names the owners of neighbouring material; no new supplier" is true of this folder; the Scope now also names the owner of P. Hall's theorem, which the sentence covers.

Filed text: none found.

Overlap check: read EulerianPosetsAndCdIndex, TuttePolynomialAndArrangements, SymmetricChainDecompositions (main), CombinatorialConvexPolytopes, DifferentialPosets, RegularCellComplexes (open), as far as the changed passages bear on them, and the pull request's own ExponentialStructuresAndPartitionLattice; flag vectors and the zeta polynomial: EulerianPosetsAndCdIndex §§1.1–1.2; P. Hall's theorem at `⊥`: Tau Ceti, 5.1 here for every interval; the `Setoid` interval decomposition: a route step here, a target in ExponentialStructuresAndPartitionLattice §1.1; nothing else shared.

Source independence: changed passages only: 3 passages compared with 1 source (the new sentence of 5.1 and the two Scope sentences, against EC1 at Cor. 3.9.5 and the docstring of the Tau Ceti declaration), none shared; Rota not readable; largest share EC1, 28 of 43 bracketed citations; contents not compared, since the change adds, removes and reorders no layer.

Research link: Rota's sign theorem and the Möbius functions of subspace and partition lattices (Rota 1964; Stanley, EC1 §§3.9–3.10) and the R-labeling theorem for rank-selected Möbius invariants (Stanley; Wachs 2007, §3.4, as precursor of the Björner–Wachs shellability theorem) are stated here; IncidenceAlgebrasAndBinomialPosets, GradedPosetsAndGeometricLattices and LabelledPosetsAndRankSelection use them. Rests on the README, Wachs and those roadmaps.

Scope: mainstream mathematics — combinatorics of posets; headline targets in Stanley, *Enumerative Combinatorics 1*, 2nd ed., Cambridge University Press 2012 (author's version read), Rota, Z. Wahrscheinlichkeitstheorie 2 (1964) (venue from Ardila's bibliography), Ardila, CRC Handbook 2015 and Wachs, IAS/Park City 13, AMS 2007 (arXiv texts read); no author matches the pull request's; built directly on Mathlib's incidence algebra.

## Not verifiable

- The six locators into Rota 1964 (§3, Prop. 5; §5, Example 1, the Corollary of Prop. 4 and Example 2; §7, Thm. 4 and Example 1, with their pages): the article resolves only to the publisher's paywalled page; nothing else was searched. Untouched by this change.

## Source issues

- **Misprint** in Ardila at §4.5.4, item 5 (arXiv:1409.2562v2, p. 76): the source says the recurrence `μ_n + (n − 1) μ_(n−1) = 0` yields `μ_n = (−1)^n (n − 1)!`; it should be `(−1)^(n−1) (n − 1)!`, as its own Theorem 4.5.1, item 5 states; affects nothing.

## For the human reviewers

- **Licence / not tested.** The six locators into Rota 1964 were not read (paywalled). The untouched Scope text credits outside repositories, one with a restrictive licence file (`facebookresearch/atlas-lean`) and one with none; the change alters no Lean statement and cites no file of them anew.
