# Review of AdicSpacesPartIII (pull request #5304 at bcc3230)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 224 changed lines since `88b1f7a`. I checked the five added units (F0.10, F0.11, R2.12–R2.14) against EGA III₁, Zavyalov's mod-p Poincaré duality paper and de Jong's IHÉS paper at their locators, the six consumer lines and the new reference, every supplier citation, and duplication against main and the open heads. Changes are needed for one finding: R2.14 states de Jong's Lemma 7.1.9 only for complete local `A`, the consumer's case, although the source and this roadmap's Berthelot functor cover every affine object of `FS_R`. There are also two small corrections and one format note, none blocking, and nothing is left for a human to decide.

## R01 (P2) — §R2.14 is stated only for complete local `A`, although its source and R2.9's functor cover every affine object of `FS_R`

A supplier section is written in the supplier's generality. As it stands, a later roadmap that needs the rigid points of `(Spf A)^rig` for a non-local `A` in `FS_R` has nothing to cite, although the statement and proof are the same. Examples are `A = R[[q]]⟨T⟩`, whose generic fibre is an open disc times a closed disc, or a quotient of `R[[q_1,…,q_n]]⟨T_1,…,T_m⟩`. The hypothesis in the second sentence of §R2.14 (line 8232), "`A` a complete local noetherian `R`-algebra, with its `𝔪_A`-adic topology, whose residue field is finite over `κ`", copies the consumer's contract (CompletedCohomologyAndLocalGlobalCompatibilityPartII, gap `berthelot-points-components`) rather than the source's generality.

Here is how I know. De Jong's §7.1 (p. 75; deJ line 2437) fixes `X = Spf A` with `A` noetherian adic, `I` its largest ideal of definition and `A/I` finitely generated over the residue field. That is exactly an affine object of `FS_O`. Lemma 7.1.9 (p. 78; deJ line 2553) is stated for that `A`. Its proof uses the hypothesis only to get that `A/q` has residue field finite over `k` (deJ lines 2570–2573). R2.9 constructs `(·)^rig` on all of `FS_C`, with `C = R` allowed. For complete local `A`, "residue field finite over `κ`" is the same as "`A/𝔪_A` finitely generated over `κ`", so the present statement is a special case. The smallest repair is to take `A` to be a noetherian adic `R`-algebra whose largest ideal of definition `I` has `A/I` finitely generated over `κ` (so that `Spf A` is an affine object of `FS_R`), and to adjust the heading to match. The complete local case, which is what the consumer uses, would then be a Check. The three existing Checks (`A = R`, `R[[q]]`, `R/(π)`) remain valid unchanged.

## C01 — Clause (i) of §R2.12 is Zavyalov's Theorem B.9, not Theorem 2.7.1, the only locator given

The locator "(Zavyalov-PD, Theorem 2.7.1, pp. 25–26.)" and the next sentence, "This is the reduced fibre theorem over an algebraically closed field" (line 8173), send a reader to a statement that gives only (ii). Theorem 2.7.1 (p. 25; Zavyalov-PD line 1125) is the equivalence of localised categories.

Clause (i), a model with reduced special fibre mapping to a given model by a rig-isomorphism, cannot be read off from that equivalence and Raynaud's theorem alone. It is Theorem B.9, which the source calls the Reduced Fiber Theorem (p. 90; line 4268): a finite rig-isomorphism `X̃ → X` with reduced special fibre. The proof of 2.7.1 (p. 26) invokes it. A repair: "(Zavyalov-PD, Theorem 2.7.1, pp. 25–26, for (ii); for (i), Theorem B.9, p. 90, on which its proof rests.)" Alternatively, say that (i) is taken from the proof of 2.7.1.

## C02 — The reference entry for [deJ] still says the work is cited only through Conrad-MR

The entry at line 12503 ends "(cited through Conrad-MR as [deJ])". §R2.14 now cites de Jong directly, at Lemma 7.1.9, p. 78, a locator I checked against the paper. A reader judging where the locator comes from is misled. Appending a sentence to that entry, such as "Lemma 7.1.9, p. 78, is cited directly at R2.14.", would fix it.

## N01 — The "Suggested names:" lines of the new units put proposed names in backticks

Lines 3071, 3119, 8176, 8215 and 8246 put proposed names in backticks (for example `FormalScheme.reductionOfFiniteIdealType`). Convention 13 (lines 175–176) gives the suggested names of README-only targets in italics, so that they cannot be taken for declarations of `Suggested.lean`. Italics, or a "Define … prove …" sentence, would match the convention.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| F0.10 *proper-formal-higher-direct-images* | identity of `Spf ℤ_p`; `p`-adic `P¹_{ℤ_p}`, `O(−2)`; `Spf ℤ_p⟨T⟩ → Spf ℤ_p` | `O ≅ lim ℤ/p^{k+1}`; `H¹ = lim ℤ/p^{k+1} = ℤ_p`, `N_k = p^{k+1}ℤ_p`, `pN_k = N_{k+1}`; `H⁰ = ℤ_p⟨T⟩` not finite | holds; EGA III₁ 3.4.2–3.4.4, pp. 119–120 confirmed | none |
| F0.11 *reduction-finite-ideal-type* | `Spf O_C`, `J = (ϖ)`, `(ϖ²)`; `Spf ℤ_p⟨T⟩`, `g = T`; `T = Spec 𝔽_p[ε]` | both radicals `𝔪_C`, `X_red = Spec k`; `A_{T}/p = 𝔽_p[T^{±1}] = D(T̄)`; `id_T` does not factor through `Spec 𝔽_p` | holds | none |
| R2.12 *reduced-special-fibre-models* | disc and its `(T, ϖ)` blow-up; `Sp ℚ_p(√p)`; `Sp K[T]/(T²)` | fibres `A¹` and `A¹ ∪ P¹` (one point), reduced, rig-iso not iso; rank-2 `A ⊆ ℤ_p[√p]` with reduced fibre is unramified: none; nonreduced generic fibre: no model (Lemma B.7) | holds | C01 |
| R2.13 *smooth-generic-fibre-algebraization* | `O_K⟨T⟩`; `O_K⟨T,U⟩/(TU−ϖ)`; `B = O_K`; `A′ = O_K[T] × K` | `A = O_K[T]`; `A[1/ϖ] = K[T^{±1}]`, dimension 1, torsion free; `A = O_K`, `d = 0`; `Â′ = O_K⟨T⟩` but `A′[1/ϖ]` impure: the dimension clause is content | holds; Lemma B.5, p. 89 | none |
| R2.14 *complete-local-rig-points* | `A = R`; `R[[q]]`; `R/(π)`; non-local `R[[q]]⟨T⟩` | one point, `K`; points `|t| < 1` ↔ irreducible distinguished polynomials, `(π, q)` gives none, completions `K[[q]]`; both empty; 7.1.9 applies, R2.14 excludes it | holds; narrower than source | R01 |
| consumer lines 11890–11895 | each named consumer section | SchemeKTheoryOperationsPartII §4.7 needs F0.10; DiamondsAndVStacksPartII D9.7, D11.1 carry the gap F0.11 fills; ClassicalAdicEtaleCohomologyPartII §§1.4, 1.6 cite R2.13, §§1.7, 5.1 cite R2.12 | true | none |
| consumer line for R2.14 | CompletedCohomologyAndLocalGlobalCompatibilityPartII on main | §5.2 (line 329) and §6.1 (line 385) carry `gap:berthelot-points-components`, whose point clause is R2.14 | true | none |
| *completed-localization* (sample) | EGA I Ch. 0, 7.6.1–7.6.18 | 7.6.1 p. 72, 7.6.15 p. 74, 7.6.17 p. 75; local and noetherian for adic noetherian `A` (7.6.18) | holds | none |
| *coherent-as-inverse-system* (sample) | EGA I Ch. I, 10.11.3–10.11.5; `(ℤ/p^{min(n+1,k)})_n` | all on p. 204; compatible, limit `ℤ/p^k` | holds | none |

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §R2.12 | AdicSpacesPartII §R1.1 *rigid-analytic-space* | yes, at this head (heading line 8402, unit line 8472) | yes: Tate rigid `K`-spaces, the target category of (ii) | reducedness is the standard property of the local rings |
| §R2.13 | AdicSpacesPartII §R0.16 | yes (line 5692) | yes: smooth morphisms and `Smooth.relativeDimension` | gives "smooth of pure dimension `d`" for `Sp(B[1/ϖ])` |
| §R2.14 | AdicSpacesPartII §R1.1 *rigid-analytic-space* | yes | yes: rigid points, residue fields, local rings | — |
| §R2.13 (remark, not a need) | AdicSpacesPartIV F1.5 *elkik-lifting-algebraisation* (b) | yes, main line 3659 | described correctly: noetherian henselian pairs, principal `J` | no supplier edge |
| §F0.11 | Tau Ceti `IsAdic.radical_eq` | yes, `TauCeti/Topology/Algebra/Nonarchimedean/AdicTopology/Basic.lean:192` | yes: ideals defining one adic topology have equal radicals | library, root namespace |

- Earlier findings (review of the merged text): R01 repaired, line 12357 reads "`TauCeti.Huber.spectralSeminorm`, `TauCeti.Huber.spectralSeminorm_eq_of_ringOfDefinition`, …" and rows 12342–12358 cite `TauCeti.Huber.*`. R02 repaired, line 9140 reads "the open mapping theorem `_root_.LinearMap.isOpenMap_of_isTateRing`". R03 repaired, line 1336 reads "The Check *thickeningSystem_two_stage* computes this". R04 repaired, `Suggested.lean` line 261 reads "stated there for Banach rings with no topologically nilpotent unit assumed".
- Source locators checked against the text: 12. EGA-III-1 3.4.1–3.4.4 (lines 4444–4507, pp. 119–120), 3.4.5 (lines 4575–4584), 5.4.3 Remarque (line 5960). Zavyalov-PD Thm 2.7.1 (line 1125, pp. 25–26), Appendix B setting (line 4177), Lemma B.5 (line 4217, p. 89), Lemma B.7 and Thm B.9 (lines 4253, 4268, p. 90). deJ §7 and §7.1 setting (lines 2421, 2437), Lemma 7.1.9 (line 2553, p. 78). EGA-I 0.7.6.1–7.6.18 (lines 2750–2887), I.10.11.3–10.11.5 (lines 8212–8230). Of the seeded sample, only the two units the new sections build on fall in the change's reach; the other 13 lie in untouched text it does not affect.
- Library declarations opened at the pin: Tau Ceti `IsAdic.radical_eq` (AdicTopology/Basic.lean:192), `TauCeti.FormalScheme` (AlgebraicGeometry/FormalScheme/Basic.lean:47), `TauCeti.FormalScheme.isFiniteLength_cohomology_of_isProper` (FormalScheme/SchemeOverSpf/Cohomology.lean; schemes over `Spf A`, not F0.10). Mathlib `CategoryTheory.Sheaf.H` (Sites/SheafCohomology/Basic.lean:60), `CategoryTheory.Functor.IsMittagLeffler` (CofilteredSystem.lean:136), `AlgebraicGeometry.IsReduced`, `IsAdicComplete`, `Algebra.Smooth`, `Algebra.FinitePresentation`, `AdicCompletion`, `IsLocalRing`, `MaximalSpectrum`.
- Cross-roadmap citations resolved: AdicSpacesPartII §§R0.16, R1.1 (head); AdicSpacesPartIV F1.5, SchemeAndStackFoundations §4.9 (main); the consumer sections above (head, and main for CompletedCohomologyAndLocalGlobalCompatibilityPartII). The ids F0.10, F0.11, R2.12–R2.14 occur nowhere in the README at the merge base or in any README on main. Each new unit ends its layer with the next free id, and no old line changed (224 insertions, 0 deletions).
- Automatic checks: every check passed. Dependency check output: `depcheck: 30 roadmaps, 142 edges, 0 problem(s)`, no UPWARD or CYCLE line. `lake env lean` on `Suggested.lean`: 22 `sorry` warnings, no error, no other warning. The change does not touch `Suggested.lean`, and no new unit has a Lean carrier at the pins.
- Overlap check: I read AdicSpacesPartII and ClassicalAdicEtaleCohomology (this head) and AdicSpacesPartIV and AdicEtaleGeometry (main). On reduced-fibre models, ClassicalAdicEtaleCohomology owns the relative curve case (BLR IV, Thm 2.1, line 4100) and R2.12 the absolute case over algebraically closed `K`, so the statements are distinct. On Elkik algebraisation, AdicSpacesPartIV F1.5(b) owns the noetherian henselian case and R2.13 the rank-one case. Formal-scheme reduction (F0.11) and proper formal direct images (F0.10) have no other owner. None of the five objects occurs in the 32 open checkouts.
- Source independence: changed passages only. I compared 9 passages (the five statements, the remarks of F0.10, R2.12 and R2.13, and the Checks of R2.12 and R2.14) with 3 sources (EGA-III-1, Zavyalov-PD, deJ). No wording is shared beyond the theorems' content ("localized by rig-isomorphisms"; the four conclusions of 3.4.4). The largest share is EGA-III-1, 4 of the 7 locators in the changed text. No layer is added, removed or reordered, so contents were not compared.
- Research link: R2.12–R2.13 are the reduced-fibre and refined Elkik inputs of Zavyalov's mod-p Poincaré duality (Zavyalov-PD, 2024, §2.7 and Appendix B), which ClassicalAdicEtaleCohomologyPartII consumes. R2.14 is de Jong's (1995) Lemma 7.1.9 on Berthelot generic fibres. The roadmap's headlines are Raynaud's, Kiehl's and Köpf's theorems (README summary and the sources read).

## Not verifiable

- none (BL-II is settled as uncertified, and no changed passage cites it).

## Source issues

- none

## For the human reviewers

- none
