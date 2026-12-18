# Review of HopfologicalAlgebra (pull request #6879 at 414ef6e)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 108 changed lines since `65685a0`. The two new sections (7.3a, 7.3b) and the seven new Lean declarations were recomputed line by line and every identity in them is correct, the file elaborates with `sorry` as its only warning, and the EGNO locator holds. One finding blocks: §7.3b names HopfBraidingAndDoubles §0.1 as a supplier, while that roadmap on `main` is built on this one, so the two roadmaps now supply each other. There are four small corrections and three format notes, none blocking, and nothing is left for a human to decide.

## R01 (P2) — §7.3b takes HopfBraidingAndDoubles §0.1 as a supplier, although HopfBraidingAndDoubles is a consumer of this roadmap, and §0.1 does not state anything §7.3b uses

The `*Needs:*` line of 7.3b (README line 702) reads "§§2.1–2.2, 3.1, 6.1, 7.3, 7.3a; HopfBraidingAndDoubles §0.1; …". On `main`, HopfBraidingAndDoubles §0.1 opens "Consume the all-module tensor structure of HopfologicalAlgebra §2.1", and its supplier contracts have a subsection `### From HopfologicalAlgebra` (Layers 1–3 and §7.3). With the new line each roadmap is a supplier of the other, so neither can be placed before the other in the order of supply; an implementer of Layer 7 here would wait for a roadmap that waits for Layers 1–3 here. The automatic dependency check prints no problem (43 roadmaps, 144 edges), because at the level of single sections the chain 7.3b → HopfBraidingAndDoubles §0.1 → §2.1 does not close; the loop is between the two roadmaps.

The citation is also not needed. HopfBraidingAndDoubles §0.1 states exact `k`-linear and rigid comparison refinements between `TauCeti.FiniteHopfModuleCat` and the all-module category of one Hopf algebra; it says nothing about transport along a Hopf isomorphism or a change of generators. What 7.3b uses, the monoidal category of all left modules, its finite-dimensional restriction and the two duals through `S` and `S⁻¹`, is §2.1 here together with QuantumGroups Q8 item 5, both already cited by §2.1.

The smallest change: delete "HopfBraidingAndDoubles §0.1;" from the `*Needs:*` line of 7.3b (the duals come from §2.1 and QuantumGroups Q8 item 5; name the latter there if the dual comparison is meant to rest on it). The description's phrase "exact main HopfBraidingAndDoubles §0.1 supplier" then goes too.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 7.3b | HopfBraidingAndDoubles §0.1 | yes, on `main` | no | §0.1 compares the finite and all-module categories of one Hopf algebra and itself consumes §2.1 of this roadmap; mutual supply |

## C01 — `taftBook_tensor_operator` closes in one `simp` call and mentions no object of the roadmap

Its statement is about five arbitrary linear maps with `P ∘ U = id`; on a copy of the file, `simp [LinearMap.add_comp, ← TensorProduct.map_comp, hPU]` proves it. As a target it asks an implementer for nothing, and it is not about a Taft module. If it is kept as a sanity check of the tensor formula of 7.3b, say so in its docstring; otherwise the README sentence "Obtain this by composing …" already carries it.

## C02 — The three other new theorems are stated for any Hopf algebra, while 7.3a states the same identities only for the Taft model, and no new Lean name appears in the README

`taftBook_comul`, `taftBook_conjugation` and `taftBook_antipode_square` hold for every unit `K` with `ΔK = K ⊗ K` and every `d` with `Δd = d ⊗ 1 + K ⊗ d` and `Kd = Q·dK` in an arbitrary Hopf algebra over a field (I rederived each: `S(d) = −K⁻¹d`, `S(dK⁻¹) = −d`, `S²(dK⁻¹) = K⁻¹d = Q⁻¹dK⁻¹`). That is a correct and more general statement than the prose of 7.3a, which a reader cannot match to them: none of `taftBookG`, `taftBookX`, `taftBookParameter` or the four theorem names occurs in the README. Add one sentence to 7.3a saying that the coproduct, conjugation and `S²` identities hold for any grouplike unit `K` and any `(K,1)`-skew-primitive `d` (Mathlib: `IsGroupLikeElem`, `Coalgebra.IsSkewPrimitiveElem`) with `Kd = QdK`, naming the declarations. The module docstring would also say that the Hopf isomorphism of the two presentations and the module-category comparison of 7.3b are not statable at the pins (no Taft algebra there), as its fourth bullet does for bosonization.

## C03 — "EGNO Example 5.5.6" is cited in 7.3a but the References have no entry for it

The README's References list (which ends with the Stacks project entry) has no Etingof–Gelaki–Nikshych–Ostrik entry, and "EGNO" is expanded nowhere in the README. Add: P. Etingof, S. Gelaki, D. Nikshych, V. Ostrik, *Tensor Categories*, Math. Surveys Monogr. 205, AMS, 2015. The locator itself is right (see the table).

## C04 — The `### Dependencies` paragraph of Layer 7 does not name Layer 1, which 7.3a needs

7.3a's `*Needs:*` line cites §§1.1–1.3 (integrals and the modular character), but the layer's Dependencies paragraph still reads "Layers 2, 3 and 6; …". Add Layer 1 there.

## N01 — The mathematics of 7.3a and 7.3b is written as bare text rather than in code spans, and "the E(1) convention" is undefined

Elsewhere the README writes formulas in backticks (`Δd = d ⊗ 1 + K ⊗ d`); the new sections do not. "E(1)" in the Check of 7.3a is not a notation of this README, where `E(d)` is the exterior superalgebra and the four-dimensional algebra is "Sweedler's `H₄`"; "gives `x = dK` in `H₄`" would say it.

## N02 — The four new theorems have no docstrings, and the new section comment describes the state of the file

`taftBook_comul`, `taftBook_conjugation`, `taftBook_antipode_square` and `taftBook_tensor_operator` carry no docstring. The comment "These are suggested forms, never an exhaustive checklist … admitted targets, not completed proofs" could be the plain heading `## Layer 7: …` used by the rest of the file.

## N03 — 7.3b has no source locator

Its tensor and module-algebra formulas are derived from 7.3a, which is fine; a locator for the starting rule `d(ab) = d(a)b + (K·a)d(b)` (Qi, §3.4, the Taft example) would let a reader check the transported rule `X(ab) = X(a)U(b) + aX(b)` against print.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 7.3a `Δx = x⊗g + 1⊗x` | `x = dK⁻¹`, `g = K⁻¹` | `(d⊗1 + K⊗d)(K⁻¹⊗K⁻¹) = dK⁻¹⊗K⁻¹ + 1⊗dK⁻¹` | true | none |
| 7.3a `gxg⁻¹ = qx`, `q = Q⁻¹` | `Kd = QdK` | `K⁻¹(dK⁻¹)K = K⁻¹d = Q⁻¹dK⁻¹`; with `q = Q` false for `Q` of order 3 | true | none |
| 7.3a `Sx = −xg⁻¹`, `S²x = qx` | `Sd = −K⁻¹d` | `S(dK⁻¹) = K(−K⁻¹d) = −d = −xg⁻¹`; `S(−d) = K⁻¹d = Q⁻¹x` | true | none |
| 7.3a `x^b = Q^(−b(b−1)/2) d^b K^(−b)` | `b = 2, 3` | `Q⁻¹d²K⁻²`; `Q⁻¹·Q⁻²·d³K⁻³ = Q⁻³d³K⁻³` | true | none |
| 7.3a Check, `N = 2` | `Q = −1` | `K⁻¹ = K`, `x = dK`, `q = Q` | true | N01 |
| 7.3a Check, only `K ↦ K⁻¹` | `x = d` | `Δd = d⊗1 + g⁻¹⊗d`, not `x⊗g + 1⊗x` | true, tests something | none |
| 7.3a, EGNO Example 5.5.6 | `EGNO` line 5215–5222 | source: `gxg⁻¹ = qx`, `Δx = x⊗g + 1⊗x`, `S²x = qx`, `n ≥ 2`, dimension `n²` | supports | C03 |
| 7.3b `UX = qXU` | `PD = QDP` | `P⁻¹DP⁻¹ = Q⁻¹DP⁻²` | true | none |
| 7.3b `X_(M⊗L) = X_M⊗U_L + id⊗X_L` (sample) | compose with `U_M⊗U_L` | `D_MU_M⊗U_L + P_MU_M⊗D_LU_L` | true | none |
| 7.3b `X(ab) = X(a)U(b) + aX(b)` | from `Δx` | matches `Δx = x⊗g + 1⊗x`; Qi §3.4 gives the `K,d` rule (`Qi12` line 514–520) | true | N03 |
| 7.3b Check, chain | `De_i = e_(i+1)`, `Pe_i = Q^i e_i` | `Xe_i = D(Q^(−i)e_i) = Q^(−i)e_(i+1)`; `PD = QDP` holds | true | none |
| 7.3b needs HopfBraidingAndDoubles §0.1 | read §0.1 and its contracts on `main` | §0.1 consumes §2.1 here; states no transport | mutual supply | R01 |
| `taftBook_comul` | zero ring; unit `K` | `Δ(K⁻¹) = (K⊗K)⁻¹`; product as in row 1 | true, not one tactic | C02 |
| `taftBook_conjugation` | `g·x·K` | `K⁻¹dK⁻¹K = K⁻¹d = Q⁻¹dK⁻¹` | true, not one tactic | C02 |
| `taftBook_antipode_square` | `ε(K) = 1`, `ε(d)·1 = 0` derived | `S²(dK⁻¹) = Q⁻¹dK⁻¹` | true, not one tactic | C02 |
| `taftBook_tensor_operator` | one `simp` | closes with three library lemmas | padding | C01 |

- Previous review on the board: it is of another pull request (#222 at a67c565), accepted with no blocking finding; none of its findings concerns this change.
- Source locators checked against the text: 2 (EGNO Example 5.5.6; Qi §2 Taft example and §3.4, arXiv v2).
- Library declarations opened: `Coalgebra.IsSkewPrimitiveElem` (`Mathlib/RingTheory/Coalgebra/Primitive.lean`); no Taft algebra in the pinned Mathlib or Tau Ceti.
- Cross-roadmap citations resolved: 1 (HopfBraidingAndDoubles §0.1, on `main`).
- Record: the README at the merge base has 8 layers and 20 numbered sections; the head keeps all of them and adds 7.3a and 7.3b; no line is deleted.
- Automatic checks: all passed. Dependency check output: `depcheck: 43 roadmaps, 144 edges, 0 problem(s)` (see R01 for what it does not see). Elaboration of `Suggested.lean`: `sorry` warnings only. Elaborated types of the seven new declarations compared with 7.3a–7.3b: no binder lost.
- One-tactic probe on the four new theorems: one closes (C01), three do not.
- Description read against the head: 20 kept ids, two new ids, ten internal edges (4 + 6), three definitions and four theorems all agree.

Overlap check: read HopfBraidingAndDoubles, NonsymmetricTannakaReconstruction, StablePeriodicCurved, ExteriorBosonizationTensorCategories; nothing shared (the open roadmaps that mention Taft algebras cite HopfologicalAlgebra §7.3 as the owner; no other roadmap states the `g, x` presentation).

Source independence: changed passages only; 3 passages compared with 2 sources (EGNO, Qi), none shared; largest share EGNO, 1 of 1 locators in the change; contents not compared (no layer added, removed or reordered).

Research link: Hopfological algebra after Khovanov (2016) and Qi (2014), used by Khovanov–Qi (2015) and Laugwitz–Qi (2022) for categorification at roots of unity; the change relates Qi's Taft presentation to that of Etingof–Gelaki–Nikshych–Ostrik (2015). Rests on the README's references and the two sources read.

Scope: mainstream mathematics — the change adds the Taft presentation of Etingof–Gelaki–Nikshych–Ostrik, Tensor Categories, AMS Math. Surveys Monogr. 205 (2015), Example 5.5.6 (title page and example read), compared with that of Qi, Compos. Math. 150 (2014), §2 (arXiv v2 read); no source of the author's own.

## Not verifiable

- The description's finite-field controls over `F_13` and the quoted checksum of Qi's TeX source: they are not in the repository; the identities they are said to test were recomputed symbolically instead.

## Source issues

- none

## For the human reviewers

- none
