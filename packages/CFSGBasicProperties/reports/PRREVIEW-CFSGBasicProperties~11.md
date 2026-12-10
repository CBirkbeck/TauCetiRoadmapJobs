# Review of CFSGBasicProperties (pull request #4856 at e19a7c0)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `cc01c42`. Checked: the new §8.5 (complete conjugacy data of `Co0` and its average characteristic polynomial on `Λ ⊗ ℚ`) and its References entry against Chenevier–Taïbi formula (1), the derivation of the invariants of `⋀^j(Λ ⊗ ℚ)` and of `det = 1`, both Checks, its citations at the pins, and duplication across the roadmaps, Mathlib and Tau Ceti; all hold, and each Check separates `Co0` from a plausible wrong group. Accepted: no finding; two small corrections (one in the *Needs:* line of §8.5, one in untouched text) and one format note in untouched text, none blocking, and nothing is left for a human to decide.

## C01 — The *Needs:* line of §8.5 omits the library identities that turn the average into dimensions of invariants

An implementer of the second half of §8.5 (the `Co0`-invariants of `⋀^j(Λ ⊗ ℚ)` and `det γ = 1`) is not told that the pinned libraries already supply both steps, and may read the trace identity as something to build. The line (line 1241) reads "*Needs:* §§4.5, 8.2; Tau Ceti `TauCeti.ClassData`; Mathlib `Matrix.charpoly`". The identity `det(t − γ) = Σ_j (−1)^j tr(γ | ⋀^j W) t^{n−j}` follows from three declarations: Mathlib `Matrix.charpoly_coeff_eq_sum_minors` (`LinearAlgebra/Matrix/Charpoly/Coeff.lean`: the coefficient of `t^{n−k}` is `(−1)^k` times the sum of the `k × k` principal minors), Tau Ceti `Matrix.trace_compound` (the trace of the `r`-th compound matrix is that same sum) and Tau Ceti `Module.Basis.toMatrix_exteriorPower_map_eq_compound` (the compound matrix represents `exteriorPower.map r`), the last two in `LinearAlgebra/Matrix/Compound.lean`. The averaging step is Mathlib `FDRep.average_char_eq_finrank_invariants` (`RepresentationTheory/Character.lean`).

The smallest change: append these four names to the *Needs:* line of §8.5.

## C02 — Untouched text: README §4.2 (lines 613 and 639) cites `TauCeti.CosetTable.index_eq_of_check`, which the pinned Tau Ceti does not declare

A reader who searches for the equality case of the coset-table bound finds nothing. At the pin, `GroupTheory/Coset/Table.lean` has `TauCeti.CosetTable.index_le` and `TauCeti.CosetTable.finiteIndex`, both cited correctly beside it. The equality is `TauCeti.CosetTable.index_eq_iff_injective`: given a checked table on `k` points, the subgroup has index exactly `k` iff the named cosets are distinct. In a separate pull request, replace the name in both places.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry in a separate pull request? Carter, which the earlier review also raised, is no longer cited anywhere.

## Previous review

The earlier review of this roadmap (at `bf9088a`) had no finding. Its four small corrections have been repaired on `main`:

- The Dependencies of Layer 4 now name SporadicOrders Layer 0 (line 754), and those of Layer 7 name Layers 2, 3 and 5 (line 1136).
- §2.4 now defines its classes by projection onto the `ρ`-fixed subspace, and its Check calls `{α₁, α₂}` the orbit (lines 465 and 475).
- The Example of F0–F1 now restricts the identification to `q ≥ 4` (line 250).
- §9.3 now names the simplicity of `Co1` (§8.3) and lists §8.3 in its *Needs:* line (lines 1324–1326).

Its format note is partly repaired: Carter is gone, and Bourbaki is still missing from the References (N01). Its three questions, on §§5.2, 10.2 and 11.3, concern untouched text and are not asked again.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5 average formula | trivial group; `{±1}`; ct19a formula (1) | `(t−1)²⁴`; `((t−1)²⁴+(t+1)²⁴)/2` has `t²²` coefficient 276, `t²³` coefficient 0; ct19a line 26 gives `t²⁴+t¹⁶+t¹²+t⁸+1` | equals the source; palindromic, as `det = 1` and orthogonality force | none |
| §8.5 trace identity and averaging | `γ = −1` on `ℚ²⁴`; `n = 1`, `G = {±1}` | `(t+1)²⁴`: coefficient `C(24,j) = (−1)^j·(−1)^j C(24,j)`; `n = 1`: average `t`, invariants of `W` zero | true; Mathlib `charpoly = det(X − M)` matches `det(t − γ)` | C01 (*Needs:*) |
| §8.5 invariants a line for `j ∈ {0,8,12,16,24}` | sign `(−1)^j` at each nonzero coefficient; `M24` bound | all `j` even, so `dim = 1`; other `j` give 0; `M24` gives 2 at `g = 8, 12, 16` (ct19a Fact 1.1, p. 5) ≥ 1 | consistent with ct19a Prop. 1.4 (p. 7) and abstract | none |
| §8.5 `det γ = 1` | `t = 0` | `det(−γ) = (−1)²⁴ det γ`; mean 1 with `det ∈ {±1}` forces all 1; ct19a line 34 attributes it to Conway | true | none |
| §8.5 class data clause | pin: `ClassData` fields; `ofSumIndexCentralizer` needs `[Finite G]`; ambient of `leechLattice` | `Co0` finite by `IsPosDef.finite_isometry`; ambient `Fin 24 → ℚ` = `ℚ²⁴`; class size `|Co0|/|C(γ)|` | statement well formed at the pins | none |
| Check 1 of §8.5 | `{±1}` against `Co0` | `t²²`: `(276+276)/2 = 276` against 0; odd coefficients vanish for every group containing `−1` | true; the `t²²` clause separates | none |
| Check 2 of §8.5 | rooted Niemeier lattice; `Co0` | root `r` with `r·r = 2` gives reflection `x ↦ x − (x·r)r` in `O(L)`, `det −1`, mean of `det` 0; `Co0`: 1 | true; separates | none |
| References entry (line 1795) | ct19a arXiv v1 | formula (1) on printed p. 1; consumer gives "CT19a formula (1)" (LevelOne README line 2640) | locator right and already given by the consumer | none |
| Layer 8 Dependencies (affected) | §8.5 needs §4.5 | the list names "Layers 4 and 6" | already covers §8.5 | none |
| §4.5 (seeded, cited by §8.5) | `S₃`; pin | `1+3+2 = 6`; `ClassData`, `ofSumIndexCentralizer`, `map` (ClassData/Basic.lean), `List.sum_index_centralizer_eq_card_iff` (GroupTheory/ClassEquation.lean), `eq_centralizer_of_check` (Coset/Recognition.lean) exist | states what §8.5 uses | none |
| §4.2 coset-table names (untouched) | pin `Coset/Table.lean` | `index_le`, `finiteIndex` present; `index_eq_of_check` absent; `index_eq_iff_injective`: index `= k` iff points distinct | wrong name | C02 |
| §1.2 sources (untouched) | References list | Bourbaki cited at lines 325, 341; no entry | missing entry | N01 |
| Headlines (`Suggested.lean`, unchanged) | four of the Summary | file elaborates with 10 `sorry` warnings and nothing else; no declaration added or removed | unchanged and sound | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.5 | CFSGBasicProperties §4.5 | yes (line 716) | yes: `ClassData` with mass criterion, centralizer and nonconjugacy certificates | own layer, earlier |
| §8.5 | CFSGBasicProperties §8.2 | yes (line 1150) | yes: Conway generators generating `Co0`, its order, `−1 ∈ Co0` | own layer |
| §8.5 | Tau Ceti `TauCeti.ClassData` | yes (`RepresentationTheory/CharacterTable/Dixon/ClassData/Basic.lean`) | yes: representatives, pairwise nonconjugacy, coverage | already in the Tau Ceti contract |
| §8.5 | Mathlib `Matrix.charpoly` | yes (`LinearAlgebra/Matrix/Charpoly/Basic.lean`) | yes: `det(X·1 − M)` | |
| LevelOneAutomorphicFormsForClassicalGroups §8.5 (consumer) | CFSGBasicProperties §8.5 | yes | yes: the average and the invariant lines, `g ∈ {0, 8, 12, 16, 24}` | its contract (README line 3217) matches |

- Source locators checked against the text: 4 in ct19a (formula (1), p. 1; the abstract; Fact 1.1, p. 5; Proposition 1.4, p. 7), plus the consumer's CT19a citation.
- Library declarations opened at the pins: 18, among them those in the tables, `TauCeti.IntegralLattice.Isometry` (`IntegralLattice/Isometry/Basic.lean`), `TauCeti.leechLattice` (`Rank24/Leech/Basic.lean`), `TauCeti.Sporadic.Co0` (`Sporadic/Conway/One.lean`), `LinearMap.charpoly` and the four of C01.
- Duplication: no Tau Ceti declaration states class data or a characteristic-polynomial average for `Co0`. Among the roadmaps on main and the 33 open checkouts, only LevelOneAutomorphicFormsForClassicalGroups (consumer) and OrthogonalTamagawaAndLatticeMass (the order of `Co0` only) name `Co0`.
- Record against the merge base: no heading removed, 1 added (§8.5), none retitled; §§8.1–8.4, Examples and Dependencies of Layer 8 are unchanged; 0 Lean declarations changed.
- Automatic checks: the worker's all passed. My rerun of the gate reports `outside-folder` only for the 41 other roadmap folders that this pull request changes. Dependency check: `depcheck: 31 roadmaps, 143 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean` (126 lines, unchanged): `sorry` warnings at lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124, nothing else.
- Overlap report: no id dropped, none only an open revision defines, no second adder of §8.5. The open pull requests #4186, #4189, #4349, #4355, #4396, #4628 and #4629 conflict with this one only in other roadmap folders.
- Downstream use: LevelOneAutomorphicFormsForClassicalGroups `finrank_invariantAlternatingForms_of_rootless` for Leech, 4 clauses: the finite group `O(Leech)` → §8.2 (Tau Ceti `IntegralLattice.Isometry`, `IsPosDef.finite_isometry`); its order → §8.2; the average characteristic polynomial → §8.5; invariant alternating `g`-forms ↔ `(⋀^g(Λ ⊗ ℚ))^{Co0}` → the self-duality given by the invariant form, the consumer's own step.

Overlap check: read CFSGStatement, SporadicOrders and FiniteTwoTransitiveGroups (main; CFSGStatement also in its open revisions). None of them states class data or invariants of `Co0`; SporadicOrders and FiniteTwoTransitiveGroups treat only the permutation model of `Co3`. Owner of the conjugacy classes and average characteristic polynomial of `Co0`: this roadmap, §8.5.

Source independence: changed passages only: 5 passages (the statement of §8.5, its derivation sentence, its two Checks, the References entry) compared with 1 source (ct19a, pp. 1, 5, 7). They share nothing beyond the formula, the name "average characteristic polynomial" and the dozen-word fact that every element has determinant 1. Largest share in the changed passages: ct19a, 2 of 2 locators. Contents not compared, since no layer was added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), which yields the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; LevelOneAutomorphicFormsForClassicalGroups uses it. The roadmap formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and ct19a p. 1.

## Not verifiable

- The computation behind formula (1) (Chenevier's, from the ATLAS character χ102 and its power maps, ct19a p. 1): not opened. The polynomial was checked through its consequences (the `{±1}` comparison, palindromy, `det = 1`, ct19a Fact 1.1 and Proposition 1.4), not recomputed from the class list.
- The seeded sample outside §4.5 (§§1.2, 2.2–2.4, 5.1, 6.2, 7.7, 7.9, 9.3, 9.4, 10.4, 10.5, 11.4, 12.1) lies in untouched text that the change does not affect, so it was not reread in this review.

## Source issues

- none

## For the human reviewers

- none
