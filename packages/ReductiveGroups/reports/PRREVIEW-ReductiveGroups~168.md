# Review of ReductiveGroups (pull request #6303 at e8f9cfb)

**Verdict:** accepted

**Summary.** An incremental re-review of the 82 lines changed since `6be1d50`, and a check of the pull request's title and description against this head. The change applies the four small corrections of the previous review: the perfect-field hypotheses of the two pinned theorems, *In Tau Ceti* lines in Layer 5 and 9D.9, and the Milne locator in Layer 6. It also replaces the ArithmeticDynamics supplier by a definition of bisets and their product from Mathlib and `TauCeti.BalancedProduct`. We opened all 13 Tau Ceti declarations and both Mathlib definitions that the new lines name and compared each parenthetical with its hypotheses at the pin; all match, and the convention `h ⋆ x = x·h⁻¹` gives the identification Layer 7d uses. There is no finding. Accepted, with three small corrections and no format notes, none blocking: one on the biset definition now stated in two roadmaps of this pull request, two on untouched text. Nothing is left for a human to decide.

## C01 — The biset definition of Layer 7d and ArithmeticDynamics §§5.36a–5.36b, both added by this pull request, state the same object and neither cites the other

After the merge a reader finds the notion defined twice, under two names ("fiber product `X ×_H Y`" in Layer 7d, lines 3742–3749; "tensor product `B ⊗_H C`" in ArithmeticDynamics §5.36b). No stated result is affected: both texts take the biset from Mathlib's `MulAction G X`, `MulAction Hᵐᵒᵖ X` and `SMulCommClass G Hᵐᵒᵖ X`, the product from `TauCeti.BalancedProduct`, and the action `h ⋆ x = x·h⁻¹` through `MulEquiv.inv'` and `MulAction.compHom`, so both identify `(x·h, y)` with `(x, h·y)`. One clause of Layer 7d does rest on more than the library: "`G` acts on it through `X` and `K` through `Y`". The right action is `TauCeti.BalancedProduct.mapRight`; the left action on the product is not in the library in this generality, and its well-definedness is the first API bullet of ArithmeticDynamics §5.36b.

Either of two one-line changes would settle it: a clause in Layer 7d saying that the product is the tensor product of ArithmeticDynamics §5.36b, which supplies the `(G, K)`-biset structure (ArithmeticDynamics is on main and earlier in the merge order, and the description would then drop "it does not depend on ArithmeticDynamics"); or, keeping Layer 7d independent, "prove that both actions are well defined on the classes" added to the sentence at line 3749.

## C02 — Untouched text: the supplier contract on Weil restriction (lines 419–421) and the second paragraph of 9D.9 read as if `Res_(K/k) 𝔾_m` were not yet shown pseudo-reductive and non-reductive, but the pinned Tau Ceti proves both

The new *In Tau Ceti* line of 9D.9 stands after the first paragraph, so a reader takes "Prove it pseudo-reductive and not reductive" in the second as open, and lines 419–421 say that neither "is proved there". At the pin, `Algebra/AlgebraicGroup/MultiplicativeGroup/WeilRestriction/PseudoReductive.lean` has `TauCeti.Algebra.WeilRestriction.pseudoReductive_multiplicativeGroup` (every finite `K/k`) and `TauCeti.Algebra.WeilRestriction.not_reductive_multiplicativeGroup_of_isPurelyInseparable` (finite purely inseparable `K/k` with `1 < [K:k]`).

The change: an *In Tau Ceti* line naming the two after the second paragraph of 9D.9, and at lines 419–421 a sentence naming the module that proves them. `TauCeti.FiniteTypeCommHopfAlgCat.unipotentRadicalDefiningIdeal_baseChange_le`, already cited in Layer 5 for the inclusion along an arbitrary extension, could join the first line of 9D.9, whose paragraph asks for that inclusion.

## C03 — Untouched text: in 6.1 (line 2687), "over a perfect field the radical is `(Z(G)_red)°`" follows a sentence about an arbitrary smooth connected `G`, and holds only for reductive `G`

Read with the subject of the sentence before it, the target is false: for the Borel subgroup `B₂ ⊂ GL₂` over `ℚ`, `R(B₂) = B₂` has dimension 3, while `Z(B₂)` is the scalar `𝔾_m`, of dimension 1. Milne states the identification for reductive groups (Corollary 17.62(b), p. 372; "Reductive algebraic groups" in §19.b, p. 400, the locator this pull request corrects in the next sentence). The smallest change: "Prove that for a reductive `G` over a perfect field the radical is `(Z(G)_red)°`".

## Previous findings

The previous review, of `6be1d50`, had no finding. Its small corrections:

- C01 — repaired: the contract subsection it concerned is withdrawn; the description now reads "takes the product from Tau Ceti's `TauCeti.BalancedProduct` … which its supplier contracts for Tau Ceti now list; it does not depend on ArithmeticDynamics". The withdrawal leaves C01 above.
- C02 — repaired: "`TauCeti.pseudoReductiveCommHopfAlgProperty_iff_reductive` (equality over a perfect field) … (over a perfect field the same quotient is reductive)" (lines 398–402); the sentence on the module is gone; Layer 5 and 9D.9 name both theorems.
- C03 — repaired: all five declarations stand on *In Tau Ceti* lines (Layer 5, lines 2509–2519 and 2541–2548; 9D.9, lines 5821–5826), each with the case that is pinned.
- C04 — repaired: "Milne, §19.b, p. 400" (line 2689).

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Layer 7d: `X ×_H Y` is the orbit quotient of `h ⋆ (x, y) = (x·h⁻¹, h·y)` and identifies `(x·h, y)` with `(x, h·y)` | action law; `h ⋆ (x·h, y)`; `mk_eq_mk_iff` with `e′ = x·h`, `e = x` | `(h₁h₂) ⋆ x = x·h₂⁻¹·h₁⁻¹ = h₁ ⋆ (h₂ ⋆ x)`; `h ⋆ (x·h, y) = (x, h·y)`; `MulEquiv.inv'` is `g ↦ op g⁻¹` | left action; identification holds | none |
| Layer 7d: the inverse is needed (wrong variant `h ⋆ x = x·h`) | `S₃`; cyclic group of order 3 | `S₃`: `x ↦ x·h` reverses products, no left action; `C₃`: orbit relation has classes the fibres of `x⁻¹y`, not of `xy` | wrong variant excluded by `MulEquiv.inv'` | none |
| Layer 7d: piece map `(l, m′) ↦ U^F·l·m′·x·V^F` on the product so defined | `h ∈ (L∩xMx⁻¹)^F` | `(l·h⁻¹, h·m′) ↦ U^F·l·h⁻¹·h·m′·x·V^F = U^F·l·m′·x·V^F` | constant on orbits | none |
| Layer 7d, count | `GL₂(𝔽_q)`, `L = M = T`, `x = 1, w`; `q = 2, 3` | `T^F ×_{T^F} T^F ≅ T^F` by `(x, y) ↦ xy`: `(q−1)²` each; `U^F\G^F/U^F`: 2 for `q = 2` (6 = 2 + 4), 8 for `q = 3` | 2 = 2, 8 = 8 | none |
| Layer 7d: `G` and `K` act on the product | left `g·[x, y] = [g·x, y]` against `h ⋆` | `g·(x·h⁻¹) = (g·x)·h⁻¹` by `SMulCommClass`; right action is `mapRight`; left action not a library declaration | true; one input uncited | C01 |
| Contracts: `mk_eq_mk_iff` | signature at the pin | `mk G e a = mk G e' a' ↔ ∃ g, g • e' = e ∧ g • a' = a` | as the README says | none |
| Contracts, Layer 5, 9D.9: the two perfect-field theorems | signatures at the pin | both take `[PerfectField k]`; quotient theorem also `[Algebra.Smooth k G]` and geometric connectedness | as the README now says | none |
| Layer 5 solvable item, *In Tau Ceti* | 5 signatures | derived series: `[IsAlgClosed k]`, finite type, reduced; complement: `[IsAlgClosed k]`, torus `J`, `finrank` inequality; `_of_perfectField`: any `K/k`; `_of_torus`: any field, smooth | parentheticals match | none |
| Layer 5 radical descent and 9D.9, *In Tau Ceti* | 6 signatures | all under `[Algebra.IsSeparable k K]`; `baseChange_iff` is an iff; isomorphisms are `def`s along separable algebraic `K/k` | "separable algebraic extensions only" is right | none |
| 6.1 locator Milne §19.b, p. 400 | Milne printed pp. 399–400 | "b. Reductive groups" opens on p. 399 (milne line 16369); p. 400 (line 16389) has "Reductive algebraic groups", 19.10, 19.11 | correct | none |
| 6.1: radical `(Z(G)_red)°` over a perfect field (untouched) | `B₂ ⊂ GL₂` over `ℚ` | `dim R(B₂) = 3`, `dim Z(B₂) = 1` | needs "reductive" | C03 |
| 9D.9: `Res_(K/k) 𝔾_m` (untouched) | 2 declarations at the pin | pseudo-reductive for finite `K/k`; not reductive for purely inseparable `K/k`, `1 < [K:k]` | proved, not named | C02 |

The rows for statements the change does not touch stand as in the previous review, of `6be1d50`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 7d, Mackey theorem (*Needs:*) and Dependencies | no other roadmap at this head (the citation of ArithmeticDynamics §§5.36a, 5.36b is withdrawn) | — | — | the needs are Mathlib and Tau Ceti declarations, all found at the pin; see C01 |

- Library declarations opened at the pin: 15 Tau Ceti (`PseudoReductive/Basic.lean`, `PseudoReductive/BaseChange.lean`, `Solvable/Derived/Series.lean`, `Solvable/UnipotentRadical/Basic.lean`, `Solvable/UnipotentRadical/PerfectField.lean`, `Unipotent/Radical/Descent.lean`, `Unipotent/Radical/Torus/Complement.lean`, `Unipotent/Radical/Torus/Quotient.lean`, `Topology/Covering/BalancedProduct/Basic.lean`, `MultiplicativeGroup/WeilRestriction/PseudoReductive.lean`) and 2 Mathlib (`MulEquiv.inv'` in `Mathlib/Algebra/Group/Equiv/Opposite.lean`, `MulAction.compHom` in `Mathlib/Algebra/Group/Action/Hom.lean`).
- Source locators checked against the text: 1 (Milne §19.b, p. 400), which lies in the sampled section 6.1; no other sampled section is in the changed text, and the README flags no locator as unverified.
- Dependency check: `depcheck: 37 roadmaps, 150 edges, 0 problem(s)`; no UPWARD or CYCLE line. No README line names ArithmeticDynamics, and ArithmeticDynamics at this head no longer names ReductiveGroups as a consumer.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ReductiveGroups/Suggested.lean` gives 13 `sorry` warnings and nothing else; no `set_option`; the pull request does not change the file. Automatic checks: all passed.
- Record: against the merge base the folder changes by 56 insertions and 15 deletions in `README.md`; no heading, layer or item is removed; 25 layers, all kept. The two *In Tau Ceti* lines of Layer 5 and that of 9D.9 follow statements that stay in full.
- Changes outside the folder: the diff against `main` outside the twelve folders the pull request owns and the SymplecticGeometry index is empty.
- Title and description: the ReductiveGroups bullet agrees with this head sentence by sentence (the biset sentence, the contract entry, the perfect-field corrections, the three *In Tau Ceti* lines, Milne §19.b); the list of 16 existing sections that gain a need no longer includes Layer 7d. No correction.
- Other open pull requests: #4629 conflicts with this head in `TauCetiRoadmap/ReductiveGroups/README.md` (it makes the same corrections on a Layer 5 it divides into sections); the description lists it under "Also changed by", for which it states that whichever merges second is rebased onto the first, so no remark is made. The other six merge cleanly.
- Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems, CohomologyOfGroupSchemesAndCurrentAlgebras, FlagVarieties; nothing shared with the changed text. Bisets and their product: Mathlib's action classes and `TauCeti.BalancedProduct` (library), with the API owned by ArithmeticDynamics §§5.36a–5.36b (C01); the linearization and the Mackey theorem by Layer 7d.

Source independence: changed passages only; 2 passages (the biset paragraph of Layer 7d, the *In Tau Ceti* line of the solvable item) compared with 3 texts (Dudas–Michel §9, Milne Theorem 16.33 and §19.b, ArithmeticDynamics §§5.36a–5.36b): nothing shared beyond notation and library names; largest share milne; contents not compared, since no layer is added, removed or reordered.

Research link: Layers 7c–7d are Harish-Chandra induction and restriction for finite reductive groups with their Mackey formula (Dudas–Michel 2015, Theorem 9.6), the basis of Harish-Chandra and Deligne–Lusztig theory; rests on the README and the Dudas–Michel text read.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
