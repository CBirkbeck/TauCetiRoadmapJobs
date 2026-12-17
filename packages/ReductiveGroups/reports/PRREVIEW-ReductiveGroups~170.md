# Review of ReductiveGroups (pull request #6682 at 83f1db7)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 71 changed lines since `1d377aa`. Every Tau Ceti and Mathlib declaration the new lines name was opened at the pins and its hypotheses compared with the README's parenthetical; the Milne and Dudas–Michel locators of the changed passages were read in the texts; the biset convention of Layer 7d was computed on `S₃`. There is no finding. Accepted with two small corrections and no format notes, none blocking: the description does not say how the three conflicts with `main` in this folder are resolved (at each of them `main` has the longer and, in §6.1, the correct text), and the biset definition of Layer 7d is also stated in ArithmeticDynamics §§5.36a–5.36b. Nothing is left for a human to decide.

## C01 — The description reports three conflicts with `main` in this README but not their resolution; at each one `main`'s side is this branch's text with a further correction, and taking the branch's side in §6.1 would put a false sentence back

The description says "in ReductiveGroups `main` has changed three of those passages further, and they conflict with this branch", and gives a resolution only for FactorRigidity ("taking this branch's side"). A reader who applies that rule here undoes three corrections. A trial merge of this head with `main` (`e3eb9d9`) conflicts at exactly three places:

- §6.1: the branch has "Prove that over a perfect field the radical is `(Z(G)_red)°`" after a sentence about an arbitrary smooth connected `G`; `main` has "for a reductive `G` over a perfect field". The branch's sentence is false as read: for the Borel subgroup `B₂ ⊂ GL₂` over `ℚ`, `R(B₂) = B₂` has dimension 3 and `(Z(B₂)_red)° = 𝔾_m` has dimension 1. (The sentence is untouched by this pull request; it conflicts because the §19.b locator two lines below is changed.)
- Layer 7d, the end of the biset paragraph: `main` adds "prove that these two actions are well defined on the classes and commute".
- §9D.9, the *In Tau Ceti* line: `main` adds `TauCeti.FiniteTypeCommHopfAlgCat.unipotentRadicalDefiningIdeal_baseChange_le`.

Outside these three places every line this branch changes is already on `main` word for word, so with `main`'s side taken the folder has no difference from `main`. The description would be right with, for example: "In ReductiveGroups the three conflicts are resolved by taking `main`'s side; the folder then equals `main`, and the bullet below describes text that is already there." `main` also carries the Weil-restriction record (`TauCeti.Algebra.WeilRestriction.pseudoReductive_multiplicativeGroup` and `…not_reductive_multiplicativeGroup_of_isPurelyInseparable` in the supplier contract and in §9D.9) that this head still lacks; that text is untouched here and comes with the merge.

## C02 — The biset definition of Layer 7d is stated, with the same convention, in ArithmeticDynamics §§5.36a–5.36b on `main`, and neither roadmap cites the other

A reader finds one notion defined in two roadmaps under two names: Layer 7d says "fiber product `X ×_H Y`", ArithmeticDynamics says "tensor product `B ⊗_H C`". No stated result is affected, since both take the carriers from the libraries (`MulAction G X`, `MulAction Hᵐᵒᵖ X`, `SMulCommClass G Hᵐᵒᵖ X`; `TauCeti.BalancedProduct` with `h ⋆ x = x·h⁻¹` through `MulEquiv.inv'` and `MulAction.compHom`) and both identify `(x·h, y)` with `(x, h·y)`. ArithmeticDynamics is on `main` and does not cite ReductiveGroups, so Layer 7d could cite ArithmeticDynamics §§5.36a–5.36b for the definition and for the `(G, K)`-biset structure of the product, with a line under the supplier contracts, and keep only the sentence fixing its notation `X ×_H Y`. This would be a change to the text as it now is on `main`, where the same paragraph stands.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| Contracts, §9D.9: pseudo-reductive ⇔ reductive over a perfect field | `G = Res_(K/k) 𝔾_m`, `k = 𝔽_p(t)`, `K = k(t^(1/p))`; `Res_(ℚ(i)/ℚ) 𝔾_m` | imperfect: `R_(u,k) = e`, geometric unipotent radical of dimension `p − 1`; over `ℚ` a torus of rank 2, both properties hold | perfect needed; pin has `[PerfectField k]` (`PseudoReductive/Basic.lean`) | none |
| `reductive_coinvariants_unipotentRadical` over a perfect field | `B₂/ℚ`; the Weil restriction above | `B₂/U₂ ≅ 𝔾_m²` reductive; Weil restriction: quotient by `R_(u,k) = e` is `G`, not reductive | perfect needed; pinned with `[PerfectField k]`, smooth, geometrically connected | none |
| `pseudoReductive_coinvariants_unipotentRadical`, every field | `𝔾_a` over `𝔽_p(t)` | radical `𝔾_a`, quotient trivial: smooth, connected, radical trivial | holds; pin asks smooth and geometrically connected only | none |
| Layer 5: derived-series criterion | `𝔾_m ⋉ 𝔾_a`; `SL₂` | `D¹ = 𝔾_a`, `D² = e`, solvable; `Dⁿ(SL₂) = SL₂`, `SL₂(k̄)` perfect: both sides false | pin: `[IsAlgClosed k] [Algebra.FiniteType k H] [IsReduced H]`, as the README says | none |
| `isIso_productMapOfNormal_unipotentRadical_of_torus` | `B₂/k̄` with `T` diagonal; `T′` scalars | `dim Lie T = 2 = dim Lie(B₂/U₂)`, `U₂ ⋊ T = B₂`; `T′`: `1 < 2`, `U₂·T′` of dimension 2 ≠ 3, excluded by the rank hypothesis | README's "Lie algebra at least as large" is the pinned `finrank` hypothesis | none |
| `torus_…_of_perfectField`, `baseChange…_of_perfectField`, `…_of_torus` | `B₂/ℚ`; Weil restriction (commutative, so solvable) over imperfect `k` | `B₂/U₂` torus, `U₂` stable under `ℚ → ℂ`; Weil restriction: `G/G_u = G` not a torus, `G_u = e` over `k`, dimension `p − 1` over `k̄` | perfect (or torus quotient) needed; both present at the pin | none |
| Separable base change: `baseChangeHopfIdeal_unipotentRadicalDefiningIdeal`, `unipotentRadicalBaseChangeIso`, `unipotentRadicalCoinvariantsBaseChangeIso`, `pseudoReductive….baseChange_iff` | Weil restriction to `k^sep` and to `k̄` | `K ⊗ k^sep` a field: radical stays `e`; over `k̄` local with nilradical of dimension `p − 1`: radical grows | "separable algebraic only" exact; pin has `[Algebra.IsSeparable k K]` | none |
| `TauCeti.BalancedProduct`, `mk_eq_mk_iff` | `H = ℤ/2` swapping `E = {a, b}`, trivial on `A = {0, 1}` | 4 pairs, 2 classes; `mk a 0 = mk b 0` via the swap (`h·b = a`, `h·0 = 0`); `mk a 0 ≠ mk a 1` | pin: `∃ g, g • e' = e ∧ g • a' = a`, as the README says | none |
| Layer 7d: `X ×_H Y`, `h ⋆ (x, y) = (x·h⁻¹, h·y)` | `X = Y = H = S₃` regular; the rule without the inverse | free action, 36/6 = 6 classes, `[x, y] ↦ xy` a bijection onto `S₃`; without inverse `x·(hh′)` against `x·(h′h)` differ for `h = (12)`, `h′ = (23)`: not a left action | inverse needed and present | none |
| Layer 7d piece map on that product | `G = GL₂(𝔽₂)`, `L = M = T` | `(l·h, m′)` and `(l, h·m′)` both go to `U·l·h·m′·x·V`: well defined on classes | consistent | none |
| §6.1 locator, Milne §19.b, p. 400 (seeded sample 6.1) | `GL_n`; `B₂` | `R(GL_n) = 𝔾_m = (Z_red)°`; `B₂`: 3 against 1; "Reductive algebraic groups" stands on printed p. 400, §19.a ends p. 399 | locator right; untouched sentence needs "reductive" (corrected on `main`) | C01 |
| Layer 5 locators beside the new *In Tau Ceti* lines | Milne iAG2017 | Theorem 16.33 pp. 335–336 (`milne` line 13793); Remark 17.94(a) (line 15730); Proposition 19.9 p. 399 (line 16386), 19.11 p. 400 (line 16405) | at their places | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 7d, biset paragraph and *Needs:* | Tau Ceti `TauCeti.BalancedProduct`, `TauCeti.BalancedProduct.mk_eq_mk_iff` | yes, `TauCeti/Topology/Covering/BalancedProduct/Basic.lean` | yes: quotient by `MulAction.orbitRel G (E × A)`; equality of classes as stated | no other roadmap cited |
| the same | Mathlib `MulAction`, `MulOpposite`, `SMulCommClass`, `MulAction.compHom`, `MulEquiv.inv'` | yes (`Algebra/Group/Action/Hom.lean`, `Algebra/Group/Equiv/Opposite.lean`) | yes: `MulEquiv.inv' G : G ≃* Gᵐᵒᵖ` | none |
| Supplier contract "Balanced products" | Tau Ceti, the same two declarations | yes | yes | none |
| Layer 5, §9D.9 and contract lines | 17 Tau Ceti declarations under `TauCeti/Algebra/AlgebraicGroup/` (`PseudoReductive/`, `Solvable/`, `Unipotent/Radical/`) | yes, each | yes, with the hypotheses each parenthetical gives | none |

- Changed sections cite no other roadmap. No heading, layer, item or Lean declaration is removed; the pseudo-reductive equality moves within §9D.9 from the pinned-basics sentence to the *In Tau Ceti* line.
- Source locators read in the text: 8 (Milne iAG2017: §19.b, 16.33, 17.94(a), 19.9, 19.11, 17.62; Dudas–Michel: Example 9.1, Theorem 9.6 with Lemmas 9.9 and 9.11).
- Library declarations opened at the pins: 19 Tau Ceti, 2 Mathlib (`MulEquiv.inv'`, `MulAction.compHom`).
- Dependency check: `depcheck: 38 roadmaps, 141 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` (unchanged by this pull request): 13 `sorry` warnings, no error; its elaborated signatures show no lost binder.
- The worker's automatic checks all passed. Added lines hold no hidden or bidirectional character, no machine path and no pull-request number; nothing is changed outside the pull request's own folders.
- Previous review (same head): no finding. Its remark on the order with #4629 is answered by the description's shared-folders paragraph (whichever merges second is rebased); its two remarks on untouched text (Weil-restriction record, "reductive" in §6.1) are corrected on `main` and arrive with the merge (C01); its remark on bisets is C02.
- Trial merge with `main` at `e3eb9d9`: three conflicts in this README, listed in C01. Downstream-use check not run (review of a change).

Overlap check: read GroupSchemesOverABase (pseudo-reductive groups out of scope there), ChevalleyGroups, RootSystems, FlagVarieties and CohomologyOfGroupSchemesAndCurrentAlgebras; none shares the changed objects. Bisets: ArithmeticDynamics §§5.36a–5.36b on `main` states the same definition (C02); the carriers are the libraries' in both.

Source independence: changed passages only: 6 passages compared with 2 sources (Milne iAG2017, Dudas–Michel), none shared beyond forced notation; largest share Milne iAG2017; contents not compared, since the change adds, removes and reorders no layer.

Research link: the changed passages record the unipotent radical and pseudo-reductive groups (Milne 2017, Ch. 19; Conrad–Gabber–Prasad, Pseudo-reductive Groups, 2nd ed.) and the Mackey formula for Harish-Chandra induction (Dudas–Michel, §9); the README's Downstream consumers name representation theory of `G(K)` and automorphic forms. Rests on the README and those two texts.

## Not verifiable

- none: every locator in the changed and affected passages was read in its text.

## Source issues

- none

## For the human reviewers

- none
