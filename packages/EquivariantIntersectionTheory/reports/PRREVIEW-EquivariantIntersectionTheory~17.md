# Review of EquivariantIntersectionTheory (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 4 changed lines since `f141f54`. The change repoints the homotopy-invariance isomorphism `chow_affine_bundle`, used in 2.2, from SchemeAndStackFoundations §5.2 to the new §5.13, which owns it at this head. The citation is correct and introduces no cycle or upward edge. Nothing blocks. There are two small corrections and no format notes. The first: 2.1 also uses that isomorphism, and neither its *Needs:* line nor the three lists of what this roadmap takes from SchemeAndStackFoundations names §5.13. The second is in untouched text: the sentence under "Downstream consumers" is false on main. Nothing is left for a human to decide.

## C01 — 2.1 also uses `chow_affine_bundle`, but only 2.2 was repointed to §5.13

Section 2.1's *Needs:* line (line 346) now under-reports what its route uses, as do the three lists that sum up what this roadmap takes from SchemeAndStackFoundations. Someone who orders work by stated needs (for example StableReductionPartII, whose *Needs:* cites EquivariantIntersectionTheory §2.1 alone) would schedule 2.1 before §5.13.

2.1 proves that `A^G_i(X)` does not depend on `(V, U)` by Bogomolov's double fibration. That argument identifies the Chow groups of `X ×^G (U ⊕ V₁)` with those of `X ×^G U` because the first is a vector bundle over the second. Both cited proofs say this: Edidin–Graham 1998, proof of Definition-Proposition 1 (arXiv p. 6), and Totaro 1999, proof of Theorem 1.1. That identification is exactly `chow_affine_bundle`. At this head, SchemeAndStackFoundations §5.2 keeps only the surjectivity of `p^*` and gives the isomorphism to §5.13.

Adding §5.13 in four places would fix it:
- 2.1's *Needs:* line (`SchemeAndStackFoundations §§5.1, 5.2, 5.13`);
- the Layer 2 Dependencies sentence (line 445, `§§3.4, 5.1–5.6, 5.13`);
- the SchemeAndStackFoundations row of the ownership table (line 573);
- the SchemeAndStackFoundations paragraph of the supplier contracts (line 617), for example "§5.13, `chow_affine_bundle` (2.1, 2.2)".

## C02 — Untouched text: README, Downstream consumers (line 557): "No roadmap on main cites this one" is false on main

A reader is told that nothing depends on this roadmap. On main, seven roadmaps cite it:
- AbelianSchemesAndArithmeticModuli (§§1.1, 1.4);
- GroupSchemesOverABase (1.1, 1.3);
- MotivicStructuresInModuliOfCurves;
- RiemannHypothesisForDirichletLFunctions/ProjectiveModelsAndPeriodBoundsOnShimuraVarieties;
- StableReductionPartII (§2.1 among others);
- VirtualFundamentalClass (Layer 2 as owner of the integral Edidin–Graham groups);
- VirtualFundamentalClassPartII (§§2.1–2.2).

A separate pull request could replace the sentence with these roadmaps and the sections each one cites.

<details><summary>What was checked</summary>

The worker's automatic checks all pass at this head, and none was set aside. Every supplier this roadmap cites comes earlier in the merge order, and no two roadmaps cite each other: across the 51 roadmaps and 246 supplier citations examined, there is no upward citation and no cycle. `Suggested.lean` is unchanged since the merge base. It elaborates with nine `sorry` warnings and no error. A one-tactic probe (`rfl`, `simp`, `infer_instance`, `decide`, `simp_all`, `exact?`) closes none of its nine theorems.

The previous AI review of this folder read another pull request's head. Its C01, C02 and N01 concern §1.5 and that pull request's description; this head has no §1.5, so they do not apply here. Its C03 (the downstream sentence) is not repaired and is C02 above.

Fulton 1998, Theorem 3.3 (a), cited in the untouched route of 2.2, could not be checked: the book is not held. The two open revisions of SchemeAndStackFoundations define no §5.13 at their heads, and no other open pull request that changes this README conflicts with this one in it.

</details>

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| Cited: `chow_affine_bundle`, SchemeAndStackFoundations §5.13 at this head | `X = Spec k`, `E = 𝔸^r`; rank 0; `X = ℙ¹`, `E = O(−1)` | `A_0(pt) = ℤ ≅ A_r(𝔸^r)`, `A_j(𝔸^r) = 0` for `j < r`; rank 0: identity; `A_0(ℙ¹) = ℤ ≅ A_1(Bl_0 𝔸²) = ℤ[exc]` | statement true; §5.13 owns it, §5.2 keeps surjectivity | none |
| 2.2 changed sentence and *Needs:* | §5.13 at head vs §5.2 at merge base | merge base: §5.2 owned the isomorphism; head: §5.2 has surjectivity only, §5.13 has the isomorphism, needs §§5.2, 5.4 | citation correct; no cycle | none |
| 2.2 torsor argument (route that uses §5.2, §5.4) | `X = ℙ¹`, `0 → O(−2) → O(−1)² → O → 0` | `ℙ(Ṽ) = ℙ¹×ℙ¹`, `ℙ(V)` a section of class `(1,1)`; `A_1(E) = ℤ²/(1,1) = ℤ = A_0(ℙ¹)`, `A_0(E) = 0 = A_{−1}(ℙ¹)` | `p^*` an isomorphism, as stated | none |
| 2.1 independence of `(V, U)`, its route | `G = 𝔾_m` on a point, `i = −1`, `V = 𝔸²`, `V₁ = 𝔸³` | `A_0(ℙ¹) = ℤ`; `(U ⊕ V₁)/𝔾_m` is a rank-3 bundle over `ℙ¹`, `A_3 = ℤ` needs `p^*` bijective | uses §5.13; *Needs:* lists §§5.1, 5.2 only | C01 |
| 2.2 change of presentation (Edidin–Graham Prop. 9), Check | `[𝔾_m/𝔾_m] = [Spec k/1]` | `A^{𝔾_m}_i(𝔾_m) = A_{i+l−1}(U)`: `ℤ` at `i = 1`; `A_j(pt) = ℤ` at `j = 0`; codimension `0` on both sides | README (by codimension) true; source's index slip | source issue |
| 2.2 localisation Check | `𝔾_m` on `𝔸¹`, weight 1, `Z = {0}` | `ℤ[t] → ℤ`, image of `A_{𝔾_m}(0)` is `(t)`, quotient `ℤ` | true | none |
| Downstream sentence | `git grep` on main | seven roadmaps on main cite this one | false, untouched | C02 |
| `Suggested.lean` (nine theorems) | probe `rfl`, `simp`, `infer_instance`, `decide`, `simp_all`, `exact?` | nine errors (eight unsolved, one heartbeat timeout); nine `sorry` warnings on the original | not padding | none |

- Source locators checked against the text: 10: Edidin–Graham 1998 §§2.3–2.6, Definition-Proposition 1 and its proof, Proposition 1, Definition-Proposition 2 and the remark after it, Proposition 3, Proposition 9, Proposition 22 (1), Lemma 12; Totaro 1999 Theorem 1.1 with its proof, and Definition 1.2.
- Library declarations opened: none; the change names none, and `Suggested.lean` is unchanged.
- Cross-roadmap citations resolved: SchemeAndStackFoundations §§5.2, 5.4, 5.13 at this head and §5.2 on main. The open revisions of that roadmap at their heads define no §5.13, so there is no collision.
- Record check: no heading, layer or Lean declaration is removed or retitled; the diff touches two lines of 2.2.
- Automatic checks: all pass. Dependency check, verbatim: `depcheck: 51 roadmaps, 246 edges, 0 problem(s)`.
- Elaboration: `lake env lean` on `Suggested.lean`: nine `sorry` warnings, no error. Downstream-use check not run (review of the change).

Overlap check: read VirtualFundamentalClassPartII (open head and main), VirtualFundamentalClass and StackPointsAndResidualGerbes (main). VirtualFundamentalClassPartII cites this roadmap's §§2.1–2.2 as a supplier. VirtualFundamentalClass gives the integral Edidin–Graham groups to this roadmap's Layer 2. StableReductionPartII §5.15 owns the rational comparison with stacks, a different object. Nothing is shared, and this roadmap owns the equivariant Chow groups.

Source independence: changed passages only; 2 passages (2.2's homotopy-invariance sentence and its *Needs:* line) compared with 2 sources (eg1998 §§2.3–2.4 and the proof of Definition-Proposition 1; totaro1999 proof of Theorem 1.1). None shared. The largest share is eg1998, 8 of 23 author-year citations in the layers. Arrangement not compared, since no layer is added, removed or reordered.

Research link: Layers 2–3 build the integral equivariant Chow groups of Edidin–Graham 1998 and Totaro 1999. Arsie–Vistoli 2004 and Edidin–Hu 2025 use them for stacks of cyclic covers and hyperelliptic Weierstrass points, and they recover `Pic M_{1,1} = ℤ/12` (Fulton–Olsson 2010). VirtualFundamentalClassPartII consumes §§2.1–2.2. This line rests on the README, eg1998 and totaro1999.

## Not verifiable

- Fulton 1998, Theorem 3.3 (a), cited in the untouched torsor route of 2.2: the book is not held and has no legal open copy; not opened.

## Source issues

- **Error** in eg1998 at Proposition 9 (arXiv v3, p. 22): Proposition 9 gives the same index `i` on both sides, and its proof's last equality uses `dim H` where the fibre gives `dim G`. It should be `A^G_i(X) ≅ A^H_{i − dim G + dim H}(Y)`. Affects nothing.

## For the human reviewers

- none
