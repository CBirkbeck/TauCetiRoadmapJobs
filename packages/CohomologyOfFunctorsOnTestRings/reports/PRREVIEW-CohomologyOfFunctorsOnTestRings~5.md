# Review of CohomologyOfFunctorsOnTestRings (pull request #3298 at 53ce722)
Folder: `TauCetiRoadmap/ShortGRH/CohomologyOfFunctorsOnTestRings/`
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 582 changed lines since `30bd232`. Every statement and route of the new Layer 8 and every **In standard terms** paragraph was computed on sample and degenerate cases and checked against its cited supplier sections, Bhatt–Mathew, the Stacks Project, [ShortProof] and the Mathlib pin: the mathematics holds, and every layer and item on `main` is kept. The one finding is not mathematical: the pull request also changes the umbrella generator, its tests and README, and `umbrellas/GRH.toml`, outside every roadmap folder. There are two small corrections (an unowned step in the route of 8.5, and one sentence of the description) and one format note, none blocking; how the tooling change is reviewed is left to the humans.

## R01 (P2) — The pull request changes four files outside any roadmap folder: `.github/scripts/gen_umbrella.py`, `.github/scripts/test_gen_umbrella.py`, `.github/scripts/README.md` and `umbrellas/GRH.toml`

These files change how the GRH target list is computed for every roadmap under `ShortGRH`. A roadmap review reads roadmap text, so no review of any of the 22 folders reads or runs this code, and it would merge unreviewed. `git diff --stat origin/main...HEAD` lists 285 insertions and 23 deletions in these four files. The change is also coupled to this roadmap: the new key `exclude_layers = ["Comparison with the standard theory"]` matches the heading of this roadmap's Layer 8 word for word. If that heading were reworded, the layer, and the general roadmaps it cites, would silently re-enter the GRH goal.

The smallest change is to move the four files into a pull request of their own, reviewed by whoever maintains the umbrella tooling, and merge it before or together with this one. The description says the umbrella part was a separate pull request before. Otherwise a maintainer should approve them explicitly here. This README needs no change for it.

## C01 — The route of 8.5 (b) uses a form of the valuative criterion that neither the Mathlib pin nor a cited supplier states

The route takes a lift over a valuation ring `O′` of an algebraic closure that dominates `O`, and calls this "the existence part of the valuative criterion with an extension of the valuation ring allowed", equivalent for a quasi-compact morphism to universal closedness. The only input 8.5 names is Mathlib `AlgebraicGeometry.IsProper`. Mathlib's `AlgebraicGeometry.ValuativeCriterion.Existence` (`Mathlib/AlgebraicGeometry/ValuativeCriterion.lean:79`) asks for a lift over `O` itself, and `UniversallyClosed.of_valuativeCriterion` (`:238`) needs that form. Stacks Definition 01KD is also the form without extension. So an implementer has no owned input for the step.

The statement is true. The proof of Stacks Lemma 01KE ((2) ⇒ (1)) uses only the image of the closed point, so a lift over `O′` already makes specializations lift along every base change. Mathlib's `AlgebraicGeometry.universallyClosed_eq_universallySpecializing` (`Mathlib/AlgebraicGeometry/Morphisms/UniversallyClosed.lean:168`) then gives universal closedness. Name this step in the route with Stacks Tag 01KE, and add the Mathlib declaration to 8.5's *Needs:* line and to "What the library already provides".

## C02 — The description says that the Hodge form follows from the étale identification; the head identifies Hodge cohomology separately

The description says: "Cohomology on test rings is étale cohomology for quasi-compact quasi-separated schemes and torsion coefficients; the `ℓ`-adic and Hodge forms follow (CohomologyOfFunctorsOnTestRings Layer 8)." In the head, 8.3 does derive the `ℓ`-adic form from 8.2, but only when the groups modulo `ℓ` are finite. 8.4 identifies Hodge cohomology, an Ext group on Hodge pairs and not a cohomology on test rings, with `⊕_p H^q(X, Ω^p)`. It does so by its own Čech computation, for separated smooth schemes of finite type over a field. A sentence that would be right: "…torsion coefficients; the `ℓ`-adic form follows when the groups modulo `ℓ` are finite, and Hodge cohomology is identified with `⊕_p H^q(X, Ω^p)` for smooth separated schemes of finite type over a field (Layer 8)."

## N01 — 8.9's *Origin:* cites "Atiyah and Bott (1968)" with no theorem

IndexTheory §8.3, on which 8.9 (b) rests, gives Atiyah–Bott II, Theorem 4.12, pp. 458–459. That locator would fit 8.9's *Origin:* line.

## Questions for the author

- In 8.2 (iii), the cone `K(Z)` of `F_ét(Z) → F_T(Z)` "has the same descent". That needs the maps `F_ét(U) → F_T(U)` to be compatible with the Čech pull-backs coherently, as maps of cosimplicial objects, and not only in the homotopy category. Which construction supplies this? It could be the enhanced categories of EtaleCohomologyFoundations §F.1 together with an enhancement of `D(Fun(Test, Ab))`, or a strictly functorial resolution through the exact `Φ`. What stopped me: the route says only "compatible with these pull-backs", and §F.1 enhances étale sheaves but says nothing of functors on test rings.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result |
|---|---|---|---|
| 8.1 (a)–(c) | `A = k̄ × k̄`; control `A = ℤ_p` (not aic) | `k̄×k̄`: `H⁰ = Λ²`, `H^{>0} = 0`, étale covers split factorwise. `ℤ_p`: `H¹(ℤ/ℓ) = ℤ/ℓ ≠ 0` | holds; hypothesis needed |
| 8.1 (a) route | `D(a) ∪ D(b)` with idempotent `e` of 1.2 (iii) | on `e = 1`: `a ∣ b`, so `D(b) ⊆ D(a)`; on `e = 0`: `D(a) ⊆ D(b)`; clopen refinement | holds |
| 8.1 (d) | `Z = Spec ℤ`; `Z = ℙ¹_ℤ` | `ℤ → ∏V_i` (ArcTopologyAndDescent §3.10); `ℙ¹`: two charts, product of two test rings | holds |
| 8.2 (a), degree 1 | `X = Spec ℚ`, `Λ = ℤ/2` | étale `H¹ = ℚ^×/ℚ^{×2}`; test side: `ℚ̄ ⊗ ℚ̄ = C(G_ℚ, ℚ̄)` is a test ring, Čech gives `Hom(G_ℚ, ℤ/2)` | agree |
| 8.2 (a), degree 0 | `X = Spec(k̄ × k̄)` | both sides `Λ²` (locally constant functions on two points) | agree |
| 8.2 (iii) induction | `K ∈ D^{≥−1}`, Čech spectral sequence | `H^m(K(Z)) ⊆ E₁^{0,m} = ∏ H^m(K(Spec B)) = 0` ⇒ `K ∈ D^{≥m+1}` for all `m` | `K = 0` |
| 8.3 (a) Tate term | `M = ℤ_ℓ ⊕ ℤ/ℓ`; `X = ℙ¹_Ω`, `n = 2` | `lim(M[ℓ^k], ×ℓ) = 0`; `lim_k H²(ℤ/ℓ^k) = ℤ_ℓ = M_2` | holds |
| 8.3 hypothesis | `X = Spec ℚ`, `Ω′ = ℚ` | `H¹(ℚ, ℤ/ℓ)` infinite: hypothesis fails, excluded | scope correct |
| 8.4 | `𝔸¹_k`; `ℙ¹_k` | `𝔸¹`: `H⁰ = k[x] ⊕ k[x]dx`, `H¹ = 0`. `ℙ¹`: `H⁰ = k` (`p=0`), `H¹ = k` (`p=1`), `s_t` acts by `t` | matches `⊕H^q(Ω^p)` |
| 6.1 standard terms | `R` étale over `k[x]` | `u(x) = (x, e_1)` ⇒ derivation `dx ↦ e_1`, `Ω¹_{R/k} = R` | holds |
| 8.5 (c) | `ℤ̄` over `ℤ` | ideal `(x(a) − y(a))`; `ℤ̄ → K` lands in every `O` (integral); `ℤ̄` not finitely generated | holds |
| 8.5 (b) control | `𝔸¹_ℤ` | `z = t`, `v(t) < 0`: no lift in (ii); not proper | consistent |
| 8.5 (b) route | Mathlib `ValuativeCriterion.Existence`; Stacks 01KD | both ask a lift over `O`; route gives one over `O′ ⊋ O` | gap: C01 |
| 8.6 (a) | `𝔾_m/k`; node `xy = 0` | `𝔾_m`: chart `k[x,x⁻¹]`, `d = 1`, smooth. Node: no étale chart contains origin; not smooth | both directions |
| 8.7 (a) | trivial torsor `W = Y ⊔ Y`, `Δ = ℤ/2` | `W(K) ×_{Y(K)} W(K) = Δ × W(K)`, one `δ` per pair (`Spec K` connected) | holds |
| 8.7 (b) | Hochschild–Serre, `H^p(Δ, −)` for `p > 0` | kernel and cokernel of the edge map killed by a power of `|Δ|`; vanish after `lim_k`, `⊗ℚ_ℓ` | holds |
| 8.7 (c) | `Spec ℤ[i] → Spec ℤ` | `K ∋ i`: `±i` swapped; `K = ℚ`: empty fibre, allowed by [ShortProof] `IsGaloisCovering.torsor`; `2 = −i(1+i)²` | valid example |
| 3.5 new sentence | [ShortProof] `IsGaloisCovering` | field `torsor`: equal images ⇒ `∃!` `δ`, fields of characteristic `0`; `c` surjective on schemes | matches |
| 8.8 (a) | rows `(1+uv, v)`; `[s:t]` | `ab′ = ba′` ⇔ unit multiple (`λ = ra′ + sb′`); `s` unit ↦ `(0, t/s)`; `t` unit ↦ `(s/t − 1, 1)` | injective, locally onto |
| 8.8 (b) | `g(c) = ℂ`; Kummer square | `𝕋 = lim μ_n = ∏_ℓ ℤ_ℓ(1)`; `χ(1/ℓ)^ℓ = χ(1)` | commutes |
| 8.8 (c) | `A` strictly henselian, `ℓ ∈ A^×` | `H²(ℙ¹_A, ℤ/ℓ) = ℤ/ℓ·c₁`; `H²(ℙ¹, LC) = ℤ/ℓ·η`; `H¹ = 0` ⇒ `Ext²(LC,LC) ≅ H²` | unit multiple |
| 8.9 (a) | `A = (λ)` | `[t¹](1 − λt) = −λ = (−1)¹ tr A` | holds |
| 8.9 (b) | `ℙ¹`, `f = λz`, `h = 0, 1` | `h=0`: `1/(1−λ) + 1/(1−λ⁻¹) = 1 = tr H⁰(O)`; `h=1`: sum `= 1 = tr H¹(Ω¹)` | agree |
| 8.9 (c) | `c = id`; `h > d` | `A = du_y`, `P(1) = det(1−du_y) ≠ 0`; `h > d`: `Ω^h = 0`, sum `0` as in 7.5 | consistent |
| Headline (1), 4.3 terms | `X = ℙ¹_A` | `H²(ℙ¹_A) = ℤ/ℓ = H²(ℙ¹_κ)`; `H⁰ = ℤ/ℓ` both | bijective |
| Headline (2), 5.5 terms | `S` = point | `H*(ℙ¹, LC) = ℤ/ℓ ⊕ ℤ/ℓ·η` | basis |
| Headline (3), 5.6 terms | `g : Spec Ω → Spec A` | stalk at `𝔭`: `H^i(Spec Ω, ℤ/ℓ) = ℤ/ℓ, 0` (`A_𝔭` strictly henselian) | `Rg_*ℤ/ℓ = ℤ/ℓ` |
| Headline (4), 6.6 terms | `c = id` | `n(w) = det(1 − t du)/det(1 − du)` | agrees with 8.9 |
| Headline (5), 7.5 terms | PadicComparison §§8.1 (c), 8.2 at this head | `λ_h(u*x) = Θ_ét(u*v_ét)`, `v_ét ∈ F(−h) ⊗ H^q(Ω^h)` | as stated |
| 3.3 terms | `Spec ∏V_i → Spec R` | onto points in aic valuation rings ⇒ v-cover (extend to algebraic closure) | holds |
| 3.2 terms | Stacks 09YQ | `colim H^p(X_i, F_i) = H^p(lim X_i, F)`, qcqs, affine transitions | matches |
| 8.2 *Origin* | BM21 Prop. 5.2 (p. 37), Thm. 5.4 (p. 38) | torsion `G`, qcqs `R`-schemes: v-descent, then arc-descent | supports |

- Source locators checked against the text: BM21 Proposition 5.2, Lemma 5.3, Theorem 5.4 (`BM21` lines 1535–1566); Stacks Tag 09YQ (étale chapter, line 3458); Stacks Tags 01KD, 01KE, 01KF (schemes chapter, lines 1685–1764). The other targets of the seeded sample lie outside the change: 2.2, 2.5, 2.7, 4.1, 6.3, 7.3, 7.4, and the *Origin:* lines of 3.1, 3.3, 5.5, 5.6, 6.6, 7.5. They were read only where Layer 8 relies on them (2.2, 2.5 (a), 2.6 (b), (c), 6.2 (d)).
- Library declarations opened at the pin: Mathlib `AlgebraicGeometry/ValuativeCriterion.lean:79, :232, :238`, `AlgebraicGeometry/Morphisms/UniversallyClosed.lean:168`, `AlgebraicGeometry/Morphisms/Proper.lean:41`.
- Cross-roadmap citations resolved on `main`: PrismaticCohomology §2.0; ArcTopologyAndDescent §§0.1, 3.2, 3.10, 4.6, 6.1; SchemeAndStackFoundations §§0.8, 0.9, 0.14, 2.2, 2.6, 2.15; EtaleCohomologyFoundations §§F.1, F.2.1, F.2.2, F.2.6, F.3 (`VanishingCycles.finite_H_constantSheaf`, `Suggested.lean:169`), F.4.2, F.4.4, F.4.5, 0.9; IndexTheory §§8.1–8.3; ComplexComparisonPartII §§C-1.1, C1.9; ComplexKahlerGeometry §§2.4, 2.5. PadicComparisonForFunctorCohomology §§6.5, 8.1, 8.2 were checked at this head. All exist, and each supports the use made of it (only C01 lacks an owner).
- [ShortProof] at the pinned commit, `Lib/Cohomology/Etale/Basic.lean`: `IsGaloisCovering`, `IsTangentPoly` and `IsNullFamily` were read and agree with 3.5, 6.6 and 7.5 as used by 8.7 and 8.9.
- The record: the 7 layers of the README at `30bd232` are kept with their titles. The 44 deleted lines are commentary sentences ("does not apply to the cohomology of 1.3", "no comparison … is stated or used"), replaced by the **In standard terms** paragraphs. No item is removed, and no *Needs:* line of Layers 1–7 cites Layer 8.
- Dependency check: `depcheck: 45 roadmaps, 391 edges, 0 problem(s)`. Every new supplier (PrismaticCohomology, ArcTopologyAndDescent, SchemeAndStackFoundations, EtaleCohomologyFoundations, IndexTheory, ComplexComparisonPartII, ComplexKahlerGeometry) is on `main`.
- Elaboration: `lake env lean` on `Suggested.lean` is silent (exit 0). The file is unchanged and declares nothing; its docstring still names each headline as not statable at the pins, and the change adds no headline.
- Overlap check: read PadicComparisonForFunctorCohomology, ArcTopologyAndDescent, ClassicalAdicEtaleCohomology, MotivesAndAlgebraicCyclesPartII, PurityForFlatCohomology. Shared: the identification of `Vⁿ` with `ℓ`-adic étale cohomology, owned here (8.3) and consumed by PadicComparisonForFunctorCohomology 8.1. Strict henselianity of aic valuation rings is argued inline in 8.1's route and stated in ArcTopologyAndDescent §6.1 (route step, not a target). Nothing else is shared.

Source independence: changed passages only; 6 passages compared with 2 sources (BM21 Prop. 5.2, Lemma 5.3, Thm. 5.4 against 8.1's route and 8.2; Stacks 09YQ against 3.2's paragraph; Stacks 01KD–01KF against 8.5's route), none sharing more than four words, which the mathematics forces. Five further passages (8.1 (d), 8.7 (b), 8.8 (d), 8.9 (b), 3.3's paragraph) were compared with the supplier sections they cite, and none is copied. Largest share: [ShortProof], 38 of about 78 locator mentions. Contents: Layer 8 has no counterpart in [ShortProof], and its order 8.1 → 8.2 → 8.3/8.8 → 8.7 is forced by its *Needs:* lines; independent.

Research link: Layer 8 identifies the roadmap's cohomology with torsion étale cohomology through the v- and arc-descent of Bhatt–Mathew (2021, Prop. 5.2, Thm. 5.4). It reads Layers 4–7 as proper and smooth base change (SGA 4, 1973) and the holomorphic Lefschetz formula (Atiyah–Bott, 1968), which the ShortGRH route uses to build Galois representations. This rests on the README's statement of purpose and on BM21 pp. 37–38.

## Not verifiable

- Atiyah–Bott, *A Lefschetz fixed point formula for elliptic complexes II* (1968): not read, so the Theorem 4.12 locator is taken from IndexTheory §8.3; 8.9 (b) was checked by computation instead.
- Milne, *Lectures on Étale Cohomology*, for Hochschild–Serre: not opened, since it is cited only through SchemeAndStackFoundations §2.15.
- The umbrella generator and its tests (R01) were not read line by line or run: they are tooling, not roadmap text.

Automatic checks set aside as false positives: the process-word scanner's hit at README line 1148, "(b) has only to be checked over algebraically closed fields", in untouched text of 5.5. It is the mathematical "it suffices to check", not narrative about the work.

## Source issues

- none

## For the human reviewers

- Besides the README, the pull request changes repository tooling: `.github/scripts/gen_umbrella.py`, its tests and README, and `umbrellas/GRH.toml`. Who reviews that tooling is for a maintainer to decide.
- `umbrellas/GRH.toml` leaves out the layers titled exactly "Comparison with the standard theory", which is this roadmap's Layer 8 heading. If that heading is later reworded, the layer silently rejoins the GRH goal.
