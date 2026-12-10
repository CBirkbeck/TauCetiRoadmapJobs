# Review of ModularityAndLanglandsExtensionsPartII (pull request #5289 at e8a2a56)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 57 changed lines since `e63e000`. In §§9.2 and 12.2 it replaces the declared gap for Artinian crystalline quotients with citations of FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43, which this pull request adds, and cites PadicHodgeTheory §§3.1–3.2 for the crystallinity, semistability and weights of the symmetric power and the tensor product; both sections exist and state what the sketches use, and the weight convention of the rewritten contract (`{0, 1}` here, `{−1, 0}` in the supplier's convention) was recomputed and holds. There are no findings, one small correction (the three gaps this roadmap already had on `main`, in untouched text) and one format note, none blocking, and nothing is left for a human to decide.

## C01 — Untouched text: three supplier gaps that `main` already had are still declared

This concerns the README's §6.9, §§9.5–9.7, §§12.3 and 12.6, and the contracts under GlobalGaloisDeformations, DeformationAndDerivedPatchingAlgebra and CompletedCohomologyAndLocalGlobalCompatibility (lines 2496, 2505 and 2635). Three inputs are still described only as what a supplier "must provide" and are stated nowhere: the Taylor–Wiles prime selection for the tensor (`tensor-taylor-wiles-primes`), the simultaneous torus patching (`formal-torus-patching`), and the Steinberg-detection inputs of §6.9 (`drinfeld-steinberg-detection`). An implementer of the sections above cannot cite any of them.

The repair is the one this pull request applies to the fourth gap. State each as a new section at the end of the layer its contract names: GlobalGaloisDeformations Layer G7, DeformationAndDerivedPatchingAlgebra Layer 6, and CompletedCohomologyAndLocalGlobalCompatibility Layer 0, which holds §0.7. Then cite those sections. Alternatively, state here whichever of the three is special to this roadmap. This text predates the pull request and is for a separate one.

## N01 — The proof sketches of 9.2 (line 272) and 12.2 (line 1189) still cite "FiniteFlatGroupsAndIntegralPadicHodgeTheory Layer R07.4, supplier contracts" for the surjection `L ↠ A²`, although their *Needs:* lines now name §R07.4.43. Naming §R07.4.43 at the claim would take the reader straight to it.

## Verified sound

The previous review (pull request #4867 at 0274a6a) raised no finding, small correction or format note, so there was nothing to repair.

| Statement | Instances tried | Values computed | Result |
|---|---|---|---|
| §9.2 sketch: `L ↠ A²`, `L` crystalline of weights `{0, 1}` (changed citation) | `𝒢 = μ_p × ℤ/p` over `ℤ_p`; `p = 2` | `M = 𝔽_p(−1) ⊕ 𝔽_p`, reduction of `ε^{−1} ⊕ 1`, det `ε^{−1}`; `L = ℤ_p(−1) ⊕ ℤ_p`, weights `{1, 0}` with `HT(ε) = −1`; §R07.4.43 covers `p = 2` | true |
| §9.2: `Sym^{n−1}_{ℤ_p} L` crystalline, weights in `[0, n − 1]` (PadicHodgeTheory §§3.1–3.2) | `n = 1, 2, 3`; `L` of rank `2g` from an abelian scheme of dimension `g` | weights `{0}`, `{0,1}`, `{0,1,2}`; rank `2g`: weights `0`, `1` each `g` times, `Sym^{n−1}` weights `0, …, n − 1` | true |
| §9.2: `Sym^{n−1}_{ℤ_p} A² ↠ Sym^{n−1}_A A² = A^n` | `A = 𝒪/ϖ²`, `n = 3` | `Sym²_A(A²)` free of rank `3`; quotient of `Sym²_{ℤ_p}` by the `A`-bilinearity relations, so surjective | true |
| §12.2: tensor with the fixed lattice and character is semistable, weights pairwise sums (changed) | `r = 1`, character of weight `w`; `r = 2`, `s` of weights `{0, 2}` | `{w, w + 1}`; `{0,1} + {0,2} = {0,1,2,3}`, as in the Layer 12 Examples | true |
| §12.2: crystalline place for `π` with `σ_v` Steinberg at `v ∣ p` (Check of §12.1) | `p = 2`, `r = 2` | `L` crystalline, `s` semistable non-crystalline; tensor semistable, not crystalline; the README says semistable | true |
| Contract for §R07.4.43: `{0,1}` here = `{−1,0}` for `HT(χ_cyc) = +1` (changed) | `H = μ_{p^∞}`, `L = Hom(T_pH, ℤ_p) = ℤ_p(−1)` | supplier: weight `−1`; here (`HT(ε) = −1`): weight `+1`; with `ℚ_p/ℤ_p`: `{−1,0}` ↔ `{0,1}` | true |
| Contract sentence for PadicHodgeTheory §§3.1–3.2 (added) | clause by clause against §§3.1, 3.2 on `main` | §3.1: tensor functor, symmetric powers, subobjects and quotients of admissible objects; §3.2: "tensor weights pairwise add" | cited for what they state |
| *Needs:* of 9.2, 12.2; Dependencies of Layers 9, 12 (changed) | each new citation against its use in the sketches | §R07.4.43 and §§3.1–3.2 used in both sketches and listed in both *Needs:* lines and both Dependencies | consistent |
| nt21b Lemma 2.2 and proof, p. 7; `P → R`, p. 8 (sample) | statement, proof, convention | nt21b lines 315–329 (printed p. 7), 332–336 (p. 8); `HT(ε) = −1` at line 186; `R_v` at lines 267–271 | match |
| nt26 Lemma 4.2, pp. 28–29; Corollary 4.3, p. 29 (sample) | statement and proof | nt26 lines 1321–1352 (pp. 28–29), 1353–1355 (p. 29): semistable, weights in `[a, b]` | match |
| `symPowerEulerProduct_levelOne_entire`, `symPowerEulerProduct_entire_of_not_hasQuadraticSelfTwist` (unchanged) | `k = 12, n = 1`; `N = 11, k = 2, n = 2` | half-planes `Re s > 13/2` and `Re s > 2`; elaborated types unchanged | stand |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §9.2 (sketch, *Needs:*) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43 | yes, added by this pull request | yes | (ii) `L ↠ M`, weights `{−1,0}` for `HT(χ)=+1`; (iii) `Sym^m L ↠ Sym^m M`; every `p` |
| §9.2 (*Needs:*) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.20 | yes, `main` | yes | lattices in crystalline `{0,1}` representations are Tate modules, every `p` |
| §9.2 (sketch, *Needs:*) | PadicHodgeTheory §§3.1–3.2 | yes, `main`, unchanged here | yes | `B_cris` regular (§3.1, from PadicPeriodRings §§7.1–7.2); symmetric powers; weights add |
| §9.2 (sketch) | ArithmeticGaloisRepresentations §7.1 | yes | yes | quotient symmetric power of integral representations |
| §9.2 (sketch, *Needs:*) | PotentialAutomorphyInfrastructurePartII Layer 9 | yes, `main`, unchanged here | yes | §9.4 makes `P` the ring `R_S` for `[0, n − 1]` and multiplier `ε^{1−n}`, `ε` of weight `−1` as here; the quoted title is §9.4's |
| §9.2 (sketch, *Needs:*) | LocalGaloisDeformationRings §8.14 | yes, `main`, unchanged here | yes | rank-two torsion-semistable stable condition; its `{0,−1}` under `HT(ε)=+1` is `{0,1}` here; crystalline quotients factor through it |
| §12.2 (sketch, *Needs:*) | FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.20, R07.4.43 | yes | yes | (iii) `L ⊗ L′ ↠ M ⊗ L′` for a fixed lattice `L′`, compatible with coefficient quotients |
| §12.2 (sketch, *Needs:*) | PadicHodgeTheory §§3.1–3.2 | yes | yes | `B_st` regular; tensor of admissible objects admissible; pairwise sums |
| §12.2 (sketch, *Needs:*) | LocalGaloisDeformationRings §§8.12, 8.14 | yes, `main`, unchanged here | yes | §8.12: noncrystalline semistable quotient a domain for `p > 2`, which §12.1 (13) forces there; §8.14: it factors through the torsion-semistable quotient |
| §12.2 (sketch, *Needs:*) | PotentialAutomorphyInfrastructurePartII Layer 9 | yes, `main`, unchanged here | yes | §9.4 holds for every rank and interval with `a + b = w`, so for rank `2r`; its universal property gives `P → R` |
| Layers 9, 12 Dependencies | PadicHodgeTheory §§3.1–3.2 | yes | yes | same use as in §§9.2, 12.2 |
| Supplier contracts | FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43; PadicHodgeTheory §§3.1–3.2 | yes | yes | paraphrases checked against the sections at this head |

- Source locators checked against the text: 4 (nt21b Lemma 2.2 with its proof, and p. 8; nt26 Lemma 4.2 with its proof, and Corollary 4.3). Of the seeded sample only §§9.2 and 12.2 lie in the change; the other 13 targets are untouched and unaffected.
- Supplier text opened: FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.4.20 and R07.4.43 and its downstream-consumer entry for this roadmap at this head; PadicHodgeTheory §§3.1–3.3 on `main`; LocalGaloisDeformationRings §§4.1 and 8.14; ArithmeticGaloisRepresentations §7.1.
- Dependency check: `depcheck: 30 roadmaps, 165 edges, 0 problem(s)`, with no UPWARD, CYCLE or `moved:` line. PadicHodgeTheory does not cite this roadmap. FiniteFlatGroupsAndIntegralPadicHodgeTheory names it only among its downstream consumers.
- Elaboration of `Suggested.lean`: exit 0, and the only warnings are the `sorry` warnings at lines 103 and 123. The file is unchanged by the pull request. The four elaborated signatures carry every binder of their README statements, and the one-tactic probe of earlier reviews stands.
- Record: the merge base and the head have the same headings and layers, and no item is removed or reduced. All automatic checks passed. Their one note, the bare `import Mathlib`, is not a remark, and the three inherited gaps are C01.
- Pull request text: these passages agree with this head: the paragraph "Citations added in a consumer beyond the gap", the row of the new-units table for §R07.4.43, "Every cited roadmap is on `main`", and the stated order of this pull request before #4629 in this folder.
- Ownership against open work: "quotient of a lattice in a crystalline" occurs only in this roadmap, both on `main` and in the open heads searched.

Overlap check: read PotentialAutomorphyInfrastructurePartII, OrdinaryAutomorphicFormsAndModularityLiftingPartII and ModularityAndLanglandsExtensions. The objects the change touches are the quotients of crystalline lattices onto finite flat torsion representations, and the crystallinity and weights of symmetric powers and tensor products. FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.4.43 and PadicHodgeTheory §§3.1–3.2 own them, and they appear in none of the three; nothing is shared.

Downstream use: the morphism `P → R` of §9.2, 7 clauses: Artinian `A`, `v ∈ S_p`, lift through `R_v` of determinant `ε^{−1}` → §9.1; dual of `A²` finite flat → LocalGaloisDeformationRings §§4.1, 8.14 with §R07.4.20 (unchanged text); `L ↠ A²` → §R07.4.43(i)–(ii); `Sym^{n−1} L ↠ Sym^{n−1} A²` → §R07.4.43(iii); change of ring to `A` → ArithmeticGaloisRepresentations §7.1; crystalline with weights in `[0, n − 1]` → PadicHodgeTheory §§3.1–3.2; `P` and its universal property → PotentialAutomorphyInfrastructurePartII Layer 9. §12.2 differs only in the tensor clause → §R07.4.43(iii) and PadicHodgeTheory §§3.1–3.2.

Source independence: changed passages only. 4 passages were compared with 2 sources: the sketch of §9.2 with nt21b, proof of Lemma 2.2 (p. 7); the sketch of §12.2 with nt26, proof of Lemma 4.2 (pp. 28–29); the contract paragraph for §R07.4.43 with both; and the PadicHodgeTheory contract sentence with that roadmap's §3.1. The longest shared run is the 9-word standard term "the generic fibre of a finite flat group scheme", in wording the change only re-wraps. The largest share is nt26, 50 of 92 key-cited locators. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: §§9.2 and 12.2 are Lemma 2.2 of Newton–Thorne (2021, part II) and Lemma 4.2 of Newton–Thorne (2026), the inputs to their simultaneous patching (Theorems 2.1 and 4.1). Layers 13–14 give Newton–Thorne 2026 Theorem A and Newton–Thorne 2021 Theorems A, B and E. This rests on nt21b and nt26 as read.

## Not verifiable

- bbm82 Théorème 3.1.1: settled as uncertified and cited by locator only. Its use in §R07.4.43 was read, not the source.
- Kisin's construction of `R_v`, and Brinon–Conrad Theorem 5.2.1 behind PadicHodgeTheory §3.1: neither is in this roadmap's manifest. The supplier sections were read, not their sources.
- Whether the published pagination of nt21b and nt26 matches the arXiv pages cited: only the arXiv texts were read.

## Source issues

- **Misprint** in nt26 at the proof of Lemma 4.2, printed p. 28: the source says that in the crystalline case the tensor with `s|_{G_{K_ṽ}}` and the character lies in a crystalline representation; it should be semistable, since Theorem 4.1 lets `σ_v` be Iwahori-spherical but ramified at `v ∣ p`; affects nothing.

## For the human reviewers

- none
