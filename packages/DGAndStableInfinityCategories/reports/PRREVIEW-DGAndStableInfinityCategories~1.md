# Review of DGAndStableInfinityCategories (pull request #7173 at af3dda3)
**Verdict:** needs changes

**Summary.** Needs changes, for seven findings. Mathematically: §3.1 says that a functor of stable ∞-categories is fully faithful exactly when it is fully faithful on homotopy categories, which is false without exactness. Four Checks fail when `k = 0` or for the zero category. The `Ind` equivalence of §3.1 and the triangulated structure on the homotopy category of a stable ∞-category are both used without a provider. Several statements are also owned by open roadmaps (LocalizationOfDGCategories; StableInfinityCategories and DerivedInfinityCategories), and the projective model structure can be stated at the pins but is missing from `Suggested.lean`. There are nine small corrections and two format notes, and one point is left for the human reviewers: an unsourced step in §4.4 on which the comparison theorem rests.

## R01 (P2) — §3.1 says a functor of stable ∞-categories is fully faithful (or an equivalence) exactly when it is so on homotopy categories; this is false without exactness

§§5.2 and 6.1 rely on this sentence (§3.1, lines 343–345), and as written it asks an implementer to prove something false. Counterexample: let `k` be a field and `F : Perf(k) → Perf(k)` the composite of `Perf(k) → N(h Perf(k)) → N(grVect_k)` (total homology, an equivalence of 1-categories over a field) with the nerve of `V ↦ ⊕ V_n[n]` into the dg nerve. Then `hF ≅ id` is an equivalence. But `F` factors through the nerve of a 1-category, so it sends `π₁ Map(k, k[1]) = Hom(k[1], k[1]) = k` to `0`, while `π₁ Map(Fk, F(k[1])) = k`. So `F` is not fully faithful. BGT Proposition 5.10 and Corollary 5.11 (BGT line 1577) concern maps in `Cat^ex_∞`, and their proof uses `π_n map(a, b) = π_0 map(Σⁿ a, b)`, which needs exactness. Fix: write "An exact functor of stable ∞-categories …".

## R02 (P2) — Four Checks are false when `k = 0` or for the zero category

`k` is an arbitrary commutative ring (Convention 1), and §1.4's Check already assumes `k ≠ 0`. These four do not:

- **§1.3, second Check (line 186).** For `k = 0`, `k ⊕ kε = 0`, so the dg functor is an isomorphism and hence a quasi-equivalence.
- **§2.2, first Check (line 309).** For `k = 0`, the one object has zero endomorphism complex and is a zero object. The dg nerve is `Δ[0]`, which is stable (`SSet.stdSimplex.isStable_zero`).
- **§2.3 Check (line 332).** For `k = 0`, the inclusion is an isomorphism.
- **§3.1, first Check (line 356).** The zero category is abelian, and its nerve `Δ[0]` is stable.

Fix: add "for `k ≠ 0`" to the first three and "nonzero" to the fourth.

## R03 (P2) — §3.1 attributes `Ind : Cat^perf_∞ ≃ Pr^L_{st,ω}` to EnhancedDerivedSheaves §E5:presentability.1, which does not state it

§3.2 item 3 transports the symmetric monoidal structure along this equivalence, and §5.3 item 4 composes with it, so as written the step has no provider (§3.1, lines 347–349).

- **What the cited section states.** EnhancedDerivedSheaves §E5:presentability.1 (its README, lines 1619–1641 on main) gives `Ind`, its universal property, and that the compact objects of `Ind(C)` are `C` for idempotent-complete `C`.
- **What it omits.** Neither essential surjectivity (every compactly generated presentable stable ∞-category is `Ind` of its compact objects) nor the comparison of functor spaces.
- **Where it is stated.**
  - HA Lemma 5.3.2.9(1), p. 900 (HA line 34014): `Ind_κ` is an equivalence from `Cat∞(K)` to `Pr^L_κ`.
  - Cohn Proposition 4.12 (Cohn line 931) states the stable case, citing HTT 5.5.7.10.

Fix: state the equivalence as this roadmap's own §3.1 target with those locators (`κ = ω`, restricted to stable objects). Keep the EnhancedDerivedSheaves citation for `Ind` and its compact objects.

## R04 (P2) — No supplier provides the triangulated structure on the homotopy category of a stable ∞-category (HA Theorem 1.1.2.14), which the second headline and §§6.1 and 7.3 use

The headline comparison `H⁰(C) ≃ h N_dg(C)` "as triangulated categories" (lines 22–23, §2.2 line 289) needs a triangulated structure on `h N_dg(C)`. §2.2 cites only HA for it, and its *Needs:* line names no provider.

- **Tau Ceti.** No `Pretriangulated` structure on the homotopy category of a stable quasicategory at the pin (nothing under `TauCeti/AlgebraicTopology/Quasicategory/`).
- **Main.** EnhancedDerivedSheaves §§E0.6 and E5:abstract.4, and GeneralAlgebraicKTheoryPartII §3.1, use this structure as imported but do not state it.
- **Open roadmaps.** It is stated as a target by StableInfinityCategories §1.7 (its README line 555, in #2270).

Fix: either state HA Theorem 1.1.2.14 as a target of §3.1 (carriers: Mathlib's `CategoryTheory.Pretriangulated` and `CategoryTheory.IsTriangulated`) and cite it from §§2.2, 6.1 and 7.3, or cite StableInfinityCategories §1.7 and name that pull request as a dependency.

## R05 (P2) — LocalizationOfDGCategories (#3788) also owns the projective model structure, Tabuada's model structure on dg categories and Toën's description of `Hqe`; neither roadmap cites the other

This roadmap owns these in §§1.1, 1.3 and 5.1 (Scope, lines 762–765). LocalizationOfDGCategories owns the same three:

- **Projective model structure.** Its §1.1 (`TauCetiRoadmap/LocalizationOfDGCategories/README.md` line 281) constructs the same projective structure on `CochainComplex (ModuleCat k) ℤ`.
- **Tabuada's model structure.** Its §1.3 (line 326) constructs Tabuada's structure with the same fibrations.
- **Toën's description of `Hqe`.** Its §1.4 (line 346) proves Toën's Corollary 4.8.
- **Ownership.** Its Scope (lines 1112–1117) says it owns all three.
- **A third roadmap agrees.** EnrichedHomotopyTheory (#5440), in its "Not in this roadmap" bullet (README line 497), names LocalizationOfDGCategories §1.3 as the place where the model structure on dg categories is stated.

The sentence "Those statements are instances of §§1.1–1.3 and 5.1 here" (lines 788–789) is therefore inaccurate: they are the same statements, not instances. Fix: choose one owner per object. For example, cite LocalizationOfDGCategories §§1.1, 1.3 and 1.4 from §§1.1, 1.3 and 5.1, keep here only what it lacks (§1.1's comparison with the injective structure, §1.2, §1.5, and the mapping spaces of §5.1), and name that pull request as a dependency. Alternatively, have LocalizationOfDGCategories cite this roadmap. Either way, correct the "instances" sentence.

## R06 (P2) — §§2.1 and 3.1 restate results owned by the open InfinityCategoryTheory family (#2270); neither side cites the other

- **StableInfinityCategories.** Its §6.1.4 (its README line 1402) states HA Lemma 1.2.4.6. Its §6.2.3 (line 1433) and the target after it state HA Theorem 1.1.4.4 and Proposition 1.1.4.6. These are the three facts §3.1 states and owns (lines 340–343; Scope, line 766).
- **DerivedInfinityCategories.** Its §1.1.3 (line 173) states that a dg functor which is a quasi-isomorphism on Hom complexes induces a fully faithful map of dg nerves. That is §2.1's third bullet (line 271) and `isFullyFaithful_mapDGNerve` (`Suggested.lean` line 125).
- **This roadmap's overlap bullet.** Lines 799–802 mention the family only for localization, presentability and Verdier quotients.

Fix: one owner each. Either cite those sections (and name #2270 as a dependency) and drop the restatements here, or record under Scope and ownership that this roadmap owns them and have those Parts cite it.

## R07 (P2) — The projective model structure, part of the first headline, can be stated at the pins but is absent from `Suggested.lean`, whose docstring calls it not statable

The docstring's reason (lines 39–41: "no model structure on `CochainComplex (ModuleCat k) ℤ` … at the pins") names the object the theorem asserts to exist, not a missing carrier. The following elaborates against `import Mathlib` with only the `sorry` warning:

```lean
theorem exists_projectiveModelStructure :
    ∃ M : ModelCategory (CochainComplex (ModuleCat.{u} k) ℤ),
      (@weakEquivalences _ _ M.categoryWithWeakEquivalences) =
          HomologicalComplex.quasiIso (ModuleCat.{u} k) (ComplexShape.up ℤ) ∧
        (@fibrations _ _ M.categoryWithFibrations) =
          fun _ _ f => ∀ n : ℤ, Function.Surjective (f.f n) := by
  sorry
```

Tabuada's structure and the Morita structure do lack a carrier: there is no category of small dg categories at the pins. Fix: add this statement (or the author's form of it), name it in §1.1, and narrow the docstring's list to the two dg-category structures.

## C01 — §5.2 uses §7.1 without listing it, and listing it would create a cycle

§5.2's identification `Ψ(k) ≃ Perf(k)` relies on §7.1 (line 584), but §5.2's *Needs:* line (586) omits it. §7.1 in turn needs §5.2 (line 704), so adding the citation would close a cycle. Fix: move the identification to §7.1, whose `C = k` paragraph already gives `Ind(Ψ(k)) = D∞(k)`, or derive it in §5.2 from §3.1 and EnhancedDerivedSheaves §E5:presentability.1 alone.

## C02 — §2.2's alternative route uses a Tau Ceti declaration that exists only for cochain complexes

The route (lines 297–299) proposes `TauCeti.dgNerve.mappingConeTriangle` as candidate cofibre squares for an arbitrary pretriangulated `C`. That declaration is a 2-simplex of `dgNerve R (CochainComplex C ℤ)` only (`TauCeti/AlgebraicTopology/DGNerve/ConeSquare/Basic.lean`). Fix: say the cone 2-simplex is to be built from the twisted complex `(Y ⊕ X[1], f)` in `pretr(C)`, on the model of that declaration.

## C03 — Convention 5 cites Keller ICM §4.5 for the up-to-homotopy notion, but Keller's §4.5 defines the strict one

Convention 5 (line 79) attributes the up-to-homotopy notion to Keller ICM §4.5. Keller's §4.5 (KellerICM lines 817–823) requires the image of `Z⁰(A)` in `C(A)` to be closed under shifts and extensions up to isomorphism of dg modules, which is the strict notion. Drinfeld §2.4 (Drinfeld lines 360–366) separates "pretriangulated" (up to homotopy equivalence) from "strongly pretriangulated". Fix: cite Drinfeld §2.4 instead of, or beside, Keller §4.5.

## C04 — §1.5 cites Balmer–Schlichting §1 for a characterization of Morita equivalences that it does not contain

§1.5 (line 242) cites Balmer–Schlichting §1 for "`F` is a Morita equivalence exactly when the idempotent completion of `H⁰(pretr F)` is an equivalence". Balmer–Schlichting §1 constructs the idempotent completion of a triangulated category and triangulates it (Theorems 1.5 and 1.12); it does not mention dg categories. Fix: cite Keller ICM §4.6 for the characterization, as Convention 6 does.

## C05 — §7.3 cites the wrong *Higher Algebra* definition

§7.3 (line 734; also References, line 918) cites HA Definition 1.2.1.1, p. 37, for "a t-structure on a stable ∞-category is a t-structure on its homotopy category". That is Definition 1.2.1.4, p. 38 (HA line 1459); Definition 1.2.1.1 is the definition for triangulated categories.

## C06 — §4.1's Schwede–Shipley theorem number is from the arXiv version, but the reference gives the journal version first

§4.1 (line 421) cites "SS, Theorem 3.1 (2)". That is the numbering of the arXiv v1 text (SS line 157), but the reference (lines 911–912) lists the *Proc. London Math. Soc.* version first. Shipley cites the same result in print as [SS00, 4.1] (Shipley line 295), and MonoidalModelCategories and LocalizationOfDGCategories cite Theorem 4.1. Fix: say which version the number refers to.

## C07 — `Suggested.lean`'s docstring omits the triangulated comparison from its list of statements that cannot be stated

The docstring's list (lines 39–46) does not name the triangulated comparison `H⁰(C) ≃ h N_dg(C)` of the second headline. It cannot be stated at the pins, because no triangulated structure on the homotopy category of a stable quasicategory exists there (see R04). Fix: name it.

## C08 — The hypothesis that the target is pretriangulated is never used in §1.4 item 5 or §2.3 item 2

In §1.4 item 5, §2.3 item 2 and their Lean forms (`hD` in `isQuasiEquivalence_of_isEquivalence_mapDGHomotopyCategory` and `isQuasiEquivalence_iff_mapDGNerve`), only the source needs to be pretriangulated. For `n ≠ 0`, pick `y ∈ C` with `y ≅ Y[n]` in `H⁰(pretr C)`. Then `Hⁿ Hom_C(X, Y) ≅ H⁰ Hom_C(X, y)`, and through `F`'s extension to twisted complexes, `Hⁿ Hom_D(FX, FY) ≅ H⁰ Hom_D(FX, Fy)`; nothing about `D` is used. The §2.3 Check (line 332) says "the hypotheses … are needed", but its example only shows that the source's hypothesis is needed. Fix: drop `hD`, or say why it is kept.

## C09 — §4.4 item 3 misdescribes HA Remark 1.3.4.16

§4.4 item 3 (lines 548–551) lists HA Remark 1.3.4.16 among results that "all assume a monoidal model category". That remark assumes only functorial factorizations and carries no module structure (HA lines 4364–4376), as item 2 itself notes (line 536). Fix: drop it from that list.

## N01 — The overview describes Layer 5 as following a source

The overview (line 55) says Layer 5 "proves the comparison following Cohn", and §5.3 (line 590) says the same. The route can be credited to Cohn in §5.3 without describing a layer as following a source.

## N02 — `Spcat^c` is undefined

§4.2 item 4 (line 457) writes `Spcat^c` without defining it. It is BGT's category of cofibrant spectral categories; say so.

## Questions for the author

- **§4.4 item 3.** Is there a source for the claim that restricting `Perf(Hk)^cell`-module categories to pointwise-cofibrant ones does not change the localization? Or is there a construction of a pointwise-cofibrant replacement compatible with the action? I found none in Cohn §§4.6–5, BGT2 §4 or HA §§4.1.7 and 4.3.3.
- **§1.5.** Smith's theorem (ModelCategories §4.2.2) also asks that cofibrations which are Morita equivalences be stable under pushout and transfinite composition, and the route does not say where this comes from. Is it taken from Tabuada's proof (*Invariants additifs*, §5)? I did not check that proof at this depth.

## Verified sound

| statement | instances tried | values computed | result | change |
|---|---|---|---|---|
| 1.1 projective structure, Checks | `k = ℤ`, `ℤ/2[0]`; `k = ℤ/4`, `d = 2` | `ℤ/2` not projective so not cofibrant; `ker 2 = im 2 = {0,2}`; null-homotopy needs `2(a_n + a_{n+1}) = 1`, impossible | holds; HA 7.1.2.8 p. 1209 matches | none |
| 1.2 monoidal, Check | `(ℤ →2 ℤ) ⊗ ℤ/2` | `(ℤ/2 →0 ℤ/2)`: cohomology `ℤ/2` in two degrees vs one | holds; HA 7.1.2.11 p. 1212, 7.1.4.3 p. 1220 | none |
| 1.3 Dwyer–Kan structure, Checks | `k → K`; `k → k ⊕ kε`, `|ε| = −1`; `k = 0` | `H^{−1}`: `0` vs `k`; at `k = 0` both sides `0`, functor an isomorphism | second Check false at `k = 0` | R02 |
| 1.4 pretriangulated, Checks | one-object `k`; additive `A` in degree 0 | empty twisted complex allowed (index `ι : Type`, `Fintype`); `H^{−1} Hom(X, Y) = 0 ≠ H⁰ End X` | holds | none |
| 1.5 Morita structure | `k` vs `M₂(k)`; fibrant objects | `H⁰` endomorphisms `k` vs `M₂(k)`; Keller Thm 4.10 matches | holds | C04 |
| 2.2 stability, Check | one-object `k`, `k = 0` | `k ≠ 0`: no zero vertex; `k = 0`: nerve `Δ[0]`, stable | Check false at `k = 0`; triangulated clause has no provider | R02, R04 |
| 2.3 detection, Check | `k → k ⊕ kε`, `|ε| = +1` | nerve sees degrees `≤ 0`: isomorphism; `H¹`: `0` vs `k` (`k ≠ 0`) | holds for `k ≠ 0`; `hD` unused | R02, C08 |
| 3.1 fully faithful iff on `h` | `F = G ∘ H_*` on `Perf(k)`, field | `hF ≅ id`; `π₁ Map(k, k[1]) = k ↦ 0` | false without exactness | R01 |
| 3.1 Checks | even-dimensional subcategory; zero abelian category | `dim H(cone) = dim H(X) + dim H(Y) − 2r`; `N(0) = Δ[0]` stable | first Check false for the zero category | R02 |
| 3.1 `Ind` equivalence | cited supplier section | compact objects only; HA Lemma 5.3.2.9(1) and Cohn Prop 4.12 state the equivalence | unsupported as cited | R03 |
| 3.2 Check `ℤ[i]` | `φ(ℤ[i]/(2+i))` | `ℤ[i]/(2−i)`; associates of `2+i`: `2+i, −2−i, −1+2i, 1−2i`, none equal to `2−i` | holds | none |
| 4.1 `Hk`-modules | `π_* Hk`; Schwede–Shipley numbering | `k` in degree 0; arXiv Thm 3.1(2) vs printed 4.1(2) | holds | C06 |
| 4.2 spectral Morita theory | unit `S` | `Ψ_perf(S) = Sp^ω`; BGT 4.21–4.23, BGT2 4.1/4.4/4.6 read | holds | none |
| 4.3 Tabuada comparison | one object `k` | image `Hk`; AGT §3: any unital commutative ring; Remark 9.2 recovers Shipley 2.10, 4.9 | holds | none |
| 4.4 `Perf(Hk)`-module categories | Cohn Prop 3.21, 4.3, Thm 5.1, Cor 5.3 | 5.1 stated for flat, 4.3 for all; item 3 bridges them, unsourced | holds as flagged | question; human |
| 5.1 `Hqe_∞`, `Hmo_∞` | Toën Thm 4.2, Cor 4.8 | Map = nerve of right quasi-representable modules; `π₀` gives Cor 4.8 | holds | none |
| 5.2 Morita invariance | `Ψ(k)` | uses §7.1; §7.1 needs §5.2 | cycle | C01 |
| 5.3 comparison, Checks | `k[x]/x²` over a field | generator endomorphisms `k[x]/x²`, not semisimple; in `hPerf(k)`, `∏ M_{n_i}(k)` | holds | none |
| 6.1 Drinfeld vs Verdier | `B = C`; flatness | quotient `0` on both sides; Drinfeld 3.4 needs (3.3) or (3.4) | holds | none |
| 6.3 `Ind` of quotient | Keller 4.11(iii) | `D(A)` thick in `D(B)`, quotient `D(C)`; localizing kernel consistent | holds | none |
| 7.3 Check `k[x]/x²` | `R →x R` in degrees −1, 0 | `H⁰ = k`, infinite projective dimension | holds | C05 |
| `isStable_dgNerve` | empty `C`; `k = 0` | empty `C` not pretriangulated, empty simplicial set not stable; `k = 0` gives `Δ[0]` | consistent | none |
| projective structure in Lean | existence statement of R07 | elaborates, only `sorry` warning | statable | R07 |

Downstream use: comparison theorem `Hmo_∞ ≃ Cat^perf_k` (headline, §5.3, Cohn Cor 5.5), 7 clauses: small dg categories → Tau Ceti `TauCeti.DGCategory`, Convention 1; Morita equivalences → DGAInfinity §6.3; relative localization → GeneralizedCohomology §2.11; `Cat^perf_∞` → §3.1 (with `Idem` from EnhancedDerivedSheaves §E5:abstract.4); its tensor product → §3.2 item 3, resting on the `Ind` equivalence (no provider as cited, R03); `Perf(k)` as commutative algebra → §3.2 item 4 with EnhancedDerivedSheaves §§E1.3, E5:abstract.4; `Mod_A` → EnhancedDerivedSheaves §E5:abstract.2; the equivalence → §5.3 via §§4.1–4.4.

Downstream use: stability `N_dg(C)` stable with `H⁰(C) ≃ h N_dg(C)` triangulated (§2.2), 6 clauses: dg category → `TauCeti.DGCategory`; pretriangulated → `IsPretriangulated` (`Suggested.lean`); nerve → `TauCeti.dgNerve`; stable → `SSet.IsStable`; `H⁰(C)` triangulated → §1.4 item 4 via `TauCeti.DGTwistedObject.isTriangulated_oneSided`; triangulated `h N_dg(C)` → none (R04).

Downstream use: detection `isQuasiEquivalence_iff_mapDGNerve` (§2.3), 5 clauses: `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence` (Tau Ceti), `CategoryTheory.EnrichedFunctor.mapDGNerve` (Tau Ceti), `SSet.IsFullyFaithful` (Tau Ceti), `SSet.mapHomotopyCategory` (Mathlib), `IsPretriangulated` (`Suggested.lean`); written and elaborated as stated.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Conv. 2, 2.2 | EnhancedDerivedSheaves §E0.6 | yes | yes | signs; special case of §2.2 |
| Conv. 4, 1.4 | DGAInfinity §5.4 | yes | yes | `pretr` as full dg subcategory |
| Conv. 6, 1.5, 4.3 | DGAInfinity §6.3 | yes | yes | Morita equivalences; `k`, `M₂(k)` Check |
| Conv. 7, 2.1, 2.3, 3.1, 4.2, 4.3, 4.4, 5.1, 6.1 | GeneralizedCohomology §2.11 | yes | yes | Joyal, `Cat∞`, relative localization, stable quotient, `Ind_κ` |
| Conv. 7, 9, 3.1, 3.2 | EnhancedDerivedSheaves §E5:abstract.4 | yes | yes | `Idem`, monoidal `D∞(k)` |
| Conv. 9, 3.2, 7.1 | EnhancedDerivedSheaves §E1.3 | yes | yes | `D∞(k)` |
| 1.1, 1.2, 1.3, 4.1, 4.2 | ModelCategories §4.1.4 | yes | yes | recognition theorem; in 1.2, the generating sets on which the pushout-product is checked |
| 1.1, 4.1, 4.3 | ModelCategories §2.2 | yes | yes | Quillen equivalences |
| 1.3 | ModelCategories §5.1.3 | yes | n/a | cited as not applicable |
| 1.5 | ModelCategories §4.2.2 | yes | yes | Smith; see question |
| 1.5, 5.1, 7.1 | DGAInfinity §5.5 | yes | yes | `Perf` |
| 2.3, 3.1 | EnhancedDerivedSheaves §E0.4 | yes | yes | fibres, cofibres, exactness |
| 3.1 | EnhancedDerivedSheaves §E5:presentability.1 | yes | no | `Ind` equivalence not stated (R03) |
| 3.1, 3.2 | EnhancedDerivedSheaves §E5:presentability.2 | yes | yes | `PrL` tensor, `Sp` unit |
| 3.2, 5.3 | EnhancedDerivedSheaves §E5:abstract.2 | yes | yes | `Mod_A(C)` |
| 4.1, 4.2 | GeneralizedCohomology §§2.2–2.4, 2.7 | yes | yes | symmetric spectra, stable model structure, axioms, `HA` |
| 4.1, 7.1 | EnhancedDerivedSheaves §E5:spectra-comparison | yes | yes | `D∞(k) ≃ Mod_{Hk}` |
| 4.2 | EnhancedDerivedSheaves §E5:abstract.3 | yes | yes | monoidal localization |
| 4.3, 5.1, 7.1 | DGAInfinity §5.1 | yes | yes | `D(C)` |
| 5.1 | DGAInfinity §6.5 | yes | yes | Toën's perfect Morita morphisms |
| 6.1 | DGAInfinity §§7.1–7.2 | yes | yes | quotient, Drinfeld 3.4 with flatness |
| 6.2, 6.3 | EnhancedDerivedSheaves §E5:presentability.3 | yes | yes | `Ind` of Verdier quotient |
| 7.3 | GeneralAlgebraicKTheoryPartII §3.1 | yes | yes | t-structures, hearts, boundedness |

Overlap check: read LocalizationOfDGCategories, DerivedInfinityCategories, StableInfinityCategories, EnrichedHomotopyTheory, MonoidalModelCategories, RealizationAndSimpleMindedCollections (open), and EnhancedDerivedSheaves, DGAInfinity, ModelCategories (main). Shared objects and their owners:
- projective model structure, Tabuada's structure, Toën's `Hqe`: LocalizationOfDGCategories (R05);
- HA 1.1.4.4, 1.1.4.6, 1.2.4.6 and the triangulated `hC`: StableInfinityCategories (R06, R04);
- fully faithful dg nerve: DerivedInfinityCategories (R06);
- stability of the dg nerve of complexes: EnhancedDerivedSheaves §E0.6 owns the special case, §2.2 here the general one, cited;
- MonoidalModelCategories leaves chain complexes to others, and EnrichedHomotopyTheory leaves the dg instance to LocalizationOfDGCategories;
- nothing shared with RealizationAndSimpleMindedCollections.

- Source locators checked against the text: HA 31 (pages match the printed running heads), Cohn 41, BGT 15, BGT2 5, Toën 5, Faonte 2, Tabuada (four papers) 12, Keller 8, Shipley 8, Schwede–Shipley 1, Drinfeld 3, Balmer–Schlichting 1.
- Library declarations opened at the pins: all 47 backticked names checked with `#check` (all resolve). Definitions read: `SSet.IsStable` (`Quasicategory/Stable.lean`), `SSet.IsFullyFaithful` (`Quasicategory/FullyFaithful.lean`), `TauCeti.DGTwistedObject.oneSided` (`DG/Twisted/OneSided.lean`), `CategoryTheory.EnrichedFunctor.IsQuasiEquivalence` (`DG/QuasiEquivalence.lean`), the `TauCeti.DGKaroubi` comparison (`DG/Karoubi/HomotopyCategory.lean`), `TauCeti.dgNerve.mappingConeTriangle` (`DGNerve/ConeSquare/Basic.lean`), `TauCeti.DGAdditiveClosure` (`DG/AdditiveClosure/Basic.lean`), the injective model structure (`Homology/ModelCategory/KInjective/ModelStructure.lean`), and `TauCeti.SymmetricSpectrum.eilenbergMacLane` (`Spectra/EilenbergMacLane.lean`, a commutative monoid, `R : Type`).
- Cross-roadmap citations resolved: 23 citation rows above against main at 328cbd6; overlap sections read at the heads of #3788, #2270 and #5440.
- Automatic checks: all passed. Dependency check: `depcheck: 42 roadmaps, 136 edges, 0 problem(s)`.
- Elaboration of `Suggested.lean`: only `sorry` warnings. Elaborated signatures (`#check @`) of all 11 declarations agree with the README; no binder lost.
- One-tactic probe (`simp`, `rfl`, `infer_instance`, `aesop`, `trivial`) closes none of the 7 theorems; no padding.

Source independence: 26 passages compared with 13 sources, none shared beyond forced wording (the §5.3 Barr–Beck–Lurie hypotheses follow HA 4.7.3.16, in different words from Cohn's proof of Theorem 5.1). The largest share is Cohn, about 42 of about 165 source mentions. Contents compared with Cohn §§2–5: independent. Layers 2, 6 and 7 have no counterpart, and Layer 3 (∞-categorical) precedes Layer 4 (spectral) whereas Cohn's §3 is spectral and §4 ∞-categorical; Layers 1 → 4 → 5 are forced by the *Needs:* lines.

Research link: Layer 5 is Cohn's comparison (arXiv, 2013) of Tabuada's Morita homotopy theory of dg categories (2005) with `k`-linear idempotent-complete stable ∞-categories, the setting of Blumberg–Gepner–Tabuada's characterization of K-theory (2013, 2014) and of Toën's derived Morita theory (2007). This rests on the README's sources and on Cohn §§1 and 5, which I read.

Scope: mainstream mathematics — headline sources Faonte (Theory Appl. Categ. 32, 2017) and Blumberg–Gepner–Tabuada (Geom. Topol. 17, 2013), venues verified on arXiv's journal reference; Toën (Invent. Math., per arXiv comment); Cohn's comparison is an arXiv-only preprint, counted together with these refereed sources for its notions.

## Not verifiable

- Hovey, *Model categories*, Theorem 2.3.11 (§1.1): an AMS monograph with no legal open copy. HA Proposition 7.1.2.8 supports the same statement.
- Bondal–Kapranov (Math. USSR Sb. 70): no legal open copy looked up. It is cited without a locator; Drinfeld §2.4 reproduces the definition.
- The printed *Proc. London Math. Soc.* numbering of Schwede–Shipley (paywalled); C06 rests on Shipley's citation.
- Tabuada's C. R. note: the arXiv page gives no journal reference, so the venue is not confirmed.
- Haugseng, Theorem 5.8 and Example 5.11: not fetched (cited only in the out-of-scope paragraph).

## Source issues

- **Misprint** in Cohn at Definition 2.19, p. 9: the source defines objects of `A^{pre-tr}` with arbitrary twisting matrices `q`; it should require `q` strictly triangular (one-sided), as Drinfeld §2.4 and Bondal–Kapranov do; affects nothing.
- **Gap** in Cohn at Corollary 5.3, p. 33 (and Theorem 5.1, step (1), p. 32): the source combines Theorem 5.1, stated for pointwise-cofibrant module categories, with Proposition 4.3 and Corollary 4.4, stated for all of them; it should prove the inclusion of pointwise-cofibrant ones induces an equivalence of localizations; affects the proof.
- **Misprint** in Tabuada, *Invariants additifs*, at Remarque 5.3, p. 16 (and Remarque 3.1): the source says fibrant objects have the image of `H⁰(A)` in `D(A)` stable under suspension, cones and summands; it should also require desuspension (shifts both ways, as Keller Theorem 4.10); affects nothing.
- **Error** in Keller, *On differential graded categories*, at Theorem 4.10, p. 18: the source equates Morita fibrant with pretriangulated in §4.5's strict sense plus idempotent-complete `H⁰`; with the strict sense only one direction holds, the up-to-homotopy notion is needed; affects nothing.

## For the human reviewers

- §4.4 item 3 (README lines 541–555) states, without a source, that pointwise-cofibrant and all `Perf(Hk)^cell`-module categories have equivalent localizations. Cohn's Corollary 5.3 uses this implicitly, and the comparison theorem of §5.3 depends on it.
