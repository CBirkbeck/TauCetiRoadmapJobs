# Review of BraidedFusionAndModularData (pull request #9792 at de06a88)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 121 changed lines since `83e3e2c`. Accepted. The three added sections were checked statement by statement and are correct: the bijection between braidings and strict monoidal sections of the centre (1.3), the count of exactly two braidings (1.4, proof followed step by step and compared with Nikshych's Corollary 4.8, read at its locator), and the transfer of §3.3 to split fields of characteristic zero (3.4, every cited PresentationsOfMonoidalCategories section opened on main, the `C₃` and Fibonacci Checks recomputed). The three corrections and the format note of the previous review are repaired except the numbering collision, which only a merge can settle. There is one small correction and one format note, neither blocking; nothing is left for a human to decide beyond the final approval.

## C01 — Two other open pull requests also add a §1.3 and a §3.4 to this README

#7707 adds a section 1.3 on invertible objects and pivotal structures, and #6762 adds a section 3.4 on nondegenerate subcategory factorization. The second to merge renumbers its addition and its citations. For this pull request those are the citation of 1.3 in 1.4 (the proof and the *Needs:* line), of 1.4 in 3.4 (text and *Needs:* line), and "Section 3.4" in the PresentationsOfMonoidalCategories paragraph of the supplier contracts (line 448).

## N01 — The References entry for [EGNO] does not list the locators 1.3 uses

Section 1.3 (line 119) cites [EGNO] §§7.13 and 8.5, which exist and hold the definition of the centre and its braiding (Definition 7.13.1, Proposition 8.5.1), but the References entry lists only §§8.6, 8.13–8.16 and 8.19–8.20. Adding "7.13, 8.5" there would do. A locator for the bijection itself is also available in a source the README now cites: the first sentence of the proof of [Nik19] Theorem 3.2 records it, for fusion categories, as well known.

## Previous findings

The previous report (round 48, at `6ae2edf`) accepted with no finding. Its remarks at this head:

- Its C01 (1.4 presented as unsourced): repaired. Line 144 now reads "This is the case of one prime factor of [Nik19] Corollary 4.8", the reference is added (lines 470–472), and the description says the same.
- Its C02 (`D ≠ 0` for pre-modular `C` had no named input): repaired. The *Needs:* line of 3.4 (lines 357–359) names `TauCeti.globalDim_ne_zero`, applied to `C_K`. The declaration requires an algebraically closed field of characteristic zero, which `K` is.
- Its C03 (numbering collisions): stands, as C01 above; it cannot be repaired before one of the pull requests merges.
- Its N01 (the splitting Check named no failing statement): repaired. The Check (lines 370–373) now gives the instance `2·1 + 2·2 = 2·2`, recomputed below.

## Verified sound

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| 1.3 braidings ↔ strict monoidal sections of `Center C` | one-object category; `Vec_ℂ(C₂)`, trivial associator | 1 and 1; bicharacters with `c(1,1) = ±1`: 2 braidings; centre has 4 simples, 2 per grade, 2 sections | holds | none |
| 1.3 Check on non-monoidal `η` | `Vec(C₂)`, `η_0 = 1`, `η_1 = 2` | new tensor comparison at `(1,1)` is `η_0/η_1² = 1/4 ≠ 1`; half-braidings unchanged since `s(η_X)` is a centre map | Check true | none |
| 1.4 exactly two braidings | Fibonacci; `Fib ⊠ Fib`; `Rep(A₅)`; `Vec_k` | Fib: 2, `θ_τ = ζ³ = e^(−4πi/5)` and inverse; `τ⊠τ` simple, 4 braidings; `A₅`: products have dim ≥ 9 > 5, braiding symmetric; `Vec`: 1 | holds; each hypothesis needed | none |
| 1.4 proof | `s(X) ≅ G(A ⊠ B)`, `A ⊗ B ≅ X` | `End s(X) ⊆ End X = k`, so simple; `A` or `B ≅ 𝟙`; scalar iso fixes the half-braiding; mixed kinds give `s(X ⊗ Y) ≅ G(X ⊠ Y)` simple | sound | none |
| 1.4 against [Nik19] Cor. 4.8 | unpointed, one prime factor | Cor. 4.8: `2^n` braidings for `n` prime factors, `B_pt = Vec`; a proper nondegenerate `D` gives `C ≃ D ⊠ D′` and a simple product, so `n = 1`: 2 | agrees | none |
| 3.4 identities over split `k` | `C₃` over `ℚ(z)`; Fibonacci over `ℚ(ζ)` | `τ+ = −i√3`, `τ− = i√3`, product 3 = `D`; `S² = 3E`; `S² = (φ+2)I`, `φ+2 = 3.618 = √5·φ`, `(ζ−ζ⁻¹)² = −3.618` | holds | none |
| 3.4 Check on `(ST)³` | `C₃`, `S_ab = z^(−2ab)`, `θ_a = z^(−a²)` | with `diag(θ⁻¹)`: `(ST)³ = τ−S²` true; with `diag(θ)`: cube `= 3τ+ I` true, `= τ+S²` false | Check true | none |
| 3.4 `D ≠ 0`, pre-modular | symmetric `Rep(C₂)` | `S` all ones, singular; `D = 2 ≠ 0`; input `TauCeti.globalDim_ne_zero` over `K` now named | holds | none |
| 3.4 splitting Check | `Rep(C₃)` over `ℚ` | `V ⊗ V = 2·𝟙 ⊕ V`, `N_VV^𝟙 = N_VV^V = 2`, `d_V = 2`: left side 6, right side 4 | Check true | none |
| 3.4 Check on the centre | `Vec(C₃)` over `ℚ` | half-braidings on `δ_g` ↔ characters `C₃ → ℚ^×`: only the trivial one; others need `z` | Check true | none |
| 3.4 two braidings over `k` | Fibonacci over `ℚ(ζ)` | `R^ττ_𝟙 = ζ⁻²`, `R^ττ_τ = −ζ⁻¹` and their inverses lie in `ℚ(ζ)`, distinct; R-symbols unique, `k → K` injective | holds | none |
| 3.4 characters exhaust | `C₃` over `ℚ(z)` | 3 characters `a ↦ z^(−2ab)`, rank 3; a map to `k` extends to `K`, where there are exactly 3 | holds | none |
| 1.2 (cited by 1.4) | Fibonacci; `Rep(C₂)` | `det S = −(φ+2) ≠ 0`; `S` singular, `C′ = C`; [DGNO] Prop. 3.7 (i)–(iii) as cited | holds | none |
| 3.3 fusion-character identity (cited by 3.4) | Fibonacci, `i = j = τ`, `a = τ` | `S_𝟙τ + S_ττ = φ − 1`; `S_ττ²/d_τ = 1/φ = φ − 1` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 3.4 | PresentationsOfMonoidalCategories §0.2 | yes, main | yes | `map` along a ring homomorphism, entrywise |
| 3.4 | PresentationsOfMonoidalCategories §2.2 | yes, main | yes | unique F-symbols from a normalized fusion basis |
| 3.4 | PresentationsOfMonoidalCategories §2.3 | yes, main | yes | `Model (extract C) ≌ C`, monoidal |
| 3.4 | PresentationsOfMonoidalCategories §2.4 | yes, main | yes | over a field the model is abelian, finite semisimple, with `fusionCoeff = N` |
| 3.4 | PresentationsOfMonoidalCategories §4.1 | yes, main | yes | R-symbols give a braiding of the model |
| 3.4 | PresentationsOfMonoidalCategories §4.2 | yes, main | yes | a braiding has exactly one family of R-symbols; reconstruction is braided |
| 3.4 | PresentationsOfMonoidalCategories §4.5 | yes, main | yes | reversal commutes with `map` and is `reverseBraiding` |
| 3.4 | PresentationsOfMonoidalCategories §5.2 | yes, main | yes | rigidity of the model |
| 3.4 | PresentationsOfMonoidalCategories §5.3 | yes, main | yes | rigid `C` gives the involution |
| 3.4 | PresentationsOfMonoidalCategories §6.1 | yes, main | yes | pivotal structures as units `t_a` |
| 3.4 | PresentationsOfMonoidalCategories §6.2 | yes, main | yes | dimensions from `t_a`, `s_a` |
| 3.4 | PresentationsOfMonoidalCategories §6.3 | yes, main | yes | spherical criterion over a nontrivial ring |
| 3.4 | PresentationsOfMonoidalCategories §7.1 | yes, main | yes | twist formula; its `ℤ/3` Check gives `θ_a = ζ^(−a²)` |
| 3.4 | PresentationsOfMonoidalCategories §7.2 | yes, main | yes | S-matrix formula in this roadmap's convention; transparency under injective `f`; base change of `d`, `θ`, `S` |

Downstream use: 1.4, 7 clauses: `k` → hypothesis; braided fusion `C` → existing carriers; trivial transparent centre → §0.1; `C ≄ Vec_k` and product condition → hypotheses; braidings as sections → §1.3 with Mathlib `CategoryTheory.Center`; `C ⊠ C^rev ≃ Z(C)` → §1.2; reverse → Mathlib `CategoryTheory.reverseBraiding`.

Downstream use: 3.4, 8 clauses: split `k` → hypothesis; presentation → PresentationsOfMonoidalCategories §§2.2, 4.2; reconstruction → §§2.3–2.4 there; base change → §§0.2, 7.2 there; rigid, pivotal, spherical data → §§5.2–5.3, 6.1–6.3 there; `S`, `θ`, `d`, transparency → §§7.1–7.2 there; identities over `K` → §3.3; `D ≠ 0` → `TauCeti.globalDim_ne_zero`.

- Source locators checked against the text: 4. [Nik19] Corollary 4.8 (arXiv v2, statement and proof; work over an algebraically closed field of characteristic 0, Nik19 line 13) and the proof of Theorem 3.2 (Nik19 line 190); [EGNO] Definition 7.13.1 and Proposition 8.5.1; [DGNO] Proposition 3.7 (DGNO line 1039).
- Library declarations opened at the pins: Mathlib `CategoryTheory.HalfBraiding`, `CategoryTheory.Center`, `Center.forget`, `Center.ofBraided` with its monoidal instance (`Mathlib/CategoryTheory/Monoidal/Center.lean`), `CategoryTheory.reverseBraiding` (`Mathlib/CategoryTheory/Monoidal/Braided/Basic.lean`); Tau Ceti `TauCeti.globalDim_ne_zero` (`TauCeti/CategoryTheory/Monoidal/Pivotal/Character.lean`). Neither library states the bijection of 1.3 or the count of 1.4.
- Cross-roadmap citations resolved: the 14 above, on main; Layer 7 of PresentationsOfMonoidalCategories is on main.
- Dependency check: `depcheck: 167 roadmaps, 1134 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 83e3e2c0d9d9 (CYCLE, UNRESOLVED and HELD block)`. The worker's automatic checks all passed.
- Elaboration of `TauCetiRoadmap/BraidedFusionAndModularData/Suggested.lean`: 15 `sorry` warnings and nothing else. The change adds no declaration; the Summary names none of 1.3, 1.4, 3.4 as a headline theorem.
- Merge-base comparison: 4 layers, none removed, retitled or renumbered; 0 deleted lines. The new headings take the next free ids at the ends of Layers 1 and 3. The added list lines (448–449, 470–472) are true, name only what 3.4 uses and what 1.4 cites, and carry no statement, proof or instruction. No file outside the folder changes; `metadata.toml` has `core = true`.
- Pull request text: title and description agree with the head (three sections added, no existing section changed, 1.4 attributed to Corollary 4.8, 3.4 the roadmap's own).
- Filed text: none found.

Overlap check: read PivotalSpherical, ConcreteFusionCategories and PresentationsOfMonoidalCategories on main, and TypeAFusionReconstruction at its open head; nothing shared. PresentationsOfMonoidalCategories' scope hands the relations between `S` and `T` and the Verlinde formula to this roadmap, which 3.4 respects. The two id collisions are C01.

Source independence: changed passages only; 7 passages compared (statement, proof and Checks of 1.3 and 1.4, the reference entry, the statement of 3.4) with 2 sources ([Nik19] §§3–4, [EGNO] §§7.13, 8.5), none shared: the proof of 1.4 is a different argument from the source's. Largest share [EGNO], 20 of 24 source mentions README-wide. Contents not compared: no layer added, removed or reordered.

Research link: 1.3 is the bijection recorded as well known in the proof of Theorem 3.2 of Nikshych (2019); 1.4 is the one-prime-factor case of its Corollary 4.8; 3.4 carries the identities of [EGNO] §§8.13–8.16 to split fields. Rests on Nikshych (read) and the README's [EGNO].

Scope: mainstream mathematics — 1.3 and 1.4 are stated in Nikshych, Contemporary Mathematics 728 (AMS, 2019), 155–167 (venue read from the Crossref record of its DOI; text read on arXiv); 3.4 states the theorems of [EGNO] (AMS Mathematical Surveys and Monographs 205, 2015) §§8.13–8.16 under a weaker hypothesis on the field.

## Filed text

Filed text: none found.

## Not verifiable

- none

## Source issues

- **Misprint** in Nik19 at Corollary 4.8, proof, printed p. 9: the source says both simple objects, one from each factor, are called `X`; it should be `Y` for the object of the second factor, as the next display uses; affects nothing.

## For the human reviewers

- none
