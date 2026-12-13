# Review of AdicCoefficientsAndComparisons (pull request #4629 at 233ef48)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 191 changed lines since `66d1f26`. What was checked: the 32 numbered headings and the 32 rewritten *Needs:* paragraphs of Layers L0–L5, against each section's own text and against every supplier section they cite, plus the description, the automatic checks and the elaboration. There is one finding. The adic, unbounded and upper-shriek direct images with proper support are constructed in L2.11. Yet L2.10 (whose target `SchemeSupport.adic` is about them), L3.5 and L4.2 have *Needs:* lines that stop at §L2.10, so the new section graph schedules three sections without an input, and L2.10 and L2.11 use each other. There are also five small corrections (one on the description, one on a layer citation, and three on untouched text, for a separate pull request) and one format note. Nothing is left for a human to decide.

## R01 (P2) — The adic, unbounded and upper-shriek proper-support functors are built in L2.11, but L2.10, L3.5 and L4.2 use them with *Needs:* lines that stop at §L2.10

Now that Layers L2–L4 are cut into sections, each section's *Needs:* paragraph is what schedules it. Three of them omit the section that constructs what their targets compare. A worker or a goal that takes one of these sections by its needs lacks an input, and L2.10 and L2.11 use each other, which the description says should not happen ("Where two blocks used each other they share one section").

How this shows in the text:

- **L2.10.** Its regular-adic extension "is constructed in `L2/coefficient-and-unbounded-extension` after `L1/scheme-adic-category`" (line 1213). Its target `SchemeSupport.adic` (line 1247) is about that adic `Rf_!`, which is `SchemeSupport.extendAdic : SchemeAdic(Y, Λ) → SchemeAdic(X, Λ)` of L2.11 (line 1300). L2.10's needs (line 1270) name only §§L2.1, L2.3 and suppliers, while L2.11's needs (line 1363) open with §L2.10.
- **What L2.10 does not provide.** L2.10's own functor is defined on bounded-below complexes and has no right adjoint. The right adjoints `SchemeSupport.upperShriek` and `SchemeSupport.upperShriekAdic` are L2.11 targets (lines 1297, 1301).
- **L3.5.** It claims the comparison "for adic coefficients" and the mate `Rf^! Rc_X* ≅ Rc_Y* R(f◇)^!` (lines 1493–1494; [ECD] Proposition 27.4, p. 165, does state that mate). Its needs (line 1511) cite §L2.10 but not §L2.11.
- **L4.2.** It makes the same claims over `O` (lines 1602–1603; [ECD] Proposition 27.5, p. 166). Its needs (line 1619) also cite §L2.10 but not §L2.11.

On `main` these were subheadings of layers whose Dependencies blocks ("L0–L2") reach L2.11, so the gap comes with the sectioning.

Two smallest repairs:

1. Move the `SchemeSupport.adic` bullet, its entry in L2.10's *Target names*, and the sentence of lines 1213–1215 into L2.11, whose API already asks for compatibility with the discrete support functor under reduction (line 1303). Alternatively, give L2.10 and L2.11 one section.
2. Add §L2.11 to the *Needs:* lines of L3.5 and L4.2.

## C01 — The description says "Text is moved, not rewritten", but in this README the *Needs:* paragraphs are rewritten

The *Needs:* paragraphs were moved and also changed:

- **Narrowed citations.** `DiamondEtaleCohomology:C0` becomes §§C0.4, C0.21 in L0.1, and C3 and C6 are narrowed in L0.4 and L0.5.
- **Section ids for slugs.** Slug citations become section ids: DiamondsAndVStacks §§D2.7, D4.7, D6.1, D6.2, D6.4, D6.5; AdicSpacesPartII §§R1.2, R1.3; PerfectoidSpaces §§P1.2, P1.22.
- **Added inputs:**
  - §2.1 in five sections;
  - §L1.3 and §L0.3 in L1.4;
  - EtaleCohomologyFoundations §G.1 in L2.3;
  - Layer L1 in L3.3, L5.2 and L5.3;
  - Mathlib `CategoryTheory.MorphismProperty.Localization` in L0.6;
  - Tau Ceti `AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree` in L2.8.

No roadmap supplier is added or dropped. A text that would be right: "Text is moved, not rewritten, except the *Needs:* paragraphs, which cite sections by their new ids, narrow supplier layers to the sections the layer's Dependencies already named, and add inputs the section's own text uses."

## C02 — L2.11's needs cite "Layer L1 (`L1/scheme-adic-category`)", which asks for all of L1, not the one section L2.11 uses

L2.11 uses only `SchemeAdic` and `schemeEtaleToProEt`, both in L1.2. Citing the whole layer makes L2.11 wait for L1.4, and through it for §§L0.1 and L0.3. That is more than §4 asks ("Build `SchemeSupport.extendAdic` … after `L1/scheme-adic-category`"). Citing §L1.2 would be exact. The other layer citations in L3–L5 (for example "Layer L0 (`L0/completed-tensor-and-colimits`)" in L3.1) are better left as layers, since L3.1 also uses the adic pullback of L0.4.

## C03 — Untouched text: README §3 (line 293) and the *Source:* line of L2.6 (line 1106) name pins that are no longer the pins

Both lines name Mathlib `1b1ccf4` and Tau Ceti `2fd255d`. The manifest at this head, as on `main`, pins Mathlib `9a422c5` and Tau Ceti `f98bd9c`. The repair is to update the two hashes, or drop the hash from L2.6's *Source:* line, which already names the file and the declaration.

## C04 — Untouched text: L2.10 (line 1203) understates EtaleCohomologyFoundations §0.8 and restates its direct image with proper support

L2.10 says it extends §0.8's direct image "from separated finitely presented maps to separated finite-type morphisms" of qcqs schemes. On `main`, EtaleCohomologyFoundations §0.8 defines `Rf_!` for every compactifiable `f` on `D⁺` torsion complexes for any coefficient ring, and says this includes every separated finite-type morphism to a qcqs scheme. Its §F.2.4 proves base change for every cartesian square of qcqs schemes. So `SchemeSupport.extend`, `.compose`, `.baseChange`, `.open` and `.proper` restate an object the earlier roadmap owns. A separate pull request would cite EtaleCohomologyFoundations §§0.8 and F.2.4 for these, and keep in L2.10 only what that roadmap does not state.

## C05 — Untouched text: the pinned Tau Ceti now realises several Layer L2 items, which the README does not name

At the pin, Tau Ceti has:

| Declaration (in `TauCeti.Compactification` unless noted) | Realises |
| --- | --- |
| `strict` with `strict_iff`, its `IsMultiplicative` instance and `strict_baseChangeMap` | L2.1 |
| `TauCeti.FPCompactification` | L2.2 |
| `strict_of_isDominant` | L2.3 |
| `exists_strict_commonRefinement` and `TauCeti.FPCompactification.exists_strict_comp_eq_comp` | parts of L2.5 |
| `exists_strict_cartierBoundary` and `initial_ι_cartierBoundaryProperty`, over a locally noetherian base | L2.7 |

By the roadmap-as-record practice, each item keeps its statement and names these declarations on an `*In Tau Ceti:*` line. `cartierBoundary_strictRefinement` in `Suggested.lean` is `exists_strict_cartierBoundary` with the structure `Compactification f` unpacked into scheme maps. It could leave the file, or stay as a check of the unpacked form with the library declaration named in its docstring.

## N01 — Some rewritten *Needs:* lines keep citation forms that the repository's guidance does not list as read by tooling

These lines mix forms:

- **Colon and slug forms.** For example `DiamondsAndVStacks:D6/etale-site-comparison` in L3.5 and L4.2, which L1.3 now writes as DiamondsAndVStacks §D6.5. Others:
  - `AdicSpacesPartII:R1/…` (§R1.2) and `AdicSpacesPartIII:R2/noetherian-formal-scheme-as-adic-space` (§R2.3), in L4.1;
  - `AdicSpacesPartIII:R2/fitting-ideal-invertible-locally-free` (§R2.7), in L2.8;
  - `DiamondEtaleCohomology:C3` and `:C6`;
  - `DiamondSixOperations:S0`, `:S4` and `:S5`.
- **Slash lists.** For example `§§F.0.1/0.8/F.2.1/F.3`.

Converting them the way the other entries were converted would make the citations uniform.

## Verified sound

**Previous review.** The previous review of this folder (of the pull request that added it) left no open finding.

**Adversarial table** (statements the diff's *Needs:* lines touch, statements the finding touches, and the three headline theorems of the changed sections):

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| L2.10 `SchemeSupport.adic` | Λ=ℤ_ℓ, I=(ℓ); f the fold of two geometric points; f = id; empty source | fold: adic Rf_!Λ̂ = Λ̂², mod ℓⁿ (ℤ/ℓⁿ)² = Rf_!(ℤ/ℓⁿ); id ↦ id; empty: 0 = 0 | True; the adic Rf_! is L2.11's `extendAdic`, which needs §L2.10: R01 |
| L3.5 (ECD 27.4) and its mate | f = id; j: 𝔾_m ⊂ 𝔸¹; fold of two points | id: both sides c_X*; j: stalk at 0 zero on both sides; fold: Λ⊕Λ both sides; the mate needs Rf^! on D̂(X_ét), only in L2.11 | True; needs lack §L2.11: R01 |
| L4.2 (ECD 27.5) and its mate | empty map; id of Spec O; open Spec K ⊂ Spec O | 0 = 0; identity; extension by zero, zero stalk at the closed point, both sides; `upperShriekComparisonAdic_DVR` needs `upperShriekAdic` (L2.11) | True; needs lack §L2.11: R01 |
| L0.1 needs narrowed to DiamondEtaleCohomology §§C0.4, C0.21, C2.2, C2.9, C2.12 | I = 0, Λ = ℤ/ℓ; Y = Spd C | I=0 gives C2.2's D_ét; D(Y_v) C0.4; repleteness C0.21; enhancement C2.9; presentability C2.12 | Every input covered; matches L0's Dependencies on main |
| L0.4 needs narrowed to §§C3.1, C3.2, C3.5, C3.7–C3.11 | each operation L0.4 uses | f* C3.1; Rf_* C3.2; D⁺ base change C3.5; ⊗ C3.7–C3.8; RHom C3.9–C3.10; coefficient change C3.11 | Covered; C3.3, C3.4, C3.6 unused |
| L0.5 Theorem 1.13 needs narrowed to §§C6.1, C6.5, C6.6 | its three base changes | k→k′ discrete ↔ C6.6; k→Spa(C,C⁺) ↔ C6.5; C→C′ ↔ C6.1 | 3 of 3 covered |
| §2.1 coefficient pair (newly cited by L0.1, L0.2, L0.5, L1.2, L1.4) | (ℤ_ℓ,(ℓ)); (ℤ/ℓ,0); (ℤ_p,(p)); (ℤ,(ℓ)); zero ring | ℓ∈I, gcd(ℓ,p)=1 ✓; empty sequence, ℓΛ=0 ✓; (p)∩ℕ⊂pℕ ✗; ℤ not ℓ-complete ✗; regular sequence needs nonzero quotient ✗ | Agrees with §2.9 Checks and [ECD] §26 standing hypotheses, p. 161 |
| §2.4 avatars (newly cited by L1.4) | k = 𝔽̄_p; k = 𝔽_p(s)^perf | 𝔽̄_p: k⁺ = k, avatars agree; 𝔽_p(s)^perf: k⁺ = 𝔽_p ≠ k, Spa(k,k) ⊊ Spa(k,k⁺) | Agrees with L1.5 |
| L1.4 needs add §L1.3, §L0.3 | O-scheme case; completed colimits | Text applies c_X* to L1.3's v-sheaf; colimit preservation uses L0.3's completed colimit | Additions are used |
| L2.6 needs name `IdealSheafData.IsEffectiveCartier` | ⊤; ⊥ on nonempty X; (T) on 𝔸¹_k and its pullback to T=0; (ε) in k[ε]/ε² | 1 regular ✓; 0 not regular ✗; T regular ✓, pullback 0 ✗; ε·ε=0 ✗ | Checks agree with the pinned predicate (EffectiveCartierDivisor/Basic.lean) |
| L2.8 needs add `Scheme.Modules.isFiniteLocallyFree` | rank 1 on one component, rank 2 on another | Predicate fixes no rank; locally constant rank allowed | Declaration at the pin (VectorBundle/FiniteLocallyFree.lean) |
| L0.6 needs add `MorphismProperty.Localization` | rank-one lattice; ℤ/ℓ | End ⊗ ℚ_ℓ = ℚ_ℓ; Hom(ℤ/ℓ,ℤ/ℓ) ⊗ ℚ_ℓ = 𝔽_ℓ ⊗ ℚ_ℓ = 0 | Agrees with L0.6 Checks; declaration in Localization/Construction.lean |
| `fpStrictCofiltered` (L2.5) | Y = ∅; f proper fp; B = C = Y⊔Y, a = id, b = fold | ∅ compactification; identity compactification; equaliser = first component, strict, fp | Holds |
| `cartierBoundary_strictRefinement` (L2.7) | Y = ∅; f proper | C' = ∅, I = ⊤, support ∅ = complement of ∅; f proper: C' = Y, I = ⊤ | Holds; pinned `exists_strict_cartierBoundary` gives it (C05) |
| `vectorBundleExtension_strictRefinement` (L2.8) | F of ranks 1 ⊔ 2; Y = ∅ | Closure of each constant-rank piece, rank kept per piece; empty case trivial | Holds |

**Supplier citations of the changed sections** (one row per section and cited roadmap; on `main` except EnhancedDerivedSheaves, read at this head because the pull request changes it):

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| L0.1 | EnhancedDerivedSheaves §§E1.3, E4.1 | yes | yes: enhanced derived category; derived-complete sheaves | unchanged |
| L0.1 | DiamondEtaleCohomology §§C0.4, C0.21, C2.2, C2.9, C2.12 | yes | yes: v-site derived category, repleteness, D_ét, enhancement, presentability | narrowed from C0, C2 |
| L0.2 | EnhancedDerivedSheaves §E4.5 (`CompatibleCoefficientSystems`, `coefficientSystemReconstruction`) | yes | yes | unchanged |
| L0.2 | DiamondEtaleCohomology §C0.21 | yes | yes: the v-topos is replete | narrowed from C0 |
| L0.3 | EnhancedDerivedSheaves §§E4.4, E4.1, E4.5, E1.3–E1.4 (four named items) | yes | yes: all four named in E4.1/E4.4/E4.5 | unchanged |
| L0.4 | EnhancedDerivedSheaves §§E4.2, E4.5 (`regularIdeal_quotients`, `perfectCoefficientChange`) | yes | yes | separator only |
| L0.4 | DiamondEtaleCohomology §§C3.1, C3.2, C3.5, C3.7–C3.11 | yes | yes (table above) | narrowed from C3 |
| L0.4 | DiamondSixOperations Layers S0, S2, S3 | yes | yes: eligibility, Rf_!, Rf^! | form only |
| L0.5 | EnhancedDerivedSheaves §E4.5 (`isIso_of_isIso_mod`, `perfectCoefficientChange`) | yes | yes | unchanged |
| L0.5 | DiamondEtaleCohomology §§C3.x, C6.1, C6.5, C6.6 | yes | yes (table above) | narrowed from C3, C6 |
| L0.5 | DiamondSixOperations Layers S2, S3, S4 | yes | yes: S4 smooth base change for Theorem 1.10 | form only |
| L0.6 | EnhancedDerivedSheaves §§E1.3, E3.2 | yes | yes | separator only |
| L0.6 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3, F.4.5 | yes | yes: `VanishingCycles.rationalAdicRealization` in F.4.5 | separators only |
| L0.6, L1.2, L1.4, L2.9, L2.11, L3.2, L3.5, L4.2, L5.2 | SchemeAndStackFoundations §2.17 | yes | yes: pro-étale site, repleteness | unchanged |
| L1.1 | DiamondsAndVStacks §§D2.7, D4.7, D6.4 | yes | yes: slugs stand in those sections | slug → id |
| L1.1 | AdicSpacesPartII §R1.3 | yes | yes: `analytification-universal-property` in R1.3 | slug → id |
| L1.1 | PerfectoidSpaces §P1.2 | yes | yes: char-p perfectoid ⇔ perfect complete Tate | slug → id |
| L1.2 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes | separators only |
| L1.2 | EnhancedDerivedSheaves §§E1.4, E2.3, E3.2, E4.1–E4.5 | yes | yes | separators only |
| L1.3 | PerfectoidSpaces §P1.22, P3.17a.2–P3.17a.4 | yes | yes: marked untilts; sousperfectoid sheafiness | slug → id |
| L1.3 | AdicSpacesPartII §R1.2 | yes | yes: `scheme-fibre-product-analytification` in R1.2 | slug → id |
| L1.3 | DiamondsAndVStacks §§D6.1, D6.2, D2.7, D6.4, D6.5 | yes | yes: Spd by marked untilts, untilt descent, gluing, étale sites | slug → id |
| L1.4 | EnhancedDerivedSheaves §§E1.3–E1.4, E3.2; EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes | separators only |
| L2.1, L2.2, L2.3 | EtaleCohomologyFoundations §G.1 | yes | yes: `Compactification`, `Compactification.Hom` | L2.3 entry added |
| L2.4 | EtaleCohomologyFoundations §0.5, §§G.1–G.3; SchemeAndStackFoundations §0.9 | yes | yes: `finitePresentationDescent`; `finite_presentation_limits` | unchanged |
| L2.5 | SchemeAndStackFoundations §0.9; EtaleCohomologyFoundations §G.3 | yes | yes: `noetherian_approximation`; refinements | unchanged |
| L2.7 | EtaleCohomologyFoundations §G.3; StableReduction Layer 4 | yes | yes: §4.1 blow-ups of quasi-coherent ideals | unchanged |
| L2.8 | EtaleCohomologyFoundations §G.3; SchemeAndStackFoundations §§0.4, 0.23–0.23a; StableReduction Layer 4; AdicSpacesPartIII R2 | yes | yes: `fitting-ideal-invertible-locally-free` lies in §R2.7 | unchanged (form: N01) |
| L2.9 | SchemeAndStackFoundations §2.15; EtaleCohomologyFoundations §§F.0.1/0.8/F.2.1/F.3 | yes | yes: `etale_cohomology_limits` | unchanged |
| L2.10 | EtaleCohomologyFoundations §§G.1–G.3, 0.7–0.8, F.2.1, F.3; EnhancedDerivedSheaves §§E1.3–E1.4, E3.4 | yes | yes; §0.8 already covers this domain (C04) | unchanged |
| L2.11 | EtaleCohomologyFoundations §§0.8, F.4.2–F.4.3, F.0.1, F.2.1, F.3 | yes | yes: three named declarations found there | unchanged |
| L2.11 | EnhancedDerivedSheaves §§E1.3–E1.4, E2.3, E3.2, E4.2, E4.5; SchemeAndStackFoundations §§0.4, 0.23–0.23a | yes | yes | unchanged |
| L3.1, L3.3 | EnhancedDerivedSheaves §E4.5; §§E1.3–E1.4, E3.2 | yes | yes | unchanged |
| L3.2 | EtaleCohomologyFoundations §0.6; ClassicalAdicEtaleCohomology §§11.1, 11.2; DiamondEtaleCohomology C6; EnhancedDerivedSheaves §§E4.5, E2.3 | yes | yes: `constructibleDerivedDescent`; polydisc exhaustion; Theorem 19.5 | unchanged |
| L3.5 | EtaleCohomologyFoundations §§G.2, 0.6; ClassicalAdicEtaleCohomology §8.2; DiamondEtaleCohomology C6; DiamondsAndVStacks D6.5; DiamondSixOperations S0 | yes | yes | unchanged; needs lack §L2.11 (R01) |
| L4.1 | DiamondsAndVStacks D6.4; AdicSpacesPartII R1.2; AdicSpacesPartIII R2.3; DiamondSixOperations S4, S5 | yes | yes | unchanged (form: N01) |
| L4.2 | ClassicalAdicEtaleCohomology §8.2; DiamondEtaleCohomology C3; DiamondsAndVStacks D6.5; DiamondSixOperations S0 | yes | yes | unchanged; needs lack §L2.11 (R01) |
| L4.2 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes for D⁺ torsion: constructible sheaves, `properSupports` (extension by zero for open immersions), `properBaseChange`, Artin vanishing for the dimension bound | unchanged; adic and upper-shriek parts come from L2.11 (R01) |
| L5.1 | SchemeAndStackFoundations §§4.19, 4.16–4.17, 0.9 | yes | yes: `alteration_theorem` | unchanged |
| L5.2 | SchemeAndStackFoundations §§2.16, 4.16–4.20; EnhancedDerivedSheaves §§E1.3–E1.4, E2.6, E3.4 | yes | yes: `proper_hypercover_descent` | unchanged |
| L5.2 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 (proper base change) | yes | yes: F.2.1 `properBaseChange` for every proper map and D⁺ torsion complex, no Noetherian hypothesis | unchanged |
| L5.3 | EtaleCohomologyFoundations §§0.7, 0.9, 0.10, F.6; ClassicalAdicEtaleCohomology §§8.2, 10.4, 11.1–11.2; SchemeAndStackFoundations §§4.16–4.20 | yes | yes: purity, Gysin, cycle classes | unchanged |

- **Source locators checked against the text:** 5 in [ECD] (arXiv:1709.07343, the extraction's markers matching the printed pages): Definition 26.1, pp. 161–162; the §26 standing hypotheses, p. 161; Proposition 27.4, p. 165 (states the Rf^! mate); Proposition 27.5, p. 166 (likewise); and the hypothesis of Proposition 27.7 (finite Λ).
- **Library declarations opened at the pins:**
  - Mathlib (4): `MorphismProperty.Localization`, `ObjectProperty.FullSubcategory`, `Scheme.smallEtaleTopology`, `conjugateIsoEquiv`.
  - Tau Ceti (15): `Scheme.IdealSheafData.IsEffectiveCartier`; `Scheme.Modules.isFiniteLocallyFree`; `ValuationSpectrum.spa`, `spa_antitone`, `spa_integralClosure`; the ten `TauCeti.Compactification`/`FPCompactification` declarations of C05.
- **Cross-roadmap citations resolved:** 42 rows above. DiamondEtaleCohomology, DiamondsAndVStacks, AdicSpacesPartII/III, PerfectoidSpaces, EtaleCohomologyFoundations, SchemeAndStackFoundations, ClassicalAdicEtaleCohomology, DiamondSixOperations and StableReduction were read on `main`; EnhancedDerivedSheaves at this head. No heading anchor of this README is linked from any roadmap. Other roadmaps cite its layers and slugs, and both still resolve.
- **Merge base against head:** 7 layers, no layer or item removed or retitled; the diff deletes only *Needs:* lines (re-added) and heading lines (re-added with ids).
- **Automatic checks:** the worker's run passed every check. A rerun by hand gives the same result except the check that nothing outside this roadmap's folder changes (see below).
- **Dependency check:** `depcheck: 35 roadmaps, 151 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- **Elaboration:** `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisons/Suggested.lean` gives three `declaration uses sorry` warnings (lines 50, 75, 86) and nothing else.
- **`Suggested.lean` and the description:** the file is unchanged by this pull request, and the five elaborated signatures keep their binders. The description's layer counts for this folder (L0 → 6, L1 → 5, L2 → 11, L3 → 5, L4 → 2, L5 → 3) agree with the head. L6 (6,816 characters) is under the 8,000 threshold the description gives. The pull request changes 87 READMEs, as it says.

Downstream use: not run (a review of a change; no statement of the roadmap changed).

Overlap check: read DiamondSixOperations, EtaleCohomologyFoundations, ClassicalAdicEtaleCohomology and DiamondEtaleCohomology on `main`. The open #5417 changes this folder and merges cleanly with this head, per the overlap report.

- **Shared object:** `Rf_!` for separated finite-type maps of qcqs schemes on `D⁺`. Its owner is EtaleCohomologyFoundations §0.8 (earlier, on `main`). L2.10 restates it in untouched text (C04).
- **Nothing else shared:** DiamondSixOperations hands ℓ-adic coefficients and the scheme comparison to this roadmap, and DiamondEtaleCohomology leaves coefficient completions outside its scope.

Source independence: changed passages only. 64 changed lines were compared with 1 source ([ECD]): 32 headings and 32 *Needs:* paragraphs, holding only ids, roadmap names and declaration names. None is shared. The largest share is [ECD], 42 of 81 bracketed locators. The arrangement was not compared: no layer is added, removed or reordered, and the section numbers follow the existing subheadings.

Research link: Layers L0–L4 and L6 plan Scholze's adic coefficients and his comparison of schemes with v-sheaves ([ECD] §§26–27, Propositions 27.1–27.7, Scholze 2017, arXiv v4); L2's compactification refinements are those of Zavyalov (2025, §2.1) and Boxer–Pilloni (2026, §2.1.1). This rests on the README's summary and references, and on [ECD] read at §§26–27.

## Not verifiable

- The description's figures from `check_sections.py --all` (UNSECTIONED 48 → 0, CYCLE 0 → 0, UNRESOLVED 3188 → 3142): the script is not in the repository at this head, so they were not reproduced.

Automatic checks set aside as false positives: the check that a pull request changes nothing outside the roadmap's own folder, rerun by hand, flags the 86 other roadmap folders this pull request changes; each of them is the pull request's own and has a review of its own, so none is a change outside this review's scope, and the worker's own run passed the check.

## Source issues

- none

## For the human reviewers

- none
