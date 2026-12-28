# Review of BraidedFusionAndModularData (pull request #9792 at 6ae2edf)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 113 changed lines since `83e3e2c`. Accepted. All three added sections are correct as stated: the bijection between braidings and monoidal sections of the centre (1.3), the theorem that the hypotheses force exactly two braidings (1.4, checked step by step; a special case of a published classification), and the transfer of §3.3 to split fields of characteristic zero (3.4). Every PresentationsOfMonoidalCategories section that 3.4 cites exists on main and states what is used, and the build, the dependency check and the section check pass. There are three small corrections and one format note, none blocking: 1.4 is presented as unsourced although Nikshych 2019, Corollary 4.8, contains it; 3.4 lists `D ≠ 0` for pre-modular `C`, which §3.3 gives only for modular `C`; two other open pull requests also add a §1.3 and a §3.4. Nothing is left for a human to decide beyond the final approval.

## C01 — §1.4 is a special case of a published theorem, but the README presents it as unsourced

The sentence "The statement is this roadmap's own, with the following proof" (1.4, line 144) leads a reader to conclude that no source states 1.4. So does the description's "Sections 1.4 and 3.4 are the roadmap's own statements". In fact 1.4 follows from D. Nikshych, *Classifying braidings on fusion categories*, Contemp. Math. 728 (AMS, 2019), 155–167, arXiv:1801.06125, Corollary 4.8 (p. 8 of arXiv v2). That corollary covers a fusion category with no nontrivial invertible objects that admits a non-degenerate braiding. Its braidings are exactly those obtained by reversing the given braiding on some of the factors of Müger's prime factorization.

The hypothesis of 1.4 makes `C` unpointed, as line 141 says. It also makes `C` prime: a factorization `C ≃ D ⊠ D′` into nontrivial factors would make `(X ⊠ 𝟙) ⊗ (𝟙 ⊠ Y)` simple. So there is one factor, and there are two braidings. The proof of Nikshych's Theorem 3.2 (p. 6) also records the bijection of 1.3, for fusion categories, as well known.

The proof in 1.4 is correct and can stay. The repair would replace that sentence with a citation, for example "This is the case of one prime factor of [Nik19] Corollary 4.8; the proof below does not use the prime factorization." It would also add the entry under References and bring the description's sentence into line.

## C02 — §3.4 asserts `D ≠ 0` for every pre-modular `C`, which §3.3 does not state and the route as written does not give

The first bullet of 3.4 (lines 329–330) lists `D ≠ 0` among the statements for every pre-modular `C`. The proof then obtains "all statements of §3.3" by applying 3.3 to `C_K`. But 3.3 proves `D ≠ 0` only after "assume this actual `S` is invertible" (lines 270–274), so for a non-modular `C` the route says nothing about `D`. Symmetric `Rep(C₂)` is such a case: `S` is singular and `D = 2`.

The statement is true. `TauCeti.globalDim_ne_zero` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Character.lean`) proves the global dimension of any pivotal fusion category over an algebraically closed field of characteristic zero nonzero, with no modularity hypothesis. `D(C_K)` is the image of `D(C)` by PresentationsOfMonoidalCategories §7.2. Either add `TauCeti.globalDim_ne_zero`, applied to `C_K`, to the *Needs:* line of 3.4 (line 355), or move `D ≠ 0` to the bullet for invertible `S`.

## C03 — Two other open pull requests also add a §1.3 and a §3.4 to this README

#7707 adds "1.3 Invertible objects, the identity functor and pivotal structures", and #6762 adds "3.4 Nondegenerate subcategory factorization". Whichever pull request merges second renumbers its addition and its citations. Here those are the citation of 1.3 in 1.4, of 1.4 in 3.4, and "Section 3.4" in the PresentationsOfMonoidalCategories supplier paragraph (line 443).

## N01 — The Check that the splitting condition is needed shows only that `Rep(C₃)` over `ℚ` is not split

As written (3.4, lines 367–368), the Check would show that the condition is needed only if it named a statement that fails without it. One that does: let `V` be the two-dimensional simple, and set `N_ij^k = dim_ℚ Hom(V_k, V_i ⊗ V_j)`. Then `N_VV^𝟙 = N_VV^V = 2`, `d_V = 2` and `S_ab = d_a d_b`. At `i = j = V`, `a = 𝟙`, the fusion-character identity reads `2·1 + 2·2 = 6` against `S_V𝟙²/d_𝟙 = 4`.

## Previous findings

The previous report on this folder (round 47) reviewed a different pull request, #6762 at `a4d0364`, and accepted it. Its C01 and C02 concerned that pull request's description, so neither applies to this one. It raised no finding.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.3 braidings ↔ monoidal sections of `Center C` | trivial category; `Vec_ℂ(C₂)`, trivial associator | 1 braiding, 1 section; braidings = bicharacters with `c(1,1) = ±1`, 2 sections; `Z` has 4 simples, 2 per grade | holds | none |
| 1.3 Check on a non-monoidal `η` | `Vec(C₂)`, `η_0 = 1`, `η_1 = 2` | `η_{1⊗1} = 1 ≠ η_1² = 4`, so `μ′ ≠ μ`; `s(η)` is a monoidal iso; half-braidings unchanged | Check true | none |
| 1.4 exactly two braidings | Fibonacci; `Fib ⊠ Fib`; `Rep(A₅)`; `Vec` | Fib: 2 braidings, `θ_τ = ζ³ = e^(−4πi/5)`, reverse `ζ²`; `τ⊠τ` simple, ≥4 braidings; `A₅` products have dim ≥9 >5, `β = β^rev`; `Vec`: 1 | holds; both hypotheses needed | C01 |
| 1.4 proof | `s(X) ≅ G(A⊠B)`, `A ⊗ B ≅ X` simple | `A` or `B ≅ 𝟙`; iso of half-braidings on simple `X` is scalar, so equal; mixed kinds give `s(X⊗Y) ≅ G(X⊠Y)` simple | sound | none |
| 1.4 against Nikshych Cor. 4.8 | unpointed and prime | Cor. 4.8: one braiding per choice of `±` on each prime factor; one factor gives 2 | agrees | C01 |
| 3.4 split-field identities | Fibonacci over `ℚ(ζ₅)`; `C₃` over `ℚ(z)` | `S² = (φ+2)I`, `φ+2 = √5 φ`, `(ζ−ζ⁻¹)² = −(φ+2)`; `S_ab = z^(−2ab)`, `θ_a = z^(−a²)`, `τ+τ− = (−i√3)(i√3) = 3`, `S² = 3E` | holds | none |
| 3.4 Check on `(ST)³` | `C₃`, `T = diag(θ⁻¹)` and `diag(θ)` | `(ST)³ = τ−S²`; `(S diag θ)³ = 3τ+ I = −5.196i·I`, not `τ+S²` | Check true | none |
| 3.4 `D ≠ 0` for pre-modular `C` | symmetric `Rep(C₂)` | `S` singular, `D = 2 ≠ 0`; §3.3 gives `D ≠ 0` only for invertible `S` | true, input not named | C02 |
| 3.4 splitting needed | `Rep(C₃)` over `ℚ` | `N_VV^𝟙 = N_VV^V = 2`: identity gives 6 against 4 | needed | N01 |
| 3.4 Check on the centre | `Vec(C₃)` over `ℚ` | half-braiding on `δ_g` = character `C₃ → ℚ^×`, trivial only; 2-dim simples have `End = ℚ(z)` | Check true | none |
| 3.4 two braidings over `k` | Fibonacci over `ℚ(ζ₅)` | `R^ττ_𝟙 = ζ⁻²`, `R^ττ_τ = −ζ⁻¹` and inverses all in `ℚ(ζ₅)`, distinct | holds | none |
| 1.2, cited by 1.4 | Fibonacci; `Rep(C₂)` | `det S = −(φ+2) ≠ 0`, `C′ = Vec`; `Rep(C₂)`: `S` all 1, `C′ = C`; [DGNO] Prop. 3.7 as cited | holds | none |
| 3.3 Verlinde (headline, cited by 3.4) | Fibonacci | `N_ττ^τ = (φ³ − φ⁻¹)/(φ+2) = 1`, `N_ττ^𝟙 = (φ² + 1)/(φ+2) = 1` | holds | none |
| 2.1 and 3.2 (headlines) | `C₃` | `S² = 3E`, `E` swaps 1 and 2; `(ST)³ = τ−S²` | hold | none |
| 0.1 sample | toric code, `D = ⟨e⟩` | `D′ = D`, `D″ = D` | holds | none |
| 0.2 sample | Fibonacci | `FPdim(Fib ⊠ Fib^rev) = (φ+2)² = FPdim Z(Fib)` | holds | none |
| 1.1 sample | Fibonacci | `h_τ(τ) = −1/φ`, `h² = 1/φ² = 1 + h` | holds | none |
| 2.3 sample | `Z(Vec C₂)` | dim 4, `S² = 4I` | holds | none |
| 3.1 sample | `C₃` | `τ+τ− = 3 = D` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | PresentationsOfMonoidalCategories §0.2 | yes, main | yes | entrywise base change of F- and R-symbols |
| 3.4 | PresentationsOfMonoidalCategories §2.2 | yes, main | yes | extraction over a split simple family |
| 3.4 | PresentationsOfMonoidalCategories §2.3 | yes, main | yes | `Model (extract C) ≌ C` |
| 3.4 | PresentationsOfMonoidalCategories §2.4 | yes, main | yes | split family iff finite semisimple with `finrank End = 1`; model abelian over a field |
| 3.4 | PresentationsOfMonoidalCategories §4.1 | yes, main | yes | braiding from R-symbols |
| 3.4 | PresentationsOfMonoidalCategories §4.2 | yes, main | yes | unique R-symbols of a braiding; reconstruction braided |
| 3.4 | PresentationsOfMonoidalCategories §4.5 | yes, main | yes | reversal commutes with `map` |
| 3.4 | PresentationsOfMonoidalCategories §5.2 | yes, main | yes | rigidity of the model |
| 3.4 | PresentationsOfMonoidalCategories §5.3 | yes, main | yes | rigid `C` gives the involution |
| 3.4 | PresentationsOfMonoidalCategories §6.1 | yes, main | yes | pivotal structures as scalars `t_a` |
| 3.4 | PresentationsOfMonoidalCategories §6.2 | yes, main | yes | dimensions from `t_a`, `s_a` |
| 3.4 | PresentationsOfMonoidalCategories §6.3 | yes, main | yes | spherical criterion over any nontrivial ring |
| 3.4 | PresentationsOfMonoidalCategories §7.1 | yes, main | yes | twist formula; convention gives `θ_a = z^(−a²)` for `R = z^(ab)` |
| 3.4 | PresentationsOfMonoidalCategories §7.2 | yes, main | yes | S-matrix formula, transparency under injective `f`, base change of `d`, `θ`, `S` |

Downstream use: 1.4, 8 clauses: `k` algebraically closed of characteristic 0 → hypothesis; braided fusion `C` → existing fusion and braided carriers; trivial transparent centre → §0.1; `C ≄ Vec` → hypothesis; product condition → hypothesis; braidings as structures and sections → Mathlib `BraidedCategory`, `CategoryTheory.Center`, §1.3; `C ⊠ C^rev ≃ Z(C)` → §1.2 ([DGNO] Prop. 3.7); reverse → Mathlib `CategoryTheory.reverseBraiding`.

Downstream use: 3.4, 9 clauses: split field → hypothesis (PivotalSpherical's `IsSplitSimpleFamily`); presentation → PresentationsOfMonoidalCategories §§2.2, 4.2; reconstruction → §§2.3, 2.4 there; base change → §§0.2, 7.2 there; rigidity, pivotal and spherical data → §§5.2–5.3, 6.1–6.3 there; `S`, `θ`, `d` formulas → §§7.1–7.2 there; transparency → §7.2 there; identities over `K` → §3.3; pre-modular `D ≠ 0` → `TauCeti.globalDim_ne_zero`, not named by 3.4 (C02).

- Source locators checked against the text: [EGNO] §7.13 (Definition 7.13.1), §8.5 (Proposition 8.5.1) and §8.6 (Proposition 8.6.1); [DGNO] Proposition 3.7; Nikshych arXiv:1801.06125v2, Theorem 3.2 (p. 5) and Corollary 4.8 (p. 8), with the venue read from the Crossref record of DOI 10.1090/conm/728/14660.
- Library declarations opened at the pins: Mathlib `CategoryTheory.HalfBraiding`, `CategoryTheory.Center`, `Center.forget`, `Center.ofBraided` (`Mathlib/CategoryTheory/Monoidal/Center.lean`) and `CategoryTheory.reverseBraiding` (`Mathlib/CategoryTheory/Monoidal/Braided/Basic.lean`); Tau Ceti `TauCeti.globalDim_ne_zero` and `TauCeti.endAlgEquivOfSimple`. Neither library has the bijection of 1.3 or the count of 1.4.
- Cross-roadmap citations resolved: the 14 PresentationsOfMonoidalCategories sections above, on main at `ece7efb`. Layer 7 is already at the merge base.
- Automatic checks at this head: the gate passed with every count 0 (the only note concerns `import Mathlib`); `signs: 0 problem(s)`. Dependency check: `depcheck: 163 roadmaps, 1085 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 83e3e2c0d9d9 (CYCLE, UNRESOLVED and HELD block)`.
- Elaboration: `lake env lean` on `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean` exited 0 with 15 `sorry` warnings and nothing else. The pull request does not change `Suggested.lean`, and the README's Summary names none of 1.3, 1.4 or 3.4 as headline theorems.
- Merge-base comparison: 4 layers at the merge base, none removed, retitled or renumbered; 0 deletions. The three headings take the next free ids at the ends of Layers 1 and 3, and the two list lines in the PresentationsOfMonoidalCategories paragraph are true and name only what 3.4 uses. No file outside the folder changes, and no fingerprint of this folder changes.
- Personal mathematics: no author of [EGNO], [DGNO] or Nikshych 2019 matches the pull request's author.
- Filed text: none found.

Overlap check: read PivotalSpherical, ConcreteFusionCategories and PresentationsOfMonoidalCategories on main; FusionCategoriesOverArbitraryFields and TypeAFusionReconstruction at their open heads; and this README at the heads of #6418, #6759, #6762, #6845 and #7707. None owns the bijection of 1.3, the count of 1.4 or the split-field identities of 3.4. TypeAFusionReconstruction §1.2 applies the section description in type A only. The two id collisions are C03.

Source independence: changed passages only; 9 passages compared (the statements, routes and Checks of 1.3, 1.4 and 3.4) with 2 sources ([EGNO] §§7.13, 8.5–8.6; Nikshych 2019 §§3–4), none shared beyond forced formulas. Of the locators the change adds, [EGNO] has the largest share, 1 of 1 (§§7.13 and 8.5), and it keeps the largest share README-wide. Contents not compared: no layer was added, removed or reordered.

Research link: 1.3 and 1.4 are the correspondence between braidings and sections of the forgetful functor from the centre, and the prime, unpointed case of Nikshych's classification of braidings on non-degenerate categories (Nikshych 2019, Theorem 3.2, Corollary 4.8). 3.4 carries the modular identities of [EGNO] §§8.13–8.16 to split fields. This rests on Nikshych (read) and the README's [EGNO].

Scope: mainstream mathematics — 1.3 is the well-known first step of Theorem 3.2, and 1.4 a special case of Corollary 4.8, of Nikshych, Contemp. Math. 728 (AMS, 2019), 155–167 (venue from Crossref; text read on arXiv). 3.4 extends [EGNO] (AMS Surveys 205, 2015) §§8.13–8.16 to split fields.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- **Misprint** in Nikshych 2019 (arXiv:1801.06125v2) at Corollary 4.8, proof, p. 9: the source says the second simple object ranges over `O(F)` but names it `X` again; it should be `Y ∈ O(F)`, as the following line uses; affects nothing.

## For the human reviewers

- none
