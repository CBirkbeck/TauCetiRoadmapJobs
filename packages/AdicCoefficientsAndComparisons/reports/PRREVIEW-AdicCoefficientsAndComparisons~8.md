# Review of AdicCoefficientsAndComparisons (pull request #4629 at 279a23c)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 304 changed lines since `72435ad`. Every changed passage was read: the numbered sections with their *Needs:* lines, the rewritten L2.10, the *In Tau Ceti:* lines of L2.1–L2.7, the supplier contract for EtaleCohomologyFoundations, the pins and `Suggested.lean`; each cited supplier section and each named library declaration was opened. Accepted: no finding; the three small corrections of the previous review are repaired. One small correction (L2.11 still describes its overlap with EtaleCohomologyFoundations §0.8 as it was before L2.10 was rewritten) and three format notes remain, none blocking. Nothing is left for a human to decide.

## C01 — L2.11 still compares its extension with EtaleCohomologyFoundations §0.8 on finitely presented maps only, and still calls bounded-below complexes an extension

L2.10 and the supplier contract now say, correctly, that §0.8 defines `Rf_!` for every separated finite-type map of qcqs schemes, on `D⁺` with torsion cohomology over any ring and on unbounded complexes for torsion coefficients, and the contract row says L2 identifies "the supplied operations on their full overlapping domains". Two sentences of L2.11 were written for the older, narrower description and now disagree with these. Its `SchemeSupport.restrictUnbounded` item (lines 1320–1321) makes the identification "on **every** separated finitely presented qcqs map"; for the closed immersion `Spec(A/J) → Spec A` of L2.10's Check, with `J` not finitely generated and `𝔽_ℓ` coefficients, both §0.8's unbounded functor and `coefficientExtension` are defined and no target identifies them. And its opening sentence (lines 1282–1284) says the direct image extends "to coefficient rings killed by an integer invertible on the schemes … to bounded-below complexes", which L2.10's functor already covers.

The smallest change: in `SchemeSupport.restrictUnbounded` write "separated finite-type" for "separated finitely presented" (the Check on the identity map stays true), and in the opening sentence keep only what is new, the left-completed unbounded complexes and the regular adic coefficients. If the comparison is meant for finitely presented maps only, the contract row would instead say so.

## N01 — L3.5 (line 1505) still names only `L2/scheme-support-extension` as the home of `Rf_!` "for adic coefficients"

The adic `Rf_!` is `SchemeSupport.extendAdic` of L2.11, which the section's *Needs:* line cites. The sentence would read "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension` and, for unbounded and adic coefficients, its extension of `L2/coefficient-and-unbounded-extension`".

## N02 — L2.7's *Target names:* line still lists `cartierBoundary_strictRefinement`

`Suggested.lean` no longer declares it and §8 says it is not restated, so the name now points at nothing; the line would keep `cartierBoundary_initial` alone, the *In Tau Ceti:* line above it naming the library's declaration.

## N03 — Untouched text: Layer L6's four *Needs:* lines and one sentence of L2.11 keep the older citation forms

Lines 1807, 1826 and 1873 keep `DiamondsAndVStacks:D6/etale-site-comparison`, `DiamondEtaleCohomology:C2` and the slash lists `§§F.0.1/0.8/F.2.1/F.3` and `§§8.2/11.1–11.2`, and all four cite this roadmap's own sections by slug (`L4/proper-support-comparison-27-5` on line 1854); line 1317 keeps `§§E1.4/E3.2/E4`. Each names its section unambiguously; the form the other layers now use would be easier to search.

## Previous findings

The previous review (of `f4a0a3a`) had no finding. Its remarks, at this head:

- C01 (pins) — repaired: §3 now reads "The pinned libraries are Mathlib `9a422c5` and Tau Ceti `f98bd9c`", the pins of the manifest at this head, and L2.6's *Source:* line names the file and declaration without a hash.
- C02 (L2.10 restating §0.8) — repaired: "EtaleCohomologyFoundations §0.8 defines the étale direct image with proper support `Rf_!` … This section uses that functor and introduces no second direct image with proper support." The supplier sections state each clause (table below). The remnant in L2.11 is C01 above.
- C03 (library declarations not named) — repaired: L2.1–L2.7 carry *In Tau Ceti:* lines, every name on them exists at the pin in the namespace written, and `Suggested.lean` no longer restates `cartierBoundary_strictRefinement`.
- N01 — not repaired: line 1505, "with `Rf_!` the direct image with proper support of `L2/scheme-support-extension`". Written again as N01.
- N02 — partly repaired: the *Needs:* lines of L0–L5 are in one form; Layer L6 and line 1317 are not (untouched text). Written again as N03.

## Verified sound

**Adversarial table.**

| Statement | Instances tried | Values computed | Result |
| --- | --- | --- | --- |
| L2.10, supply by EtaleCohomologyFoundations §0.8: `Rf_!` for separated finite-type `f` of qcqs schemes on `D⁺` torsion, any ring | `Spec(A/J) → Spec A`, `J` not f.g.; `f = id`; empty source | §0.8: every compactifiable `f`, §G.2: every separated finite-type `f` to qcqs; closed immersion proper, `Rf_! = Rf_*`; id ↦ id; 0 | True as the supplier states it |
| L2.10, base change (§F.2.4) and projection formula (§F.2.7) "for torsion coefficients" | `𝔸¹ → Spec 𝔽_p`, `Λ = ℤ/p` (p not invertible) | §F.2.4: every cartesian square of qcqs schemes, no invertibility; §F.2.7: torsion `Λ`, unbounded; both hold in the instance by the supplier's Checks | True; no invertibility claimed |
| L2.10 `SchemeSupport.strictRefinement` | `Y` a point, `C = Y ⊔ Y`, `C' = Y`, `g = inl`; fold `Y ⊔ Y → Y` (not strict); empty `Y` | strict case: `j_!Λ = (Λ, 0) = Rg_* j'_!Λ`; boundary stalk 0 = 0; fold: `g⁻¹(j(Y)) = Y ⊔ Y ≠ inl(Y)`, outside the hypothesis; empty: 0 → 0 | True |
| L2.1 *In Tau Ceti:* `strict`, `not_strict_coprodSelfCodiag`, `strict_of_isEmpty` | fold of nonempty `X`; `X` empty | fold: preimage of interior is `X ⨿ X`, interior is `inl(X)`, not strict (needs `Nonempty X`); empty: strict | Names and hypotheses agree with L2.1 |
| L2.2 *In Tau Ceti:* `fpCompactificationProperty_identity_quotient_iff` | `A = 𝔽_p[x₁, x₂, …]`, `J = (xᵢ)`; `J = 0` | `J` not f.g. ⇒ property false; `J = 0` ⇒ true | Agrees with the non-example of L2.2 |
| L2.3 *In Tau Ceti:* `strict_of_isDominant` | fold `Y ⊔ Y → Y`; dense source | `inl(Y)` not dense in `Y ⊔ Y`, so no conflict with non-strictness; dense ⇒ strict | Agrees |
| L2.5 *In Tau Ceti:* third clause, `FPCompactification.exists_strict_comp_eq_comp` | `a = b`; any base | `a = b`: equaliser is `C`, `g = id`, strict; declaration has no base hypothesis | Third clause only, as the line says; first two clauses remain targets |
| L2.6 *In Tau Ceti:* `isEffectiveCartier_mul`, `_mul_iff` | `(x)(y)` in `k[x,y]`; `(ε)(ε)` in `k[ε]/(ε²)` | `xy` a nonzerodivisor: Cartier; `(ε)² = (0)`: neither side Cartier | Agrees with the Checks |
| L2.7 *In Tau Ceti:* `exists_strict_cartierBoundary`, `initial_ι_cartierBoundaryProperty` | `S` noetherian affine, `f` finite type; proper `f`, identity compactification; empty `Y` | ambient `C` of finite type over noetherian `S`, so locally noetherian: hypothesis met; identity: `I = ⊤`, support empty; empty `Y`: boundary all of `C`, refinement empty | Library statement covers L2.7's; the removed Lean theorem is its unpacked form |
| L2.11 `SchemeSupport.adic` (reworded) | `Λ = ℤ_ℓ`, fold of two geometric points; `I = 0` | adic `Rf_!Λ̂ = Λ̂²`, mod `ℓⁿ` gives `(ℤ/ℓⁿ)²` = `coefficientExtension` value; `I = 0`: one level, identity | True; both functors are L2.11's |
| L2.11 `SchemeSupport.restrictUnbounded` (touched by C01) | `Spec(A/J) → Spec A`, `𝔽_ℓ`; identity on a non-noetherian base | closed immersion: both unbounded functors defined, map not finitely presented, not covered; identity: finitely presented, amplitude 0, covered | True but narrower than the contract row says (C01) |
| §3, pins | the manifest at this head | Mathlib `9a422c5b43…`, Tau Ceti `f98bd9c3c2…` | Agree |

Citations of other roadmaps in the changed sections. Every *Needs:* line of L0–L5 changed, most only in form; each cited section was resolved again in the roadmap as it is at this head (the pull request merges `main`, and revises EnhancedDerivedSheaves itself). For the citations this change makes more precise (the DiamondEtaleCohomology, DiamondsAndVStacks, AdicSpacesPartII, AdicSpacesPartIII and PerfectoidSpaces section numbers, and EtaleCohomologyFoundations §§0.8, F.2.1, F.2.4, F.2.7, G.2) the cited text was read; for the others the heading and, where a name is given, its place in that section were checked, and the statement was read in the earlier rounds.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| L0.1 | EnhancedDerivedSheaves §E1.3 | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L0.1 | EnhancedDerivedSheaves §E4.1 | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L0.1 | DiamondEtaleCohomology §§C0.4, C0.21 | yes | yes | section headings present; D_ét, repleteness, four operations, field-change invariance as used |
| L0.1 | DiamondEtaleCohomology §§C2.2, C2.9, C2.12 | yes | yes | section headings present; D_ét, repleteness, four operations, field-change invariance as used |
| L0.2 | EnhancedDerivedSheaves §E4.5 (`CompatibleCoefficientSystems`) | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L0.2 | EnhancedDerivedSheaves §E4.5 (`coefficientSystemReconstruction`) | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L0.2 | DiamondEtaleCohomology §C0.21 | yes | yes | section headings present; D_ét, repleteness, four operations, field-change invariance as used |
| L0.3 | EnhancedDerivedSheaves §E4.4 | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L0.3 | EnhancedDerivedSheaves §E4.1 (`derivedComplete_colimit`) | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L0.3 | EnhancedDerivedSheaves §E4.4 (`completedTensor_hom_adjunction`) | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L0.3 | EnhancedDerivedSheaves §E4.4 (`derivedComplete_internalHom`) | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L0.3 | EnhancedDerivedSheaves §E4.5 (`completedCoefficientRing`) | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L0.3 | EnhancedDerivedSheaves §§E1.3–E1.4 | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L0.4 | EnhancedDerivedSheaves §§E4.2, E4.5 (`regularIdeal_quotients`, `perfectCoefficientChange`) | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L0.4 | DiamondEtaleCohomology §§C3.1, C3.2, C3.5, C3.7–C3.11 | yes | yes | section headings present; D_ét, repleteness, four operations, field-change invariance as used |
| L0.4 | DiamondSixOperations Layer S0 | yes | yes | layer heading present; Rf_!, Rf^!, smoothness as used |
| L0.4 | DiamondSixOperations Layer S2 | yes | yes | layer heading present; Rf_!, Rf^!, smoothness as used |
| L0.4 | DiamondSixOperations Layer S3 | yes | yes | layer heading present; Rf_!, Rf^!, smoothness as used |
| L0.5 | EnhancedDerivedSheaves §E4.5 (`isIso_of_isIso_mod`, `perfectCoefficientChange`) | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L0.5 | DiamondEtaleCohomology §§C3.1, C3.2, C3.5, C3.7–C3.11 | yes | yes | section headings present; D_ét, repleteness, four operations, field-change invariance as used |
| L0.5 | DiamondEtaleCohomology §§C6.1, C6.5, C6.6 | yes | yes | section headings present; D_ét, repleteness, four operations, field-change invariance as used |
| L0.5 | DiamondSixOperations Layer S2 | yes | yes | layer heading present; Rf_!, Rf^!, smoothness as used |
| L0.5 | DiamondSixOperations Layer S3 | yes | yes | layer heading present; Rf_!, Rf^!, smoothness as used |
| L0.5 | DiamondSixOperations Layer S4 | yes | yes | layer heading present; Rf_!, Rf^!, smoothness as used |
| L0.6 | EnhancedDerivedSheaves §§E1.3, E3.2 | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L0.6 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3, F.4.5 (`VanishingCycles.rationalAdicRealization`) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L0.6 | SchemeAndStackFoundations §2.17 | yes | yes | headings present |
| L1.1 | DiamondsAndVStacks §D2.7 (`v-descent-of-functions`) | yes | yes | heading and slug present in the cited section |
| L1.1 | DiamondsAndVStacks §D4.7 (`small-v-sheaves-and-small-v-stacks`) | yes | yes | heading and slug present in the cited section |
| L1.1 | DiamondsAndVStacks §D6.4 (`gluing-and-the-diamond-functor`) | yes | yes | heading and slug present in the cited section |
| L1.1 | AdicSpacesPartII §R1.3 (`analytification-universal-property`) | yes | yes | slug stands in the cited section |
| L1.1 | PerfectoidSpaces §P1.2 (`characteristic-p-perfectoid-iff-perfect`) | yes | yes | slug stands in the cited section |
| L1.2 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L1.2 | SchemeAndStackFoundations §2.17 | yes | yes | headings present |
| L1.2 | EnhancedDerivedSheaves §§E1.4, E2.3, E3.2, E4.1–E4.5 (derived operations, presentability, completion and tensor–Hom) | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L1.3 | PerfectoidSpaces §P1.22 (`marked-untilt`) | yes | yes | slug stands in the cited section |
| L1.3 | PerfectoidSpaces P3.17a.2–P3.17a.4 (`sousperfectoid-rings`, `sousperfectoid-sheafy`, `sousperfectoid-adic-space`) | yes | yes | slug stands in the cited section |
| L1.3 | AdicSpacesPartII §R1.2 (`scheme-fibre-product-analytification`, complete stably sheafy charts) | yes | yes | slug stands in the cited section |
| L1.3 | DiamondsAndVStacks §D6.2 (`untilt-descent-along-v-covers`) | yes | yes | heading and slug present in the cited section |
| L1.3 | DiamondsAndVStacks §D6.1 (`spd-of-a-tate-pair`) | yes | yes | heading and slug present in the cited section |
| L1.3 | DiamondsAndVStacks §D2.7 (`v-descent-of-functions`) | yes | yes | heading and slug present in the cited section |
| L1.3 | DiamondsAndVStacks §D6.4 (`gluing-and-the-diamond-functor`) | yes | yes | heading and slug present in the cited section |
| L1.3 | DiamondsAndVStacks §D6.5 (`etale-site-comparison`) | yes | yes | heading and slug present in the cited section |
| L1.4 | EnhancedDerivedSheaves §§E1.3–E1.4, E3.2 | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L1.4 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L1.4 | SchemeAndStackFoundations §2.17 | yes | yes | headings present |
| L2.1 | EtaleCohomologyFoundations §G.1 (`Compactification`) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L2.2 | EtaleCohomologyFoundations §G.1 (`Compactification`) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L2.3 | EtaleCohomologyFoundations §G.1 (`Compactification`) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L2.4 | EtaleCohomologyFoundations §0.5 (`ClassicalCoefficients.finitePresentationDescent`) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L2.4 | SchemeAndStackFoundations §0.9 (`finite_presentation_limits`) | yes | yes | headings present |
| L2.4 | EtaleCohomologyFoundations §§G.1–G.3 (compactification category) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L2.5 | SchemeAndStackFoundations §0.9 (`noetherian_approximation`) | yes | yes | headings present |
| L2.5 | EtaleCohomologyFoundations §G.3 (coherent refinements) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L2.7 | EtaleCohomologyFoundations §G.3 (coherent refinements) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L2.7 | Tau Ceti roadmap `StableReduction`, Layer 4 (blow-ups) | yes | yes | Layer 4: blowups and intersection theory on arithmetic surfaces |
| L2.8 | EtaleCohomologyFoundations §G.3 (coherent refinements) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L2.8 | SchemeAndStackFoundations §§0.4, 0.23–0.23a | yes | yes | headings present |
| L2.8 | Tau Ceti roadmap `StableReduction`, Layer 4 (blow-ups) | yes | yes | Layer 4: blowups and intersection theory on arithmetic surfaces |
| L2.8 | AdicSpacesPartIII §R2.7 (`fitting-ideal-invertible-locally-free`) | yes | yes | slug stands in the cited section |
| L2.9 | SchemeAndStackFoundations §2.15 (`etale_cohomology_limits`) | yes | yes | headings present |
| L2.9 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L2.9 | SchemeAndStackFoundations §2.17 | yes | yes | headings present |
| L2.10 | EtaleCohomologyFoundations §§G.1–G.3 (general compactifications and coherent refinements) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L2.10 | EtaleCohomologyFoundations §§0.7–0.8, F.2.1 (`VanishingCycles.properBaseChange`), F.3 | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L2.10 | EnhancedDerivedSheaves §§E1.3–E1.4, E3.4 | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L2.11 | EtaleCohomologyFoundations §§0.8, F.4.2–F.4.3 (`ClassicalAlgebraic.properSupports`, `VanishingCycles.classicalAdicRealization`, `VanishingCycles.etaleProetaleAdicComparison`) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L2.11 | EnhancedDerivedSheaves §§E1.3–E1.4, E3.2 | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L2.11 | EnhancedDerivedSheaves §E2.3 | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L2.11 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L2.11 | SchemeAndStackFoundations §2.17 | yes | yes | headings present |
| L2.11 | EnhancedDerivedSheaves §E4.5 (`coefficientSystemReconstruction`) | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L2.11 | EnhancedDerivedSheaves §§E4.2, E4.5 (`regularIdeal_quotients`, `perfectCoefficientChange`) | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L2.11 | SchemeAndStackFoundations §§0.4, 0.23–0.23a | yes | yes | headings present |
| L3.1 | EnhancedDerivedSheaves §E4.5 (`isIso_of_isIso_mod`, `perfectCoefficientChange`) | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L3.2 | EnhancedDerivedSheaves §E4.5 (`isIso_of_isIso_mod`, `perfectCoefficientChange`) | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L3.2 | EtaleCohomologyFoundations §0.6 (`ClassicalCoefficients.constructibleDerivedDescent`) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L3.2 | ClassicalAdicEtaleCohomology §11.2 (radius stabilization) | yes | yes | headings 8.2, 10.4, 11.1, 11.2 present |
| L3.2 | ClassicalAdicEtaleCohomology §11.1 | yes | yes | headings 8.2, 10.4, 11.1, 11.2 present |
| L3.2 | DiamondEtaleCohomology Layer C6 | yes | yes | section headings present; D_ét, repleteness, four operations, field-change invariance as used |
| L3.2 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L3.2 | SchemeAndStackFoundations §2.17 | yes | yes | headings present |
| L3.2 | EnhancedDerivedSheaves §E2.3 | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L3.2 | ClassicalAdicEtaleCohomology §11.2 (affine-space exhaustion) | yes | yes | headings 8.2, 10.4, 11.1, 11.2 present |
| L3.3 | EnhancedDerivedSheaves §§E1.3–E1.4 | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L3.3 | EnhancedDerivedSheaves §E3.2 | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L3.5 | EtaleCohomologyFoundations §G.2 (`nagataCompactification`) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L3.5 | EtaleCohomologyFoundations §0.6 (`ClassicalCoefficients.constructibleDerivedDescent`) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L3.5 | ClassicalAdicEtaleCohomology §8.2 | yes | yes | headings 8.2, 10.4, 11.1, 11.2 present |
| L3.5 | DiamondEtaleCohomology Layer C6 | yes | yes | section headings present; D_ét, repleteness, four operations, field-change invariance as used |
| L3.5 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L3.5 | SchemeAndStackFoundations §2.17 | yes | yes | headings present |
| L3.5 | DiamondsAndVStacks §D6.5 (`etale-site-comparison`) | yes | yes | heading and slug present in the cited section |
| L3.5 | DiamondSixOperations Layer S0 | yes | yes | layer heading present; Rf_!, Rf^!, smoothness as used |
| L3.5 | SchemeAndStackFoundations §§0.4, 0.23–0.23a | yes | yes | headings present |
| L4.1 | DiamondsAndVStacks §D6.4 (`gluing-and-the-diamond-functor`) | yes | yes | heading and slug present in the cited section |
| L4.1 | AdicSpacesPartII §R1.2 (`scheme-fibre-product-analytification`) | yes | yes | slug stands in the cited section |
| L4.1 | AdicSpacesPartIII §R2.3 (`noetherian-formal-scheme-as-adic-space`) | yes | yes | slug stands in the cited section |
| L4.1 | DiamondSixOperations Layer S4 | yes | yes | layer heading present; Rf_!, Rf^!, smoothness as used |
| L4.1 | DiamondSixOperations Layer S5 | yes | yes | layer heading present; Rf_!, Rf^!, smoothness as used |
| L4.2 | ClassicalAdicEtaleCohomology §8.2 | yes | yes | headings 8.2, 10.4, 11.1, 11.2 present |
| L4.2 | DiamondEtaleCohomology Layer C3 | yes | yes | section headings present; D_ét, repleteness, four operations, field-change invariance as used |
| L4.2 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L4.2 | SchemeAndStackFoundations §2.17 | yes | yes | headings present |
| L4.2 | DiamondsAndVStacks §D6.5 (`etale-site-comparison`) | yes | yes | heading and slug present in the cited section |
| L4.2 | DiamondSixOperations Layer S0 | yes | yes | layer heading present; Rf_!, Rf^!, smoothness as used |
| L5.1 | SchemeAndStackFoundations §4.19 (`alteration_theorem`), §§4.16–4.17 (alterations and strict normal crossings), and §0.9 (finite-presentation descent) | yes | yes | headings present |
| L5.2 | SchemeAndStackFoundations §2.16 (`proper_hypercover_descent`) and §§4.16–4.20 (`alteration_theorem` for regular projective models and the semistable trait alteration) | yes | yes | headings present |
| L5.2 | EtaleCohomologyFoundations §§F.0.1, 0.8, F.2.1, F.3 (proper base change) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L5.2 | SchemeAndStackFoundations §2.17 | yes | yes | headings present |
| L5.2 | EnhancedDerivedSheaves §§E1.3–E1.4, E2.6, E3.4 | yes | yes | headings E1.3–E4.5 present at this head; completion, tensor–Hom, reconstruction as used |
| L5.3 | EtaleCohomologyFoundations §0.10 (`ClassicalAlgebraic.smoothBoundaryPurity`) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L5.3 | EtaleCohomologyFoundations §F.6 (`VanishingCycles.smoothPairGysin`) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L5.3 | EtaleCohomologyFoundations §0.9 (`ClassicalAlgebraic.cycleClasses`) | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L5.3 | EtaleCohomologyFoundations §§0.7, 0.10, F.6 | yes | yes | headings present; §0.8 read in full: compactifiable maps, D⁺ torsion, any Λ |
| L5.3 | ClassicalAdicEtaleCohomology §10.4 | yes | yes | headings 8.2, 10.4, 11.1, 11.2 present |
| L5.3 | ClassicalAdicEtaleCohomology §§8.2, 11.1–11.2 | yes | yes | headings 8.2, 10.4, 11.1, 11.2 present |
| L5.3 | SchemeAndStackFoundations §§4.16–4.20 (`alteration_theorem` for regular projective models and the semistable trait alteration) | yes | yes | headings present |

- Merge base against head: 7 layers, none removed, retitled or added; each `####` section keeps its slug and gains a number. L2.10 keeps its id, slug, Checks and `SchemeSupport.strictRefinement`; the seven items it no longer lists (`SchemeSupport.extend`, `.compactification`, `.open`, `.proper`, `.compose`, `.baseChange`, `.projection`) are statements EtaleCohomologyFoundations §§0.8, F.2.4, F.2.7 own, each kept in the section's text with its supplier section; no other roadmap, on `main` or at an open head, cites those names. `SchemeSupport.adic` moved to L2.11 with its statement.
- Library declarations opened at the pin (Tau Ceti `f98bd9c`, sources read; their object files are not built here): the 22 names of the *In Tau Ceti:* lines in `TauCeti/AlgebraicGeometry/Compactification/Strict.lean`, `FinitePresentation.lean`, `Limit.lean`, `Equalizer.lean`, `CartierBoundary.lean` and `TauCeti/AlgebraicGeometry/EffectiveCartierDivisor/Basic.lean`, each in the namespace the README writes; `AlgebraicGeometry.Scheme.Modules.isFiniteLocallyFree` (`TauCeti/AlgebraicGeometry/VectorBundle/FiniteLocallyFree.lean`); Mathlib `CategoryTheory.MorphismProperty.Localization`.
- Cross-roadmap citations resolved: the 118 rows above, none missing.
- Source locators: the changed passages add none. [ECD] Proposition 27.4 was read again in arXiv v3 (its text, line 6844): hypotheses and the direction of the adjoint statement agree with L3.5 and with the sample's §2.9 locator. The seeded sample (§§2.1–2.9) lies in untouched text.
- Elaboration: `lake env lean` on `TauCetiRoadmap/AdicCoefficientsAndComparisons/Suggested.lean` gives two `declaration uses sorry` warnings (lines 51 and 76) and nothing else. No declaration was added or restated, so the signature comparison of the earlier rounds stands; the file has two predicates with bodies and two theorems.
- Automatic checks: the worker's run passed every check (one note on the bare `import Mathlib`, which is not a remark). Dependency check: `depcheck: 24 roadmaps, 105 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- The description against the head: the entry for this roadmap (section counts 6, 5, 11, 5, 2, 3; the move to L2.11; the pins; L2.10 citing EtaleCohomologyFoundations §§0.8, F.2.1, F.2.4, F.2.7; the *In Tau Ceti:* lines; `Suggested.lean` dropping `cartierBoundary_strictRefinement`) agrees with the head sentence by sentence. Changes outside roadmap folders: none.

Downstream use: not run (a review of the change; no headline statement changed).

Overlap check: read EtaleCohomologyFoundations, DiamondSixOperations and ClassicalAdicEtaleCohomology (scope lines and the cited sections). Shared object: `Rf_!` for separated finite-type maps of qcqs schemes; owner EtaleCohomologyFoundations §0.8, which L2.10 now cites; L2.11 owns the left-completed and regular-adic extensions (C01 for the comparison's domain). DiamondSixOperations hands adic coefficients and the scheme comparison to this roadmap. The open #5417 also changes this folder and merges cleanly with this head.

Source independence: changed passages only; 4 passages compared (L2.10's opening paragraph, the supplier contract row, the summary sentence, the docstring of `Suggested.lean`) with 1 source ([ECD] Proposition 27.4 and its proof), none shared: the new text describes a supplier roadmap, not a source. Largest share [ECD], 42 of 81 bracketed locators, as counted before. Arrangement not compared: no layer is added, removed or reordered.

Research link: Layers L0–L4 and L6 plan Scholze's adic coefficients and his comparison of schemes with v-sheaves (Scholze 2017, [ECD] §§26–27, Propositions 27.1–27.7); L2's compactification refinements are those the README attributes to Zavyalov (2025) and Boxer–Pilloni (2026). Rests on the README's summary and references and on [ECD] read at §27.

## Not verifiable

- Page numbers of [ECD]: the README cites arXiv v4; the text read is v3, whose pages in §27 run about one earlier (Proposition 27.4 begins on its p. 164). Proposition numbers and hypotheses were checked; the v4 pages were not.
- The description's figures from `check_sections.py --all`: the script is not in the repository at this head.
- The end of the description, cut in the copy read (after the entry for SurfaceGroupCharacterVarieties), was not read.

## Source issues

- none

## For the human reviewers

- none
