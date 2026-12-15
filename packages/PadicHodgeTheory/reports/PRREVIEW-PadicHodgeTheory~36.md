# Review of PadicHodgeTheory (pull request #6292 at 1218b8b)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 20 changed lines since `c50442c`. I checked the new §3.8 statement by statement and Check by Check (stability of the semistable, potentially semistable and geometric conditions on Galois representations of number fields under direct sums, tensor products, duals, subquotients and finite restriction, and the test of a group-valued representation on one faithful representation), its five supplier citations, the direction of supply and the elaboration. Every statement and all three Checks are true as written, and the folder is unchanged since the previous review. Accepted, with three small corrections carried over from that review and none blocking: §3.8 has no source locator, the scope and one contract sentence credit §3.8 with a restriction statement that ArithmeticGaloisRepresentations §2.10 proves, and the description lists §3.8 as a section of definitions. Nothing is left for a human beyond the final approval.

## C01 — Section 3.8 states its theorems without a source locator

The other sections of Layer 3 put a locator at their claims; §3.8 (line 721) has none, so a reader who wants to check the group-valued test against the literature has only the sketch. The step that a faithful representation generates every finite-dimensional representation under tensor products, direct sums, duals and subquotients is Milne, *Algebraic Groups*, Theorem 4.14, p. 88, with the embedding of `W` in `O(G)^{dim W}` its Corollary 4.13 on the same page (read at the locator: the theorem is stated for an algebraic group over a field and a faithful finite-dimensional representation, which covers the use). ReductiveGroups Layer 1 already gives that locator. One option is to cite it after the group-valued clause; the local input is already located through §3.1 (BC, Thm. 5.2.1).

## C02 — The scope and the contract sentence credit §3.8 with a restriction statement that ArithmeticGaloisRepresentations §2.10 proves

The Scope (line 1540) lists for Layer 3 "the stability of the semistable and geometric conditions … under tensor operations and finite restriction", and the contract From ArithmeticGaloisRepresentations (line 1633) says "§3.8 proves their stability under tensor operations and finite restriction" just after saying that the supplier provides the predicates "with their restriction statements". Section 3.8 does not prove that restriction preserves semistability: it cites ArithmeticGaloisRepresentations §2.10 for it ("which preserves semistability"), and §2.10 proves it in its first target. What §3.8 proves about restriction concerns the geometric condition only (preserved and detected). Both sentences would be accurate as "under tensor operations, and of the geometric condition under finite restriction".

## C03 — The description lists §3.8 among the sections of definitions, but §3.8 defines nothing

The description says the pull request adds "38 … sections of definitions" and that "each new section states the definition in the generality those papers use"; its table has the row "PadicHodgeTheory | 3.8 semistable and geometric representations of number fields". At this head §3.8 takes the three predicates from ArithmeticGaloisRepresentations §§2.10 and 5.13a and states only theorems about them. The row would be right as "3.8 stability of the semistable, potentially semistable and geometric conditions under tensor operations and finite restriction, and the test of a group-valued representation on one faithful representation (theorems on the definitions of ArithmeticGaloisRepresentations 2.10 and 5.13a)", with a clause in the opening sentence that one of the 38 sections states theorems.

## Previous findings

- The previous review raised no finding. Its three small corrections are not repaired (the folder is unchanged since the head it read) and are C01–C03 above: §3.8 line 721 still has no locator; lines 1540 and 1633 still read "under tensor operations and finite restriction"; the description's row still reads "3.8 semistable and geometric representations of number fields".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| §3.8: semistable stable under ⊕, ⊗, dual, subquotient at `v ∤ ℓ` | `u = u' = 1 + N`, `N = [[0,1],[0,0]]` | `u⊗u' − 1 = N⊗1 + 1⊗N + N⊗N`, cube 0; dual `(u⁻¹)ᵀ = 1 − Nᵀ` unipotent; restriction to a stable subspace unipotent | holds | none |
| the same at `v ∣ ℓ` with `E`-linear operations | `E = ℚ_ℓ(√d)`, basis `1, √d` | trace Gram matrix `diag(2, 2d)`, det `4d ≠ 0`: `Hom_E(V,E) ≅ Hom_ℚℓ(V,ℚ_ℓ)` equivariantly; `V⊗_E V'` a quotient of `V⊗_ℚℓ V'`; §3.1 closes under quotients | holds | none |
| potentially semistable stable under the same | `ρ` semistable over `F₁`, `ρ'` over `F₂` | both semistable over `F₁F₂` by §2.10's restriction clause; operations formed there | holds | none |
| geometric stable under the same | zero representation; `ℚ_ℓ(1) ⊗ ℚ_ℓ(−1)` | zero: Ram = ∅, `D_dR = 0` of dimension 0; twist: Ram ⊆ {ℓ} ∪ {ℓ}, periods `t⁻¹·t = 1` | holds | none |
| restriction preserves and detects geometricity | `η` of `ℚ(i)/ℚ`, `F' = ℚ(i)`, odd `ℓ` | Ram(η) = {2} ⊆ {places ramified in `F'`} ∪ below Ram(η\|) = {2} ∪ ∅; `dim D_dR,F'_w = dim D_dR,F_v` by §3.3 | holds | none |
| one faithful `r` suffices for `G`-valued `ρ` | `G = GL_n`; trivial `G` with `V_r = 0`; `GL₂` with `r = det` | `E[x_ij]_{≤d}` a quotient of `⊕_{k≤d} (V^n)^{⊗k}`; `det^{−e}` a quotient of `(V^∨)^{⊗ne}`; trivial `G`: `W` = sum of units (`a=b=0`); `det`: kernel `SL₂`, not faithful | holds; agrees with Milne Thm 4.14 | C01 |
| Check 1 | `ρ = ⟨χ_ℓ⟩^s ⊕ ⟨χ_ℓ⟩^{−s}`, `s ∉ ℤ` | `det ρ = 1`; `(⟨χ⟩^s χ^i)^{ℓ−1} = ⟨χ⟩^{(ℓ−1)(s+i)}`, `s+i ≠ 0`, infinite on inertia, so no Hodge–Tate period | true | none |
| Check 2 | `η`, odd `ℓ` | `η(I₂) ∋ −1`, `−1 − 1 = −2 ≠ 0` so not unipotent; `η\|_{G_ℚ(i)} = 1` semistable; kernel open so Ram finite | true | none |
| Check 3 | `η ⊗ η` | `η² = 1` semistable, `η` not (row above) | true | none |
| Scope line 1540; contract line 1633 | ArithmeticGaloisRepresentations §2.10 at this head | §2.10 proves restriction for semistability; §3.8 proves restriction only for geometricity | attribution overstated | C02 |
| headline `potentiallyMultiplicativeTwistReduction` | elaboration | file unchanged since the merge base; one `sorry` warning at line 70, exit 0 | unchanged | none |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.8 | ArithmeticGaloisRepresentations §1.5 | yes (line 535 at this head; on main) | yes: finitely many objects and maps descend to one finite coefficient field | |
| 3.8 | ArithmeticGaloisRepresentations §2.2 | yes (line 1514; on main) | yes: `I_L = I_K` for unramified `L/K`; `Ram(ρ⊗ρ') ⊆ Ram ρ ∪ Ram ρ'`, `Ram(ρ^∨) ⊆ Ram ρ`, quotients | |
| 3.8 | ArithmeticGaloisRepresentations §2.10 | yes (line 2294; added by this pull request) | yes: *IsSemistable*, *IsPotentiallySemistable*, restriction to `G_{F'}`, descent for `ℚ̄_ℓ`, the `η` Check | its needs line cites no PadicHodgeTheory section |
| 3.8 | ArithmeticGaloisRepresentations §5.13a | yes (line 3799; added by this pull request) | yes: *IsGeometric* linear and `G`-valued (every `r`); Checks on `⟨χ_ℓ⟩^s` and finite image | names §3.8 as downstream only |
| 3.8 | ReductiveGroups Layer 1 | yes (on main) | yes: regular representation `(g·f)(x) = f(xg)`, faithful = closed immersion, Milne Thm 4.14 cited there | |
| Layer 3 Dependencies | the same five | yes | yes | |
| From ReductiveGroups | Layer 1 | yes | yes | |
| From ArithmeticGaloisRepresentations | §§1.5, 2.2, 2.10, 5.13a | yes | yes, apart from the attribution of C02 | |

- Changed passages read: §3.8 (lines 719–729), Layer 3 Dependencies (line 737), Scope (line 1540), contracts From ReductiveGroups (line 1617) and From ArithmeticGaloisRepresentations (line 1633); own sections §§3.1 and 3.3 read for what §3.8 uses (admissible tensor category with subobjects and quotients; de Rham functor commutes with finite extension). The README at the merge base has 10 layers; none removed or retitled, no item removed; `Suggested.lean` unchanged.
- Source locators checked against the text: 1 (milne line 3966, Theorem 4.14, printed p. 88; Corollary 4.13 at line 3961). The diff adds no locator; the README flags none as unverified; no seeded-sample target lies in the changed or affected text.
- Cross-roadmap citations resolved: 5 from §3.8, two of them to sections this pull request adds to ArithmeticGaloisRepresentations; that roadmap names PadicHodgeTheory §3.8 only as a downstream consumer, so no cycle.
- Library at the pins: no Galois-representation carrier, `B_st` or de Rham predicate; §3.8 is not statable and is not a headline.
- Automatic checks: all passed. Dependency check output: `depcheck: 27 roadmaps, 135 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration: `lake env lean` on `Suggested.lean`: one warning, `declaration uses sorry` at line 70, exit 0.
- Overlaps: two other open pull requests (#4856, #4629) conflict textually in this README; the description lists both under "Also changed by", with the rule that the second to merge rebases. No id dropped in either direction.
- The pull request's text: read at its live body; the PadicHodgeTheory row and the ArithmeticGaloisRepresentations bullet agree with this head apart from C03; every path changed outside the folder lies in a folder the pull request lists as its own.

Downstream use: not run (a review of the change); §3.8 is not one of the roadmap's headline statements.

Overlap check: read FiniteFlatGroupsAndIntegralPadicHodgeTheory, PhiGammaModulesAndIwasawaCohomology, CohomologyComparisons, PadicPeriodRings and ArithmeticGaloisRepresentations; the semistable and geometric predicates are owned by ArithmeticGaloisRepresentations §§2.10 and 5.13a, their global stability by PadicHodgeTheory §3.8 (handed here explicitly by the supplier); nothing else shared.

Source independence: changed passages only; 8 passages compared (the §3.8 statement, its needs line, three Checks, the Dependencies, Scope and two contract sentences) with 1 source (milne, Theorem 4.14 and its proof), none shared beyond what the mathematics forces; largest share of the README's locators BC (Brinon–Conrad), unchanged by the diff; arrangement not compared, the diff adding, removing or reordering no layer.

Research link: The headlines are the de Rham comparison with coefficients (Scholze 2013) and the crystalline and semistable comparisons (BMS1, 2018, among the sources); §3.8 adds the tensor stability of the global semistable and geometric conditions of Fontaine–Mazur type defined in ArithmeticGaloisRepresentations. Rests on the README's Summary and References.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
