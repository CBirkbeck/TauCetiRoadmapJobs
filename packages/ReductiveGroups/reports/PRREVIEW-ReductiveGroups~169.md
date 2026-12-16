# Review of ReductiveGroups (pull request #6682 at 83f1db7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 71 changed lines since `1d377aa`. We opened at the pin all 21 Tau Ceti declarations the new lines name and compared each parenthetical with its hypotheses; all match. We also checked the Mathlib names in Layer 7d, the corrected Milne locator (§19.b, p. 400 is right, since §19.a ends on p. 399), the other locators of §6.1, and the biset convention of Layer 7d against Dudas–Michel Example 9.1(b) and `TauCeti.BalancedProduct`. There is no finding. Accepted with four small corrections and no format notes, none blocking. Two are about how this pull request sits beside other open work: no merge order is given with #4629, which edits the same lines, and ArithmeticDynamics in #6303 states the same biset definition. Two are on untouched text: the Weil restriction record, and a §6.1 sentence that needs "reductive". Nothing is left for a human to decide.

## C01 — The description gives no order with #4629, whose head makes the same corrections on the same lines of this README

The two heads conflict in `TauCetiRoadmap/ReductiveGroups/README.md`, so one of them has to be rebased on the other and drop its duplicate hunks, and a reader of either description cannot tell which. At its head, #4629 rewrites the supplier-contract lines 398–405 word for word as this pull request does. It also splits Layer 5 into §§5.1–5.3, each with its own *In Tau Ceti* line for the solvable and radical items. It makes the same §19.a → §19.b correction in §6.1 and adds a longer *In Tau Ceti* line to §9D.9. The description already states the order with #6303 ("this can merge first"). One more sentence would do, for example: "#4629 is rebased on this pull request and keeps only its sectioning of Layer 5", or the reverse if that is the intended order.

## C02 — The biset definition added to Layer 7d is stated again, with the same convention, in ArithmeticDynamics §§5.36a–5.36b of #6303, and neither text cites the other

Once both pull requests have merged, a reader finds the same notion defined in two roadmaps. No stated result is affected, because both texts take the object from the library: Mathlib's `MulAction G X`, `MulAction Hᵐᵒᵖ X` and `SMulCommClass G Hᵐᵒᵖ X` for the biset, and `TauCeti.BalancedProduct` for the product. Both use the action `h ⋆ x = x·h⁻¹` through `MulEquiv.inv'` and `MulAction.compHom`, so both identify `(x·h, y)` with `(x, h·y)`. Compare README lines 3742–3749 with ArithmeticDynamics §5.36a and §5.36b at the head of #6303. A roadmap on `main` cannot cite a section that is still in an open revision, so the paragraph is the right text for now. ArithmeticDynamics comes earlier in the merge order. The natural place to settle this is therefore #6303, which still carries this ReductiveGroups hunk: there the Layer 7d definition could become a citation of ArithmeticDynamics §§5.36a–5.36b, with a matching supplier contract. One name for the product would also help. Layer 7d says "fiber product `X ×_H Y`" and ArithmeticDynamics says "tensor product `B ⊗_H C`".

## C03 — Untouched text: the supplier contract on Weil restriction (README lines 419–421) and the second paragraph of §9D.9 read as if Tau Ceti had not shown `Res_(K/k) 𝔾_m` pseudo-reductive and non-reductive, but the pinned library proves both

The new *In Tau Ceti* line of §9D.9 stops after the first paragraph. A reader therefore takes "Prove it pseudo-reductive and not reductive" in the second paragraph as open. The sentence at lines 419–421 ("Neither pseudo-reductivity nor the failure of reductivity … is proved there") is true only of the module `RingTheory/WeilRestriction/Basic.lean`. At the pin, `Algebra/AlgebraicGroup/MultiplicativeGroup/WeilRestriction/PseudoReductive.lean` proves:

- `TauCeti.Algebra.WeilRestriction.pseudoReductive_multiplicativeGroup`, for every finite `K/k`;
- `TauCeti.Algebra.WeilRestriction.not_reductive_multiplicativeGroup_of_isPurelyInseparable`, for finite purely inseparable `K/k` with `1 < [K:k]`;
- `TauCeti.Algebra.WeilRestriction.not_pseudoReductive_baseChange_multiplicativeGroup_of_isPurelyInseparable`, the same group over `k̄`.

For a separate pull request: name these on an *In Tau Ceti* line after the second paragraph of §9D.9, and replace the sentence at lines 419–421 with one that names the module that proves them. `TauCeti.FiniteTypeCommHopfAlgCat.unipotentRadicalDefiningIdeal_baseChange_le`, the inseparable inclusion asked for in §9D.9's first paragraph, could join the new line too.

## C04 — Untouched text: in §6.1 (line 2687), "over a perfect field the radical is `(Z(G)_red)°`" follows a sentence about an arbitrary smooth connected `G`, but it holds only for reductive `G`

Read as written, the target is false. For the Borel subgroup `B₂ ⊂ GL₂` over `ℚ`, `R(B₂) = B₂` has dimension 3, while `Z(B₂)` is the scalar `𝔾_m`, so `(Z(B₂)_red)°` has dimension 1. Milne states the identification for reductive groups (Corollary 17.62(b), p. 372, and the opening of "Reductive algebraic groups" in §19.b, p. 400, which is the locator this pull request corrects). For a separate pull request: "Prove that for a reductive `G` over a perfect field the radical is `(Z(G)_red)°`".

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contracts and §9D.9: pseudo-reductive ⇔ reductive over a perfect field (`…_iff_reductive`) | `k = 𝔽_p(t)`, `K = k(t^{1/p})`, `G = Res_(K/k) 𝔾_m`; `k = ℚ`, `Res_(ℚ(i)/ℚ) 𝔾_m` | imperfect: `R_(u,k) = e`, `R_u(G_k̄)` of dimension `p − 1`, so pseudo-reductive and not reductive; over `ℚ` a torus, both hold | needs perfect `k`; pin has `[PerfectField k]` | none |
| `reductive_coinvariants_unipotentRadical`, perfect field | `B₂/ℚ`; `Res_(K/k) 𝔾_m` over imperfect `k` | `B₂/U₂ ≅ 𝔾_m²`, reductive; for the Weil restriction, `G/R_(u,k)G = G`, not reductive | needs perfect `k`; pinned with it | none |
| `pseudoReductive_coinvariants_unipotentRadical`, any field | `G = 𝔾_a` over `𝔽_p(t)` | `R_(u,k) = 𝔾_a`; the quotient is the trivial group: smooth, connected, trivial radical | holds | none |
| `TauCeti.BalancedProduct`, `mk_eq_mk_iff` | `H = ℤ/2` swapping `E = {a, b}`, trivial on `A = {0, 1}` | 4 pairs, 2 classes; `mk a 0 = mk b 0` with `h` = swap (`h·b = a`, `h·0 = 0`); `mk a 0 ≠ mk a 1` | as stated | none |
| Layer 7d: `X ×_H Y` with `h ⋆ (x, y) = (x·h⁻¹, h·y)` | regular `S₃` for `X`, `Y`, `H`; the action without the inverse | 36 pairs, 6 classes, `[x, y] ↦ xy` bijective; `h = (12)`, `h′ = (23)`: `x·hh′ ≠ x·h′h`, so no action without the inverse | inverse needed and present | none |
| Layer 7d piece map on the new product | `GL₂(𝔽₂) ≅ S₃`, `L = M = T`, `x = 1, w` | `(l·h, m′)` and `(l, h·m′)` both give `U·l·h·m′·x·V`; `U\G/U` has 2 double cosets (`U`, and `UwU` of size 4) = `2(q − 1)²` | consistent | none |
| Layer 5: derived-series criterion (reduced, finite type, `k̄`) | `𝔾_m ⋉ 𝔾_a`; `SL₂` | `D¹ = 𝔾_a`, `D² = e`, points solvable; `Dⁿ(SL₂) = SL₂` for all `n`, `SL₂(k̄)` perfect: both sides false | matches pin | none |
| `isIso_productMapOfNormal_unipotentRadical_of_torus` | `B₂/k̄`, `T` diagonal; `T′` scalars | `dim Lie T = 2 = dim Lie(B₂/U₂)`, `U₂ ⋊ T ≅ B₂`; `T′`: `1 < 2`, `U₂·T′` of dimension 2, not 3, excluded | README wording exact | none |
| `torus_…_of_perfectField`, `baseChange…_of_perfectField` | `B₂/ℚ`; `Res_(K/k) 𝔾_m` (commutative, imperfect `k`) | `B₂/U₂` torus, `U₂` stable under `ℚ → ℂ`; for the Weil restriction, `G/G_u = G` is no torus, `G_u = e` over `k` but of dimension `p − 1` over `k̄` | perfect `k` needed; present | none |
| `baseChange…_of_torus` (any field) | Weil restriction above | hypothesis fails (`G/G_u` not a torus), consistent with non-commutation | holds | none |
| Separable base change: `baseChangeHopfIdeal_unipotentRadicalDefiningIdeal`, `unipotentRadicalCoinvariantsBaseChangeIso`, `pseudoReductive….baseChange_iff` | Weil restriction to `k^sep` and to `k̄` | `K ⊗ k^sep` a field, purely inseparable over `k^sep`: radical stays `e`; over `k̄` dimension `p − 1`, pseudo-reductivity lost (pinned) | "separable algebraic only" exact | none |
| §6.1 locator Milne §19.b, p. 400 | `GL_n`; `SL_n` with `n = m·p^r`; `B₂` | `R(GL_n) = 𝔾_m = Z`; `SL_n`: `Z = μ_n`, `(Z_red)° = e = R` (Milne 19.6); `B₂`: `R = B₂`, dim 3 against 1 | locator right; scope of untouched sentence needs "reductive" | C04 |
| Seeded sample §6.1, other locators | Milne iAG2017 pages | 6.44, 6.46 p. 135 (line 5743); 19.1 p. 397, 19.2, 19.5 p. 398, 19.13 p. 400; 19.10 p. 400; 17.62(b)–(c) pp. 372–373 (line 15331); Conrad RGS 3.3.4 p. 98 (line 4072) | all at their pages | none |
| Layer 5 locators (items with new *In Tau Ceti* lines) | Milne pages | 16.33 pp. 335–336, (d) on p. 336 (line 13793); 17.94(a) p. 382 (line 15730); 19.9 p. 399, 19.11 p. 400 | all at their pages | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 7d, biset paragraph and *Needs:* (lines 3742–3749, 3776–3778) | Tau Ceti `TauCeti.BalancedProduct`, `TauCeti.BalancedProduct.mk_eq_mk_iff` | yes, `TauCeti/Topology/Covering/BalancedProduct/Basic.lean` | yes: quotient by `MulAction.orbitRel H (E × A)`; classes equal iff `∃ g, g•e′ = e ∧ g•a′ = a` | no other roadmap cited |
| the same | Mathlib `MulAction`, `MulOpposite`, `SMulCommClass`, `MulAction.compHom`, `MulEquiv.inv'` | yes (`Algebra/Group/Action/Hom.lean`, `Algebra/Group/Equiv/Opposite.lean`) | yes: `MulEquiv.inv' G : G ≃* Gᵐᵒᵖ`; `compHom` pulls an action back along a monoid hom | none |
| Supplier contract, Balanced products (lines 660–666) | Tau Ceti, same declarations | yes | yes | none |
| Layer 5 and §9D.9 *In Tau Ceti* lines | 14 Tau Ceti declarations | yes (`PseudoReductive/`, `Solvable/`, `Unipotent/Radical/` under `TauCeti/Algebra/AlgebraicGroup/`) | yes, with the hypotheses each parenthetical gives | none |

- Changed sections cite no other roadmap; the change drops no id, layer or item (headings and Lean declarations unchanged; the pseudo-reductive equality moves from the pinned-basics list of §9D.9 to its *In Tau Ceti* line).
- Source locators read in the text: 19 (Milne iAG2017: 13; Dudas–Michel: Example 9.1(b), Theorem 9.6 p. 37, Lemmas 9.9–9.11 pp. 38–39; Conrad RGS: 1).
- Library declarations opened at the pins: 21 Tau Ceti, 5 Mathlib.
- Overlaps resolved: #4629 and #6303 read at their heads (ReductiveGroups README at #6303 is identical to this head); closest roadmaps on `main` share none of the changed objects.
- Dependency check: `depcheck: 37 roadmaps, 150 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean` (unchanged by this pull request): 13 `sorry` warnings, no error; its elaborated signatures show no lost binder.
- Added lines: no hidden or bidirectional character, no machine path, no pull-request number; no change outside the pull request's own folders.
- Downstream-use check not run (review of a change); headline theorems of `Suggested.lean` untouched by the change.

Overlap check: read GroupSchemesOverABase, ChevalleyGroups, RootSystems, FlagVarieties and CohomologyOfGroupSchemesAndCurrentAlgebras; none shares the changed objects (pseudo-reductive theory, unipotent-radical base change, bisets). Searched every open head for bisets: ArithmeticDynamics §§5.36a–5.36b (#6303) states the same definition. Neither is on `main`, and ArithmeticDynamics is earlier in the merge order (C02).

Source independence: changed passages only: 7 passages compared with 3 sources (Milne iAG2017, Dudas–Michel lectures, Conrad RGS), none shared beyond forced notation; largest share Milne (113 mentions, the most of any source in the README); contents not compared again, since the change adds, removes and reorders no layer.

Research link: the README's Downstream consumers name p-adic representation theory of `G(K)`, automorphic forms and the Langlands programme. The changed passages concern the unipotent radical and pseudo-reductive groups (Conrad–Gabber–Prasad 2015; Milne 2017, Ch. 19) and the Mackey formula for Harish-Chandra induction (Dudas–Michel 2015, §9). This rests on the README and those sources.

## Not verifiable

- none: every locator in the changed and affected passages was read in its text.

## Source issues

- none

## For the human reviewers

- none
