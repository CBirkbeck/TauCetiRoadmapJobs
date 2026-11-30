# Review of CohomologyOfFunctorsOnTestRings (pull request #3298 at 7660caf)
Folder: `TauCetiRoadmap/ShortGRH/CohomologyOfFunctorsOnTestRings/`
**Verdict:** accepted

**Summary.** A review of the change against `main`: 591 changed lines since `30bd232`. Every statement and proof route of the new Layer 8 and every **In standard terms** paragraph was recomputed on sample and degenerate cases and read against the supplier sections it cites, Bhatt–Mathew, the Stacks Project, [ShortProof] and the Mathlib pin; the mathematics holds, the seven layers of `main` are kept with their items, and the previous review's finding and remarks are repaired. Accepted, with two small corrections to the pull request's description and one format note, none blocking. One point is left to the humans: the description makes the merge depend on another pull request that this head does not contain.

## C01 — The description does not say that this roadmap gains suppliers

A reader of the description learns the new suppliers of six roadmaps one by one (SecondMomentsOfPoincareSeries, AbelianSchemesWithThetaStructuresAndTheirCohomology and so on) but nothing for this one, although its dependency set changes most. At `30bd232` the only roadmaps on a *Needs:* line were ArcTopologyAndDescent (§0.1) and PadicComparisonForFunctorCohomology; the general roadmaps were named only as counterparts that "do not apply". At this head the *Needs:* lines of 8.1–8.9 consume PrismaticCohomology §2.0, ArcTopologyAndDescent §3.10, SchemeAndStackFoundations §§0.8, 0.9, 0.14, 2.2, 2.6, 2.15, EtaleCohomologyFoundations §§F.1, F.3, F.4.2, F.4.4, F.4.5, 0.9, IndexTheory §8.3, ComplexKahlerGeometry §§2.4, 2.5 and ComplexComparisonPartII §§C-1.1, C1.9; the last roadmap is not named at all at `30bd232`.

A sentence that would be right, beside the other supplier paragraphs: "CohomologyOfFunctorsOnTestRings gains seven suppliers, all on main, which only the *Needs:* lines of its Layer 8 name: PrismaticCohomology (§2.0), ArcTopologyAndDescent (§3.10), SchemeAndStackFoundations (§§0.8, 0.9, 0.14, 2.2, 2.6, 2.15), EtaleCohomologyFoundations (§§F.1, F.3, F.4.2, F.4.4, F.4.5, 0.9), IndexTheory (§8.3), ComplexKahlerGeometry (§§2.4, 2.5) and ComplexComparisonPartII (§§C-1.1, C1.9)."

## C02 — The description says the umbrella "generated from this branch has the counts of main"; this branch has no `exclude_layers`

The sentence reads: "With `exclude_layers` of #3225 the comparison layers are outside the GRH umbrella's goal, and the umbrella generated from this branch has the counts of main (131 areas, 181 roadmaps, 3,799 items)." At this head the string `exclude_layers` occurs neither under `umbrellas/` nor under `.github/scripts/`, and the pull request changes no file outside the 22 roadmap folders (the earlier head carried that tooling; this one does not). So the generator of this branch reads Layer 8 of this roadmap, and the other 21 comparison layers, as part of the goal, and the counts are not those of `main`. A sentence that would be right: "…and the umbrella generated from this branch merged with #3225 has the counts of main (…)."

## N01 — The route of 8.1 (a) re-argues that `A_𝔭` is strictly henselian; ArcTopologyAndDescent §6.1 states it

ArcTopologyAndDescent §6.1 (Strictly henselian valuation calculations) gives strict henselianity of an aic valuation domain and its localisations (BM21, Lemma 5.3). The route of 8.1 (a) could cite it for that step and keep its own argument for the passage from the local rings to a section over `Spec A`, which §6.1 does not contain.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 8.1 (a), refinement step | `D(a) ∪ D(b)`, idempotent `e` of 1.2 (iii): `a ∣ eb`, `b ∣ (1−e)a` | on `e = 1`: `a ∣ b`, `D(b) ⊆ D(a)`; on `e = 0`: `b ∣ a`, `D(a) ⊆ D(b)`; two clopen pieces | holds |
| 8.1 (a)–(c) | `A = k̄ × k̄`; control `ℤ_p` (not aic) | `k̄ × k̄`: `H⁰ = Λ²`, `H^{>0} = 0`. `ℤ_p`: `H¹(ℤ/ℓ) = ℤ/ℓ ≠ 0`, so aic is needed | holds |
| 8.1 (d) | `Z = Spec R`; `Z = ℙ¹_ℤ` | `R → ∏V_i` (ArcTopologyAndDescent §3.10), product a test ring by 1.2 (a), (b); two charts give a product of two test rings | holds |
| 8.2 (a) | `X = Spec B`, `B` test; `X = Spec ℚ`, `Λ = ℤ/2`, degree 1 | `Spec B`: both sides `LC_Λ(B)` in degree 0. `Spec ℚ`: étale `ℚ^×/ℚ^{×2}`; Čech over `ℚ̄ ⊗ ℚ̄` gives `Hom(G_ℚ, ℤ/2)` | agree |
| 8.2 route (iii) | `K ∈ D^{≥−1}`, Čech spectral sequence `E₁^{p,q} = ∏ H^q(K(U_{i_0…i_p}))` | if `K` vanishes below `m`: `H^m(K(Z)) ⊆ E₁^{0,m} = ∏ H^m(K(Spec B)) = 0` | `K = 0` |
| 8.3 (a) | `M_{n+1} = ℤ_ℓ ⊕ ℤ/ℓ`; `ℙ¹_Ω`, `n = 2` | `M[ℓ^k] = ℤ/ℓ` with transition `×ℓ = 0`, so the limit is `0`; `lim_k H²(ℤ/ℓ^k) = ℤ_ℓ = M_2` | holds |
| 8.3 hypothesis | `X = Spec ℚ`, `Ω′ = ℚ` | `H¹(ℚ, ℤ/ℓ)` infinite; excluded by the finiteness hypothesis | scope right |
| 8.4 | `𝔸¹_k`; `ℙ¹_k` | `𝔸¹`: `H⁰ = k[x] ⊕ k[x]dx`, `H¹ = 0`. `ℙ¹`: `H⁰ = k` (`p = 0`), `H¹ = k` (`p = 1`), `s_t` acts by `1`, `t` | matches `⊕ H^q(Ω^p)` |
| 8.5 (b) route | Stacks 01KE, (2) ⇒ (1); `𝔸¹_ℤ` as control | lift over `O′ ⊇ O`: closed point of `Spec O′` lies over that of `Spec O`, so `x′ ⇝ x` over `s`. `𝔸¹`: `v(t) < 0`, no lift | holds |
| 8.5 (c) | `ℤ̄` over `ℤ` | `ℤ̄ → K` lands in every valuation ring (integral over `ℤ`); `ℤ̄` not of finite type | holds |
| 8.6 (a) | `𝔾_m`; node `xy = 0`; `X = ∅` | `𝔾_m`: chart `k[x, x⁻¹]`, `d = 1`. Node: no chart étale over `𝔸¹` contains the origin. `∅`: both sides hold for every `d` | both directions |
| 8.7 (a), (c) | trivial torsor `Y ⊔ Y`; `Spec ℤ[i] → Spec ℤ` | torsor: `W(K) ×_{Y(K)} W(K) = Δ × W(K)`. `ℤ[i]`: `±i` distinct in characteristic 0, equal in characteristic 2; `2 = −i(1+i)²` | holds |
| 8.7 (b) | Hochschild–Serre, `H^p(Δ, −)`, `p > 0` | kernel and cokernel of the edge map killed by a power of `∣Δ∣`, zero after `lim_k` and `⊗ ℚ_ℓ` | holds |
| 3.5 new sentence | [ShortProof] `IsGaloisCovering` | field `torsor`: equal images ⇒ `∃!` `g`, `CharZero`; field `surjective` on schemes; empty fibres allowed | matches |
| 8.8 (a) | rows `(a, b)`, `(a′, b′)` with `ab′ = ba′`; `[s : t]` | `λ = ra′ + sb′` with `ra + sb = 1`: `λa = a′`, `λb = b′`. `s` unit ↦ `(0, t/s)`; `t` unit ↦ `(s/t − 1, 1)` | injective, locally onto |
| 8.8 (b) | `g(c) = ℂ` | `𝕋 = lim_n μ_n = ∏_ℓ ℤ_ℓ(1)`; `χ(1/ℓ)^ℓ = χ(1) = 1`; identity on the last `G_m` | commutes |
| 8.8 (c), (d) | `A` strictly henselian, `ℓ ∈ A^×`; control residue characteristic `ℓ` | `H²(ℙ¹_A, ℤ/ℓ) = ℤ/ℓ·c₁`; `Ext²(LC, LC)` is `H²` since `H¹ = 0`. Control: `H²(ℙ¹_κ, ℤ/ℓ) = 0` by Artin–Schreier; excluded by `ℓ ∈ A^×` in 4.3, 5.5, 5.6 | holds; hypothesis needed |
| 8.9 (a), (b) | `ℙ¹`, `f = λz`, `h = 0, 1` | `h = 0`: `1/(1−λ) + 1/(1−λ⁻¹) = 1 = tr H⁰(O)`. `h = 1`: `−λ/(1−λ) − λ⁻¹/(1−λ⁻¹) = 1 = (−1)(−1) tr H¹(Ω¹)` | agree |
| 5.6 in standard terms | `g : Spec Ω → Spec A`, `ℓ ∈ A^×` | stalk of `Rg_*ℤ/ℓ` at `𝔭`: `H^i(Spec Ω) = ℤ/ℓ, 0`; EtaleCohomologyFoundations §F.2.2 asks torsion invertible on the base | applies |
| 4.3 in standard terms | `X = ℙ¹_A` | `H²(ℙ¹_A) = ℤ/ℓ = H²(ℙ¹_κ)`; §F.2.1 has no invertibility hypothesis; §F.2.2 states invariance under separably closed extensions | consistent |
| 5.2 closing sentence | EtaleCohomologyFoundations §F.2.6 | finite type over separably closed `k`, finite `Λ` killed by `n ∈ k^×`: the hypotheses the sentence gives | matches |
| 3.3 in standard terms | `Spec V → Y`, `V` any valuation ring | extend `V` to an aic valuation ring `V′` of an algebraic closure; the `V′`-point lifts | v-cover |
| 7.5 in standard terms | PadicComparisonForFunctorCohomology §§8.1 (c), 8.2 (a), (b) at this head | `λ_h(u*x) = Θ_ét(u*v_ét)`, `v_ét ∈ F(−h) ⊗ H^q(Y_F, Ω^h)`; no identification of `λ_h` | as stated |
| 8.2 *Origin* | BM21 Proposition 5.2, Theorem 5.4 | torsion sheaf, qcqs `R`-schemes: v-descent (BM21 line 1535), arc-descent (BM21 line 1560) | supports |

- Source locators checked against the text: BM21 Proposition 5.2, Lemma 5.3, Theorem 5.4 (BM21 lines 1535–1566, arXiv 1807.04725v4); Stacks Tags 01KD, 01KE, 01KF (schemes chapter, lines 1685–1764); Atiyah–Bott II Theorem 4.12 as IndexTheory §8.3 gives it. Of the seeded sample, 8.7 and 8.8 lie in the change and 5.2, 5.6, 6.1 have changed paragraphs: all five were checked; 2.3, 2.4, 2.6, 4.4, 5.3, 5.4, 6.2, 6.4, 7.1, 7.3 are untouched and were read only where Layer 8 uses them (2.3 (a), (b), 2.4, 2.6 (b), (c), 6.2 (d)).
- Library declarations opened at the pin: Mathlib `AlgebraicGeometry.universallyClosed_eq_universallySpecializing` (`Mathlib/AlgebraicGeometry/Morphisms/UniversallyClosed.lean:168`), which states `UniversallyClosed = (topologically SpecializingMap).universally ⊓ QuasiCompact`, as 8.5 (b) uses it.
- Cross-roadmap citations resolved on `main`: PrismaticCohomology §2.0; ArcTopologyAndDescent §§0.1, 3.2, 3.10, 4.6, 6.1; SchemeAndStackFoundations §§0.8, 0.9, 0.14, 2.2, 2.6, 2.15; EtaleCohomologyFoundations §§F.1, F.2.1, F.2.2, F.2.6, F.3 (`VanishingCycles.finite_H_constantSheaf`, its `Suggested.lean:169`), F.4.2, F.4.4, F.4.5, 0.9; IndexTheory §§8.1–8.3; ComplexComparisonPartII §§C-1.1, C1.9; ComplexKahlerGeometry §§2.4, 2.5. PadicComparisonForFunctorCohomology §§3.1, 6.5, 8.1, 8.2 at this head. All exist and support the use made of them.
- [ShortProof] at the cited commit `72fead1`, `Lib/Cohomology/Etale/Basic.lean:1037`: `IsGaloisCovering` read against the sentence added to 3.5.
- The record: the 7 layers of the README at `30bd232` are kept with their titles and items; the 45 deleted lines are commentary ("does not apply to the cohomology of 1.3", "no comparison … is stated or used") replaced by the **In standard terms** paragraphs; no *Needs:* line of Layers 1–7 cites Layer 8.
- Previous review: its finding (four tooling files changed outside the roadmap folders) is repaired: the diff against `main` now touches only the 22 READMEs under `TauCetiRoadmap/ShortGRH/`, and the family's index files are unchanged. Its C01 is repaired (8.5 (b): "the argument for a lift over `O` itself (Stacks Project, Tag 01KE) uses only the image of the closed point", with the Mathlib declaration on the *Needs:* line and in the library list); its C02 is repaired (the description now says "by a separate Čech computation"); its N01 is repaired (8.9: "Theorem 4.12, pp. 458–459").
- Dependency check: `depcheck: 45 roadmaps, 391 edges, 0 problem(s)`. Elaboration: `lake env lean` on `Suggested.lean` is silent, exit 0; the file is unchanged, declares nothing, and its docstring names each of the five headlines as not statable at the pins; the change adds no headline, so no one-tactic probe applies.
- Overlap check: read PadicComparisonForFunctorCohomology, ArcTopologyAndDescent, ClassicalAdicEtaleCohomology (through ArcTopologyAndDescent §6.1), EtaleCohomologyFoundations, QuasicoherentSheavesOnPrestacks (its "test rings" are all rings, another notion). Shared: the identification of `Vⁿ` with `ℓ`-adic étale cohomology, owned here (8.3) and consumed by PadicComparisonForFunctorCohomology §8.1; strict henselianity of aic valuation rings, owned by ArcTopologyAndDescent §6.1 and re-argued in the route of 8.1 (N01). Nothing else shared.

Source independence: changed passages only; 5 passages compared with 2 sources (the routes of 8.1 (a) and 8.2 and the *Origin:* of 8.2 against BM21 Proposition 5.2, Lemma 5.3, Theorem 5.4; the route of 8.5 (b) against Stacks 01KD–01KF), none sharing more than four consecutive words, which the mathematics forces; five further passages (4.3, 5.6, 5.2, 7.5 paragraphs, 8.9 (b)) compared with the supplier sections they cite, none copied. Largest share [ShortProof], 39 section lines; the added Layer 8 carries no [ShortProof] line and its order (8.1 → 8.2 → 8.3 → 8.7; 8.2, 8.4 → 8.8; 8.6 → 8.9) is forced by its *Needs:* lines: independent. The contents of [ShortProof] beyond the one file opened were not compared.

Research link: Layer 8 identifies the roadmap's cohomology with torsion étale cohomology through the v- and arc-descent of Bhatt–Mathew (2021, Proposition 5.2, Theorem 5.4), and reads Layers 4–7 as proper and smooth base change (SGA 4) and the holomorphic Lefschetz formula (Atiyah–Bott 1968), used in the ShortGRH route to Galois representations. Rests on the README's purpose and BM21 pp. 37–38.

## Not verifiable

- Stacks Project, Tag 09YQ (3.2's paragraph): not opened this round; SchemeAndStackFoundations §2.15, cited beside it, was resolved by its heading only.
- Atiyah–Bott, *A Lefschetz fixed point formula for elliptic complexes II* (1968): not read; the locator Theorem 4.12, pp. 458–459 is the one IndexTheory §8.3 gives, and 8.9 (b) was checked by computation.
- The other pull request the description names as a prerequisite: not read (no file of it is in this head).

Automatic checks set aside as false positives: the process-word scanner's hit in the method paragraph of 5.5 (README line 1148), "(b) has only to be checked over algebraically closed fields", in untouched text; it is the mathematical "it suffices to check", not narrative about the work.

## Source issues

- none

## For the human reviewers

- The description states a merge order, "#3225 → this pull request", for an `exclude_layers` key that neither this head nor `main` contains (`umbrellas/`, `.github/scripts/`). Whether to hold this merge for that change is a maintainer's decision.
- The source with the largest share of locators is [ShortProof], a public formal-proof repository (`grh` of `lsernau/grh-lean` at `72fead1`), not a refereed text; only `Lib/Cohomology/Etale/Basic.lean` was opened this round.
