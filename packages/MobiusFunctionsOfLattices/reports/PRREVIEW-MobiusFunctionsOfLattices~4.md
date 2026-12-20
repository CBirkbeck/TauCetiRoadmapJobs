# Review of MobiusFunctionsOfLattices (pull request #6060 at 4610b53)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 260 changed lines since `04537b0`. The previous finding is repaired: the roadmap again proves the grading of lower sets (6.3) and the interval decomposition on `Setoid` (route of 4.1) itself, and its only roadmap supplier is EulerianPosetsAndCdIndex, so supply runs one way. The renamed Weisner theorem was opened at the pin and its contract line agrees with it, every changed citation of another roadmap resolves at this head, the second-source locators in Ardila and Wachs were read at the text, and `Suggested.lean` elaborates. No finding; four small corrections (one in untouched text) and no format note, none blocking; one question for the author (the Rota locators could not be read) and one point for the humans.

## C01 — The Scope says only the `Finpartition` form of the interval decomposition is stated in ExponentialStructuresAndPartitionLattice, but its §1.1 also states the `Setoid` form as a target

A reader of the Scope bullet "The grading of the lower sets …" (lines 559–563) concludes that the `Setoid` decomposition `[σ, π] ≅ ∏ Setoid(…)` is written only here, as a step of the route of 4.1. `TauCetiRoadmap/ExponentialStructuresAndPartitionLattice/README.md` §1.1 has the bullet "The decomposition on `Setoid`" with the declaration `Setoid.nonempty_orderIso_Icc` (its `Suggested.lean`, line 101), and its Scope says that form "agrees with" the one proved here and "is not taken from it". Nothing is false in either text, since 4.1 has no named target for the step; the bullet would be complete as "… and the interval decomposition on `Finpartition`, with a `Setoid` form stated as a target of its own, to ExponentialStructuresAndPartitionLattice (its 1.1)".

## C02 — The Scope bullet on what Tau Ceti owns omits P. Hall's theorem, of which 5.1 with `s = ⊥` is a direct consequence

The bullet "Tau Ceti owns Weisner's theorem (`IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero`) …" (line 543) was rewritten for the new name, but the same file at the pin, `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean`, also has `TauCeti.exists_finset_isAtom_sup_eq_of_mu_ne_zero`: in a locally finite join-semilattice with `⊥`, `μ(⊥, x) ≠ 0` implies that `x` is the supremum of a finite set of atoms. For `s = ⊥` this gives 5.1 at once (if every atom below `t` is below `u < t`, a supremum of atoms below `t` is `≤ u`, so it is not `t`), and for general `s` it gives it in `Set.Ici s` with 1.1. An implementer of 5.1 should know of it. Name the declaration in that Scope bullet and, as the roadmap's record, in 5.1 after its statement; 5.1 stays as it is (it is stated for every interval).

## C03 — Three citations of EulerianPosetsAndCdIndex are written without a section sign, in a form the dependency tools read poorly

The Layer 6 Dependencies paragraph reads "EulerianPosetsAndCdIndex (1.1, 1.2)" (line 532; the change replaced `3.1` by `1.2` in it and kept the form that `main` has), and the *Needs* line and route of 6.2 read "EulerianPosetsAndCdIndex 1.1" (lines 460, 471, untouched). This roadmap has sections 1.1 and 1.2 of its own, and the content repository's citation reader, run on this README, returns nothing for the parenthesised list and only a bare-form match for 6.2. No supplier edge is lost at this head, because 6.1 and 6.3 cite `EulerianPosetsAndCdIndex §1.2` with a sign and 6.2's citation is still read; the section check and the dependency check report no problem. Writing "EulerianPosetsAndCdIndex §§1.1 and 1.2" in the Dependencies paragraph and "EulerianPosetsAndCdIndex §1.1" in 6.2 makes the edges independent of that leniency.

## C04 — Untouched text: `Suggested.lean`, 2.3 (`mu_sign`, line 62): the hypothesis `s ≤ t` is not needed for the Lean statement

Carried over from the earlier reviews; the change does not touch it. When `s ≰ t`, Mathlib's `IncidenceAlgebra.apply_eq_zero_of_not_le` gives `μ(s, t) = 0` and the inequality reads `0 ≤ 0`. The hypothesis could be dropped, or kept so that the Lean reads as the README's "for all `s ≤ t`".

## Questions for the author

- The reference entry for [Rota] now gives section, proposition and page locators (§3, Prop. 5, p. 345; §5, Example 1, pp. 349–350, the Corollary of Prop. 4 and Example 2, pp. 351–352; §7, Thm. 4, p. 357 and Example 1, p. 359), where `main` said "cited from [EC1]", and none is marked as unverified. Were they read in the paper? The article resolves only to the publisher's paywalled page, so they could not be checked here.

## Previous findings

- R01 (this roadmap and GradedPosetsAndGeometricLattices supply each other): repaired. The head has no `### From TauCetiRoadmap.GradedPosetsAndGeometricLattices` and no `### From TauCetiRoadmap.ExponentialStructuresAndPartitionLattice`; 6.3 reads "graded by cardinality (`instGradeMinOrderLowerSet`)" with the grading in its route, Step 2 of 4.1 is `main`'s text, and GradedPosetsAndGeometricLattices §1.4 says "The cardinality grading itself is the instance `instGradeMinOrderLowerSet` of MobiusFunctionsOfLattices §6.3; this section does not define a second one."
- C01 (the description did not name two new suppliers): repaired; the description says "no new supplier", which is true at this head.
- C02 (`mu_sign`): not applied; untouched text, C04 above.
- N01 (the README no longer named the instance): repaired; 6.3 and the Mathlib contract line name `instGradeMinOrderLowerSet` with `LowerSet.Iic`, `Set.ncard`, `Nat.covBy_iff_add_one_eq`.

## Citations of the changed sections

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conventions, flag vectors | EulerianPosetsAndCdIndex §1.2 | yes, `### 1.2 Flag vectors` (added by this pull request) | yes | `flagF`, `flagH` bodies identical to the copies here |
| 6.1 | EulerianPosetsAndCdIndex §1.2 | yes | yes | — |
| 6.2 | EulerianPosetsAndCdIndex 1.1 | yes, `### 1.1 Values of the zeta polynomial` | yes: `Z(a, b; −m) = μ^m(a, b)` over `ℚ`, `eval_zetaPoly` | no sign (C03) |
| 6.3 | EulerianPosetsAndCdIndex §1.2 | yes | yes | — |
| Layer 6 Dependencies | EulerianPosetsAndCdIndex (1.1, 1.2) | yes | yes | no sign (C03) |
| Scope | GradedPosetsAndGeometricLattices 1.2 | yes | yes: lattice on `Finpartition s`, isomorphism with `Setoid` | ownership statement, not a supply |
| Scope | ExponentialStructuresAndPartitionLattice 1.1 | yes | yes: `Finpartition.nonempty_orderIso_Icc`; also a `Setoid` form | C01 |
| Scope | IncidenceAlgebrasAndBinomialPosets 3.1–3.4 | yes | yes: Möbius algebra, crosscut theorem, `Σ μ(⊥, π) X^#π = descPochhammer ℤ n`, characteristic polynomials | ownership statement |
| Scope | LabelledPosetsAndRankSelection §3.3 | yes | yes: `β(S) = Σ Q^(inv w)`, [EC1, Thm. 3.13.3] | ownership statement |

## Verified sound

| Statement | Instances tried | Values computed (left / right) | Result | Change |
|---|---|---|---|---|
| Weisner contract line (`sum_filter_sup_eq_mu_eq_zero`) | `B₂`, `c = ⊥`, `d = ⊤`, `a = {1}`; `a = ⊥` | terms `x = {2}, ⊤`: `−1 + 1 = 0`. With `a = ⊥ ≤ c`: only `x = ⊤`, sum `1 ≠ 0` | binders and `¬a ≤ c` as at the pin; hypothesis needed | none |
| 2.2 with the renamed theorem | partitions of a 3-set, any atom `a`; `a = u` | `μ(0̂,1̂) = 2` / `−(−1 −1) = 2`; `a = u`: `−1` / `−μ(s,s) = −1` | sound | none |
| 4.1 Step 1 (dual Weisner) | `n = 2`; `n = 3`, `e = 12∣3` | `n = 2`: `e = ⊥`, `y ∈ {⊥, ⊤}`, `μ(⊥,⊤) + 1 = 0`, `−1` / `(−1)¹·1!`. `n = 3`: `μ(⊥,⊤) + 2·(−1) = 0`, `2` / `(−1)²·2!` | sound | none |
| 4.1 Step 2 (restored) | `1∣2∣3∣45 ≤ 123∣45`; `σ = π`; empty `α` | 5 elements / `5·1`, `μ = 2·1`; point, `μ = 1`; empty product `1` | sound | none |
| 6.3 grading in the route | `Q = {x < y}`; 2-antichain | sizes `0,1,2`, each cover adds a minimal element; antichain: `∅ < {a,b}` differs by 2 and is not a cover; `Iic p \ {p} ⊆ I` by minimality | `I ⊔ Iic p = I ∪ {p} = J` holds | none |
| 6.3 Check (`1<3, 2<3, 2<4`) | all 5 extensions, 8 lower sets | `α({1,3}) = 4`, `β({1,3}) = 4−2−2+1 = 1`; `α({1,2}) = 3`, `β({1,2}) = 3−2−2+1 = 0` / one word `2143` with descents `{1,3}`, none with `{1,2}` | agrees | none |
| Flag vectors as EulerianPosetsAndCdIndex §1.2 | `B₂`; 3-chain | `α({1}) = 2`, `β({1}) = 1`; `α({1}) = 1`, `β({1}) = 0` on both sides | copies agree | none |
| 5.1 against Tau Ceti's P. Hall theorem | chain `0̂ < x < 1̂`; `B₂` | chain: the only atom has supremum `x ≠ 1̂`, so `μ = 0` / 5.1 with `u = x` gives `0`; `B₂`: `1̂` is a join of atoms, `μ = 1`, neither applies | consistent | C02 |
| 3.1 against [Ardila, §4.5.4, item 8] | `q = 2`, `n = 1, 2, 3` | recurrence `μ_n = −q^(n−1) μ_(n−1)`: `−1, 2, −8` / `(−1)^n q^(n choose 2)`: `−1, 2, −8` | agree | none |
| 4.1 against [Ardila, §4.5.4, item 5] | `n = 3` | recurrence `μ_n = −(n−1) μ_(n−1)`: `2` / README `(−1)^(n−1)(n−1)! = 2`; the source's closing formula gives `−2` | README right; misprint in the source | none |
| 6.1, 6.2 against [Wachs, §3.4] | `B₂`, `R = {1}` | rank-selected Möbius invariant `1` / `(−1)^0 ·` one chain with descent set `{1}`; `β({1}) = 1` | agree | none |

- Source locators checked against the text: 5 in Ardila (Ardila lines 3216, 3240, 3482, 3487, 3505–3506: Thm. 4.5.1, §4.5.4 items 8, 5, 9 and (22)), 3 in Wachs (Wachs lines 2611, 2627, 2635–2641, 2642: §3.4, Thm. 3.4.1, Remark 3.4.2, Example 3.4.3), 16 in EC1 with their printed pages (Prop. 3.3.2 p. 286, Prop. 3.8.2 p. 305, Example 3.8.3, Cor. 3.9.3 p. 314, Cor. 3.9.5 and Example 3.9.6 p. 316, (3.33), Prop. 3.10.1, Example 3.10.2 and (3.34) p. 317, Example 3.10.4 p. 318, (3.54) p. 335, Thm. 3.13.1 p. 336, Cor. 3.13.2 p. 337, Thm. 3.14.2 p. 338, Example 3.14.3 p. 339). All twelve sampled targets have a locator among these or are "proved here".
- Library declarations opened at the pin: `IncidenceAlgebra.sum_filter_sup_eq_mu_eq_zero` and `TauCeti.exists_finset_isAtom_sup_eq_of_mu_ne_zero` in `TauCeti/Combinatorics/Enumerative/IncidenceAlgebra.lean`; the former name `sum_filter_sup_eq_top_mu_bot_eq_zero` occurs nowhere in the pinned Tau Ceti.
- Cross-roadmap citations resolved at this head: 9 rows above, all found. In the other direction GradedPosetsAndGeometricLattices, ExponentialStructuresAndPartitionLattice, IncidenceAlgebrasAndBinomialPosets and LabelledPosetsAndRankSelection cite this roadmap and are not cited by it as suppliers.
- Dependency check: `depcheck: 52 roadmaps, 175 edges, 0 problem(s)`; no UPWARD or CYCLE line. Section check: `sections: 0 finding(s) against 04537b094da9 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `Suggested.lean` elaborates with `sorry` as the only warning (12, one per theorem); no `set_option`, no sorried data. The Lean changes are docstrings only (module docstring, `flagF`, `flagH`, the instance), so no statement changed and the one-tactic probe of the earlier reviews stands; the elaborated signatures were compared with the README: the four Layer 6 definitions carry no finiteness binders and need none (`Nat.card`), every theorem carries its own.
- Record against the merge base: 6 layers before and after; no heading, layer, item or Lean declaration removed or retitled. `metadata.toml` has `core = true`.
- The pull request's text against this head: "Weisner's theorem by its current Tau Ceti name; the Scope names the owners of neighbouring material; no new supplier" is true of this folder; the second sources fall under the description's "cites further sources".

Overlap check: read EulerianPosetsAndCdIndex, TuttePolynomialAndArrangements, SymmetricChainDecompositions (main), CombinatorialConvexPolytopes, DifferentialPosets (open), and the pull request's own GradedPosetsAndGeometricLattices, ExponentialStructuresAndPartitionLattice, IncidenceAlgebrasAndBinomialPosets, LabelledPosetsAndRankSelection; flag vectors: EulerianPosetsAndCdIndex §1.2; the cardinality grading of lower sets: this roadmap (6.3), cited by GradedPosetsAndGeometricLattices §1.4; the `Setoid` interval decomposition: a route step here, a named target in ExponentialStructuresAndPartitionLattice §1.1 (C01); nothing else shared.

Source independence: changed passages only: 9 passages compared with 3 sources (Ardila at Thm. 4.5.1 and §4.5.4; Wachs at §3.4; EC1 at Thm. 3.13.1, Example 3.10.4, Cor. 3.9.5), none shared; Rota not readable; largest share EC1, 28 of 43 bracketed citations; contents not compared, since the change adds, removes and reorders no layer.

Research link: Rota's sign theorem and the Möbius functions of subspace and partition lattices (Rota 1964; Stanley, EC1 §§3.9–3.10) and the R-labeling theorem for rank-selected Möbius invariants (Stanley; Wachs 2007, §3.4, as precursor of the Björner–Wachs shellability theorem) are stated here; IncidenceAlgebrasAndBinomialPosets, GradedPosetsAndGeometricLattices and LabelledPosetsAndRankSelection use them. Rests on the README, Wachs and those roadmaps.

Scope: mainstream mathematics — combinatorics of posets; headline targets in Stanley, *Enumerative Combinatorics 1*, 2nd ed., Cambridge University Press 2012 (author's version read), Rota, Z. Wahrscheinlichkeitstheorie 2 (1964) (venue from Ardila's bibliography), Ardila, CRC Handbook 2015 and Wachs, IAS/Park City 13, AMS 2007 (arXiv texts read); no author matches the pull request's; built directly on Mathlib's incidence algebra.

## Not verifiable

- The six locators into Rota 1964 (§3, Prop. 5; §5, Example 1, the Corollary of Prop. 4 and Example 2; §7, Thm. 4 and Example 1, with their pages): the article resolves only to the publisher's paywalled page; nothing else was searched.

Automatic checks set aside as false positives: the check that the pull request changes nothing outside the roadmap folder listed the record file `goals/fingerprint-changes/EnumerativeCombinatorics.toml`, which the repository's rules require for a change to existing sections (it classifies this roadmap's 6.3 and Layer 6 as strengthened and the rest as editorial), and the pull request's other roadmap folders, which are its own and have reviews of their own.

## Source issues

- **Misprint** in Ardila at §4.5.4, item 5 (arXiv:1409.2562v2, p. 76): the source says the recurrence `μ_n + (n − 1) μ_(n−1) = 0` yields `μ_n = (−1)^n (n − 1)!`; it should be `(−1)^(n−1) (n − 1)!`, as its own Theorem 4.5.1, item 5 states; affects nothing.

## For the human reviewers

- **Licence / not tested.** The six new locators into Rota 1964 were not read (paywalled). The untouched Scope text credits outside repositories, one with a restrictive licence file (`facebookresearch/atlas-lean`) and one with none; the change alters no Lean statement and cites no file of them anew.
