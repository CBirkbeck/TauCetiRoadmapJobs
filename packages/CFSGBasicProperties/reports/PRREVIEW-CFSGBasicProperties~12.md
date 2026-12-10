# Review of CFSGBasicProperties (pull request #4856 at b09145d)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 24 changed lines since `cc01c42`. Checked: the new §8.5 (complete conjugacy data of `Co0` and its average characteristic polynomial on `Λ ⊗ ℚ`) and its References entry against Chenevier–Taïbi formula (1), the derivation of the invariants of `⋀^j(Λ ⊗ ℚ)` and of `det = 1`, both Checks, the sections and library declarations it cites, the consumer's citation, and duplication across the roadmaps, Mathlib and Tau Ceti; all hold. Accepted: no finding; two small corrections (one in the *Needs:* line of §8.5, one in untouched text) and one format note in untouched text, none blocking, and nothing is left for a human to decide.

## C01 — The *Needs:* line of §8.5 omits the library identities that turn the average into dimensions of invariants

An implementer of the second half of §8.5 (the `Co0`-invariants of `⋀^j(Λ ⊗ ℚ)` and `det γ = 1`) is not told that the pinned libraries already supply both steps, and may read the trace identity as something to build. The line (line 1241) reads "*Needs:* §§4.5, 8.2; Tau Ceti `TauCeti.ClassData`; Mathlib `Matrix.charpoly`". The identity `det(t − γ) = Σ_j (−1)^j tr(γ | ⋀^j W) t^{n−j}` follows from three declarations: Mathlib `Matrix.charpoly_coeff_eq_sum_minors` (`LinearAlgebra/Matrix/Charpoly/Coeff.lean`), Tau Ceti `Matrix.trace_compound` and Tau Ceti `Module.Basis.toMatrix_exteriorPower_map_eq_compound` (both in `LinearAlgebra/Matrix/Compound.lean`). The averaging step is Mathlib `FDRep.average_char_eq_finrank_invariants` (`RepresentationTheory/Character.lean`).

The smallest change: append these four names to the *Needs:* line of §8.5.

## C02 — Untouched text: README §4.2 (lines 613 and 639) cites `TauCeti.CosetTable.index_eq_of_check`, which the pinned Tau Ceti does not declare

A reader who searches for the equality case of the coset-table bound finds nothing. At the pin, `GroupTheory/Coset/Table.lean` declares `TauCeti.CosetTable.index_eq_iff_injective` (given a checked table on `k` points, the subgroup has index exactly `k` iff the named cosets are distinct), and no `index_eq_of_check` occurs anywhere in the pinned sources. In a separate pull request, replace the name in both places.

## N01 — Untouched text: the References lack Bourbaki, *Lie Groups and Lie Algebras*, which §1.2 cites at lines 325 and 341

Would you add an entry in a separate pull request?

## Previous review

The folder is identical to the head the previous review read (`e19a7c0`); that review had no finding. Its small correction C01 (the *Needs:* line of §8.5) is not repaired and is repeated above as C01: "*Needs:* §§4.5, 8.2; Tau Ceti `TauCeti.ClassData`; Mathlib `Matrix.charpoly`". Its C02 and N01 lie in untouched text and are repeated as remarks for a separate pull request.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §8.5 average formula | trivial group; `{±1}`; source formula (1) | `(t−1)²⁴`; `((t−1)²⁴+(t+1)²⁴)/2`, `t²²` coefficient 276, `t²³` coefficient 0; source (extraction line 26): `t²⁴+t¹⁶+t¹²+t⁸+1` | equals the source; palindromic, as orthogonality and `det = 1` force | none |
| §8.5 trace identity and averaging | `γ = −1` on `ℚ²⁴`; `n = 1`, `G = {±1}` | `(t+1)²⁴`: coefficient `C(24,j) = (−1)^j·(−1)^j·C(24,j)`; `n = 1`: average `t`, `W^G = 0`, coefficient 0 | true; `Matrix.charpoly` is `det(X − M)`, the same sign convention | C01 |
| §8.5 invariants a line for `j ∈ {0,8,12,16,24}` | sign `(−1)^j` at the five nonzero coefficients | all five `j` even, so `dim = +1`; every other coefficient 0 gives `dim = 0` | agrees with source Proposition 1.4 (extraction line 283) and abstract | none |
| §8.5 `det γ = 1` | `j = 24`; `t = 0` | mean of `det γ` is the coefficient 1; `det ∈ {±1}` then forces every `det = 1`; source lines 33–35 state it | true | none |
| §8.5 class data clause | pin: `TauCeti.ClassData`; §8.2 | structure at `RepresentationTheory/CharacterTable/Dixon/ClassData/Basic.lean`; `Co0` finite and `−1 ∈ Co0` by §8.2; class size `|Co0|/|C(γ)|` | well formed at the pins | none |
| Check 1 of §8.5 | `{±1}` against `Co0` | `t²²`: `(276+276)/2 = 276` against 0; odd `j`: `tr(−γ) = −tr(γ)` cancels | true; the `t²²` clause separates | none |
| Check 2 of §8.5 | rooted lattice with root `r`, `r·r = 2` | reflection `x ↦ x − (x·r)r` preserves the lattice, `det = −1`; `det` a nontrivial character, mean 0; `Co0`: 1 | true; separates | none |
| References entry (lines 1795–1796) | arXiv:1907.08781v1 | formula (1) on printed p. 1; the consumer cites the same locator | locator right | none |
| Layer 8 Dependencies (affected) | §8.5 needs §4.5, §8.2 | the list reads "Layers 4 and 6; …" | covers §8.5 | none |
| §4.2 coset-table name (untouched) | pin `GroupTheory/Coset/Table.lean` | `index_eq_iff_injective` present; `index_eq_of_check` absent | wrong name | C02 |
| §1.2 sources (untouched) | References list | Bourbaki cited at lines 325, 341; no entry | missing entry | N01 |
| Headlines (`Suggested.lean`, unchanged) | elaboration | 10 `sorry` warnings (lines 35, 74, 78, 82, 90, 100, 105, 111, 119, 124), nothing else; 0 declarations added or removed | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §8.5 | CFSGBasicProperties §4.5 | yes (line 716) | yes: `ClassData`, the mass criterion, centralizer-order and nonconjugacy certificates | own roadmap, earlier layer |
| §8.5 | CFSGBasicProperties §8.2 | yes (line 1150) | yes: `Co0 := Aut(Λ)` finite, `−1 ∈ Co0`, Conway generators generating it, its order | own layer |
| §8.5 | Tau Ceti `TauCeti.ClassData` | yes | yes: representatives, pairwise nonconjugacy, coverage | |
| §8.5 | Mathlib `Matrix.charpoly` | yes (`LinearAlgebra/Matrix/Charpoly/Basic.lean`) | yes | |
| LevelOneAutomorphicFormsForClassicalGroups §8.5 and its contract | CFSGBasicProperties §8.5 | yes | yes: the average and the invariant lines for `g ∈ {0, 8, 12, 16, 24}` | consumer; no other roadmap cites §8.5 |

- Source locators checked against the text: 4 in Chenevier–Taïbi arXiv v1 (formula (1), p. 1; the abstract; the determinant-1 remark, p. 1; Proposition 1.4).
- Library declarations opened at the pins: 8 (`TauCeti.ClassData`, `Matrix.charpoly`, `Matrix.charpoly_coeff_eq_sum_minors`, `Matrix.trace_compound`, `Module.Basis.toMatrix_exteriorPower_map_eq_compound`, `FDRep.average_char_eq_finrank_invariants`, `TauCeti.CosetTable.index_eq_iff_injective`, the Conway files under `GroupTheory/SpecificGroups/Sporadic/Conway/`).
- Duplication: the pinned Tau Ceti Conway files hold no class data and no characteristic polynomial of `Co0`; among the roadmaps on main and at the open heads only LevelOneAutomorphicFormsForClassicalGroups (the consumer) and OrthogonalTamagawaAndLatticeMass name `Co0`, and no other pull request adds a §8.5 here.
- Record against the merge base: 0 headings removed, 1 added (§8.5, after §8.4 and before the Examples of Layer 8), none retitled; no old line changed; 0 Lean declarations changed.
- Automatic checks: the worker's all passed. Dependency check output: `depcheck: 30 roadmaps, 142 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Overlap report: no id dropped, none only an open revision defines, §8.5 has no second adder; the seven open pull requests it lists conflict with this one only in other roadmap folders.
- Pull request text: the description's table of new units has the row "CFSGBasicProperties | §8.5", and its LevelOne paragraph names §8.5 with "CT19a formula (1)"; both match the head.
- Downstream use: the consumer's dimension of `O(Leech)`-invariant alternating `g`-forms, 3 clauses: the finite group `O(Leech)` and its order → §8.2; the average characteristic polynomial → §8.5; coefficient ↔ multiplicity of the trivial representation in `⋀^g` → §8.5's derivation sentence (C01 names the declarations).

Overlap check: read CFSGStatement, SporadicOrders, FiniteTwoTransitiveGroups; nothing shared (none states class data or exterior-power invariants of `Co0`; the owner of both is this roadmap, §8.5).

Source independence: changed passages only: 5 passages (the statement of §8.5, its derivation sentence, its two Checks, the References entry) compared with 1 source (Chenevier–Taïbi, p. 1 and §1), none shared beyond the formula and the name "average characteristic polynomial"; largest share in the changed passages: that source, 2 of 2 locators; contents not compared, since no layer is added, removed or reordered.

Research link: §8.5 is formula (1) of Chenevier–Taïbi (2019), the source of the `O(Leech)`-invariant alternating forms of degrees 8, 12, 16, 24 behind their weight-13 Siegel cusp forms; the roadmap itself formalizes the concrete half of CFSG, with Höhn–Seysen (2025) and Breuer–Magaard–Wilson (2024) for the Monster. Rests on the README's References and the source, p. 1.

## Not verifiable

- The computation behind formula (1) (from the ATLAS character table and power maps, as the source says on p. 1) was not redone from a class list; the polynomial was checked through its consequences (the `{±1}` comparison, palindromy, `det = 1`, the source's Proposition 1.4).
- The seeded sample (§§1.1–1.3, 2.4, 2.5, 4.2, 5.1, 6.2, 7.2, 7.3, 7.10, 9.2, 9.3, 10.4, 11.1) lies in untouched text that the change does not affect and was not reread, except the library name of §4.2 (C02).

Automatic checks set aside as false positives: my own run of the full check reported, as changes outside the folder, the other roadmap folders that this same pull request changes; they are the pull request's own and each has its review.

## Source issues

- none

## For the human reviewers

- none
