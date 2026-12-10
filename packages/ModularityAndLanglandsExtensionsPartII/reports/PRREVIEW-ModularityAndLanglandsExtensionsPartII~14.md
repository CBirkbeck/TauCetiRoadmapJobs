# Review of ModularityAndLanglandsExtensionsPartII (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `e63e000`. The change replaces the declared gap for Artinian crystalline quotients in §§9.2 and 12.2 by citations of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43, which this pull request adds, and cites PadicHodgeTheory §§3.1–3.2 for the crystallinity, semistability and weights of the symmetric power and the tensor product; both suppliers were opened and state what the two sketches use, and the weight convention of the rewritten contract (`{0, 1}` here, `{−1, 0}` in the supplier's convention) was recomputed and holds. There are no findings, one small correction (three gaps this roadmap already had on `main`, in untouched text) and one format note, none blocking; nothing is left for a human to decide.

## C01 — Untouched text: three supplier gaps that `main` already had are still declared

In the README's supplier contracts under GlobalGaloisDeformations, DeformationAndDerivedPatchingAlgebra and CompletedCohomologyAndLocalGlobalCompatibility (lines 2496, 2505 and 2635), and in the sections that use them (§6.9, §§9.5–9.7, §§12.3 and 12.6), three inputs are still described only as what a supplier "must provide": the Taylor–Wiles prime selection for the tensor product, the simultaneous patching with the formal torus action, and the Steinberg-detection inputs of §6.9. No roadmap states them, so an implementer of those sections has nothing to cite.

The repair is the one this pull request applies to the fourth gap: state each as a new section at the end of the layer its contract names (GlobalGaloisDeformations Layer G7, DeformationAndDerivedPatchingAlgebra Layer 6, and the layer of CompletedCohomologyAndLocalGlobalCompatibility that holds §0.7) and cite it, or state here whichever is special to this roadmap. The text predates this pull request; it is for a separate one.

## N01 — The proof sketches of 9.2 (line 272) and 12.2 (line 1189) still point to "FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.4, supplier contracts" for the surjection `L ↠ A²`, while their *Needs:* lines now name §R07.4.43. Naming §R07.4.43 at the claim would take the reader straight to the statement.

## Verified sound

The previous review read this same head and raised no finding; its small correction and its format note concern text this head has not changed, and are C01 and N01 above (not repaired, both non-blocking).

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §9.2 sketch: `L ↠ A²` with `L` crystalline of weights `{0, 1}` (citation changed) | `𝒢 = μ_p × ℤ/p`, `H = μ_{p^∞} × ℚ_p/ℤ_p`; `p = 2`; `𝒢 = 0` | `𝒢(K̄) = (A²)^∨`, so `M = A² = 𝔽_p(−1) ⊕ 𝔽_p`; `L = ℤ_p(−1) ⊕ ℤ_p`, weights `{1, 0}` for `HT(ε) = −1`; §R07.4.43 has no restriction on `p`; `0 ↠ 0` | true |
| §9.2: the quotient is `A²`, not its dual | `1 ⊕ ε^{−1}` against `1 ⊕ ε` | weights `{0, 1}`, `Sym²` in `{0,1,2}`; dual `{0, −1}`, `Sym²` in `{0,−1,−2}`; §R07.4.43 says the quotient is the Pontryagin dual `M` of `𝒢(K̄)` | true |
| §9.2: `Sym^{n−1}_{ℤ_p} L` crystalline with weights in `[0, n − 1]` (new citation) | `n = 1, 2, 3`; `L` of rank `2g` | `{0}`, `{0,1}`, `{0,1,2}`; rank `2g`: sums of `n − 1` weights from `{0,1}` lie in `[0, n − 1]` | true |
| §9.2: `Sym^{n−1}_{ℤ_p} A² ↠ Sym^{n−1}_A A² = A^n` | `A = 𝒪/ϖ²`, `n = 3` | target free of rank `3` over `A`; it is the quotient of the `ℤ_p`-symmetric square by the `A`-balancing relations | true |
| §12.2: tensor with the fixed semistable lattice and character, weights pairwise sums (changed) | `r = 1`; `r = 2` with `s` of weights `{0, 2}` | `{w, w + 1}`; `{0,1} + {0,2} = {0,1,2,3}`, as in the Layer 12 Examples | true |
| §12.2: "semistable", not "crystalline", for the tensor at a crystalline place of `π` | `σ_v` unramified twist of Steinberg at `v ∣ p`, `π_v` unramified | `L` crystalline, `s` semistable with `N ≠ 0`, tensor has `N ≠ 0`; README says semistable | true |
| Contract for §R07.4.43: `{0,1}` here is `{−1,0}` for `HT(χ_cyc) = +1` (changed) | `H = μ_{p^∞}`, `L = Hom(T_pH, ℤ_p) = ℤ_p(−1)` | supplier convention: weight `−1`; this roadmap (`ε` of weight `−1`, line 286): weight `+1` | true |
| Contract sentence for PadicHodgeTheory §§3.1–3.2 (added) | clause by clause against the supplier | §3.1: tensor functor, symmetric powers, subobjects and quotients of admissible objects; §3.2: tensor weights add pairwise | cited for what it states |
| nt21b Lemma 2.2 with proof, p. 7; `P → R`, p. 8 | statement, proof, page heads | nt21b lines 315–329 (p. 7): quotient of `L`, weights `[0,1]`, then `Sym^{n−1}`; lines 332–336 (p. 8) | matches |
| nt26 Lemma 4.2, pp. 28–29; Corollary 4.3, p. 29 | statement, proof, page heads | nt26 lines 1321–1352 (page head 29 at line 1334), 1353–1355: semistable, weights in `[a, b]`; density argument for `R′_v` | matches |
| `symPowerEulerProduct_levelOne_entire`, `symPowerEulerProduct_entire_of_not_hasQuadraticSelfTwist` (unchanged) | `k = 12, n = 1`; `k = 2, n = 2` | half-planes `Re s > 13/2`, `Re s > 2`; elaborated types carry `hn`, `2 ≤ k`, the self-twist hypothesis | stand |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.2 (sketch, *Needs:*) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43 | yes, added by this pull request | yes | (i) embedding in `H[pⁿ]`; (ii) `L ↠ M`, crystalline; (iii) `Sym^m L ↠ Sym^m M`; every `p` |
| §9.2 (*Needs:*) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.20 | yes, `main` | yes | lattices in crystalline `{0,1}` representations are Tate modules, including `p = 2` |
| §9.2 (sketch, *Needs:*) | PadicHodgeTheory §§3.1–3.2 | yes, `main`, not changed by this pull request | yes | admissibility under symmetric powers and quotients; weights add |
| §9.2 (sketch, *Needs:*) | ArithmeticGaloisRepresentations §7.1 | yes, `main` | yes | the symmetric power itself |
| §9.2 (sketch, *Needs:*) | PotentialAutomorphyInfrastructurePartII Layer 9 | yes, `main` | yes | the quoted title is its §9.4 |
| §9.2 (sketch, *Needs:*) | LocalGaloisDeformationRings §8.14 | yes, `main` | yes | torsion-semistable stable condition |
| §12.2 (sketch, *Needs:*) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.20, R07.4.43 | yes | yes | (iii) with `M′ = L′`: tensoring with a fixed lattice |
| §12.2 (sketch, *Needs:*) | PadicHodgeTheory §§3.1–3.2 | yes | yes | tensor of admissible objects (for `B_st`); pairwise sums |
| §12.2 (sketch, *Needs:*) | LocalGaloisDeformationRings §§8.12, 8.14 | yes, `main` | yes | unchanged use |
| §12.2 (sketch, *Needs:*) | PotentialAutomorphyInfrastructurePartII Layer 9 | yes, `main` | yes | unchanged use |
| Layers 9, 12 Dependencies | PadicHodgeTheory §§3.1–3.2 | yes | yes | same use as §§9.2, 12.2 |
| Supplier contracts | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43; PadicHodgeTheory §§3.1–3.2 | yes | yes | paraphrases read against the sections at this head |

- Source locators checked against the text: 4 (nt21b Lemma 2.2 with its proof and the construction on p. 8; nt26 Lemma 4.2 with its proof and Corollary 4.3). None of the 15 seeded sample targets lies in the changed or affected passages; they are untouched.
- Supplier text opened at this head: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.1, R07.4.19, R07.4.20, R07.4.43, its Layer R07.4 Dependencies and its downstream-consumer entry for this roadmap; PadicHodgeTheory §§3.1–3.2; headings of ArithmeticGaloisRepresentations §7.1, LocalGaloisDeformationRings §§8.12, 8.14 and PotentialAutomorphyInfrastructurePartII §9.4 on `main`.
- Dependency check: `depcheck: 28 roadmaps, 148 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration of `Suggested.lean`: exit 0; the only warnings are `declaration uses sorry` at lines 103 and 123. The file is not changed by the pull request; the four elaborated signatures were compared with their README statements and none lost a binder.
- Record: the merge base and the head have the same headings and the same six layers; no item is removed or reduced to a name. The automatic checks all passed; their note on the bare `import Mathlib` is not a remark; the three inherited gaps are C01.
- Pull request text: the paragraph "Citations added in a consumer beyond the gap", the table row giving §R07.4.43 to this roadmap, "Every cited roadmap is on `main`" and the order "this pull request → #4629" for this folder agree with this head.
- Overlaps: the other open pull request that touches this folder has a stated order; the conflicting files it shares with this pull request are in other folders. The id two pull requests add (AlgebraicModuliForArithmeticGeometry §7.10.3) is not cited by this roadmap.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII, ModularityAndLanglandsExtensions; the objects the change touches (quotients of crystalline lattices onto finite flat torsion representations; crystallinity and weights of symmetric powers and tensor products) are owned by FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43 and PadicHodgeTheory §§3.1–3.2 and are stated in none of the three; nothing shared.

Downstream use: the morphism `P → R` of §9.2, 7 clauses: Artinian `A`, `v ∈ S_p`, lift through `R_v` of determinant `ε^{−1}` → §9.1; `(A²)^∨` finite flat → LocalGaloisDeformationRings §8.14 with §R07.4.20; `L ↠ A²` → §R07.4.43(i)–(ii); `Sym^{n−1} L ↠ Sym^{n−1} A²` → §R07.4.43(iii); change of ring to `A` → ArithmeticGaloisRepresentations §7.1; crystalline with weights in `[0, n − 1]` → PadicHodgeTheory §§3.1–3.2; `P` and its universal property → PotentialAutomorphyInfrastructurePartII Layer 9. §12.2 differs in the tensor clause → §R07.4.43(iii) and PadicHodgeTheory §§3.1–3.2.

Source independence: changed passages only. 4 passages compared with 2 sources (the sketch of §9.2 with nt21b, proof of Lemma 2.2; the sketch of §12.2 with nt26, proof of Lemma 4.2; the contract paragraph for §R07.4.43 with both; the PadicHodgeTheory contract sentence with that roadmap's §3.1), none shared beyond the standard phrase "generic fibre of a finite flat group scheme"; largest share nt26, as on `main`; no layer is added, removed or reordered, so the contents were not compared again.

Research link: §§9.2 and 12.2 are Lemma 2.2 of Newton–Thorne (2021, part II) and Lemma 4.2 of Newton–Thorne (2026), inputs to the patching behind their symmetric power functoriality for holomorphic and Hilbert modular forms, which Layers 13–14 state. Rests on nt21b and nt26 as read.

## Not verifiable

- bbm82 Théorème 3.1.1: settled as uncertified, cited by its locator alone; its use in §R07.4.43 was read, not the source.
- Kisin's construction of `R_v` (the finite flat model of `(A²)^∨`): not in this roadmap's manifest; the sentence is unchanged text and was read against nt21b's proof only.
- Whether the journal pagination of nt21b and nt26 agrees with the pages cited: only the cached texts were read.

## Source issues

- **Misprint** in nt26 at the proof of Lemma 4.2, printed p. 28: the source says the tensor with the restriction of `s` and the character lies in a lattice of a crystalline representation; it should be semistable, since hypothesis (12) lets `σ_v` be ramified Iwahori-spherical at `v ∣ p` outside `Σ_p`; affects nothing.

## For the human reviewers

- none
