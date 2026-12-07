# Review of ModularCurves (pull request #4172 at 1218a13)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 151 changed lines since `f141f54`. Checked were every passage the change adds, moves or rewrites (Layer 0's introduction, §§0.2, 0.10, 10.1–10.5, the consumer and scope lines), the stated needs of the README at the merge base, at this head and merged into current `main`, the roadmaps that cite the moved material, the library declarations the new text names, and the elaboration of `Suggested.lean`. Accepted: the two cycles of stated needs (§0.2 ↔ §0.3 and §10.1 ↔ §10.2) are gone, every statement taken out of §§0.2 and 10.1 reappears in full in §§0.10 and 10.5 with no id lost, and the new naturality clause, the properness argument and the two Checks of §10.5 are true; there are three small corrections and two format notes, none blocking. Left for a human: only that Katz–Mazur, the most-cited source, could not be read.

## C01 — A sentence left in §0.2 still reads as using the quotient that now lives in §0.10

The Cartier-duality paragraph of §0.2 (line 416) still asks to "derive the kernel–quotient comparison only under the hypotheses which keep both objects in this category". At the merge base the quotient `G/C` was constructed a few lines earlier in the same section, and §0.2's *Needs:* named §0.3 "for the fppf quotient"; both have moved to §0.10, which needs §0.2. Read as `(G/C)ᴰ ≅ ker(Gᴰ → Cᴰ)` (for `C = μ_p ⊂ G = μ_{p²}` over `𝔽_p`: `(G/C)ᴰ ≅ ℤ/p ≅ pℤ/p²ℤ = ker(ℤ/p² → ℤ/p)`), the clause needs §0.10's `G/C`, so the cycle the change removes survives inside §0.2 without appearing on any *Needs:* line.

Either state the clause for a given fppf-exact sequence `0 → C → G → Q → 0` of finite locally free commutative groups, concluding `Qᴰ ≅ ker(Gᴰ → Cᴰ)`, which constructs no quotient, or move it to §0.10.

## C02 — Part of §0.10 is already in the pinned Tau Ceti, and the item does not name it

For an affine group `Spec H` over a ring `R` and a closed normal subgroup cut out by a normal Hopf ideal, Tau Ceti builds the fppf quotient sheaf (`TauCeti.CommHopfAlgCat.fppfQuotientSheaf`, `fppfQuotientProjection`), proves the projection locally surjective (`isLocallySurjective_fppfQuotientProjection`), the subgroup its kernel (`isLimitFppfQuotientKernel`) and the torsor square (`isPullback_fppfQuotientTorsor`), asserting no representability (files `Algebra/AlgebraicGroup/Fppf/Quotient/Basic.lean`, `Projection.lean`, `Exact.lean`, `Torsor.lean`). That is the exactness half of §0.10 over an affine base for normal `C`. The item stays, as an item of the roadmap on `main`; naming these declarations in §0.10 and on its *Needs:* line would show what remains owned here: representability by a scheme under §0.3's hypotheses, and the cases over a non-affine base.

## C03 — The description says no mathematical statement is added, but ModularCurves §10.5 adds some

The description says: "Existing sections keep their numbers, and no mathematical statement is added or dropped, with the one change of route noted under LFunctions." In this folder §10.5 has two new Checks (density of `Y₀(N)_k` in `X₀(N)_k` from the Cartier cusp divisor; the boundary input needed for normality of the target), and the base-change theorem's compatibility with `X₁(N) → X₀(N)` and with the inertia action, a clause at the merge base, is now a naturality statement for every morphism over the `j`-line. All three are true, but a reader comparing the description with the diff will look for them. The ModularCurves bullet would be accurate with: "§10.5 also gains two Checks, and its compatibility with `X₁(N) → X₀(N)` and the inertia action is restated as naturality of the comparison under `Scheme.Hom.normalizationMap`; §10.1 keeps properness, argued from finiteness over `ℙ¹_j`."

## N01 — §0.10 has no Check

One that separates the scheme quotient from a quotient by points would fit: over `𝔽_p`, `𝔾_m/μ_p ≅ 𝔾_m` with projection `t ↦ t^p` of degree `p`, while `μ_p` has a single geometric point, so a quotient read off the points would be the identity.

## N02 — The consumer line for FiniteFlatGroupsAndIntegralPadicHodgeTheory names labels that do not cover §0.10

Line 4622 says §§0.2–0.5 and 0.10 are "cited by the labels 0B–0E, 2B and 7E"; no label resolves to §0.10, which that roadmap cites by its number. "… and 7E, and by the number 0.10" would match.

## Questions for the author

- In §0.10, is `C` meant to be normal in `G`, or `G` commutative as for every consumer? For `C = ⟨(12)⟩` in the constant group `S₃`, `G/C` is three copies of the base with no group law, so "exact as a sequence of fppf sheaves" can only mean exact as pointed sheaves (`G → G/C` a `C`-torsor), and the Tau Ceti exactness of C02 is stated for normal subgroups. What stopped me: the moved sentence does not say which group schemes of §0.2 it ranges over.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| §0.10 quotient and exactness | `μ_p ⊂ 𝔾_m` over `𝔽_p`; `C = G`; `C = 1`; `⟨(12)⟩ ⊂ S₃` constant | `𝔾_m/μ_p ≅ 𝔾_m` by `t ↦ t^p`, degree `p` (quotient by points: degree 1); `G/G = S`; `S₃/⟨(12)⟩` = 3 copies of `S`, no group | true; non-normal case only as pointed sheaves | C02, N01, question |
| §0.2 kernel–quotient comparison | `μ_p ⊂ μ_{p²}` over `𝔽_p` | `(G/C)ᴰ = (μ_p)ᴰ = ℤ/p`; `ker(ℤ/p² → ℤ/p) = pℤ/p²ℤ ≅ ℤ/p` | true; presupposes §0.10's `G/C` | C01 |
| Layer 0 intro: §0.10 uses §§0.2, 0.3 | *Needs:* of §§0.2, 0.3, 0.10 | §0.10 → {0.2, 0.3}; §0.3 → {0.2}; §0.2 → {} | agrees, acyclic | none |
| Stated needs of the README | merge base; head; head merged into current `main` | base cycles {0.2, 0.3}, {10.1, 10.2}; head none; merged none; forward edges 10.3 → 10.5, 10.4 → 10.5 only | cycles removed, none added | none |
| §10.1 `X_H` proper over `ℤ[1/N]` | `ℙ¹` over `ℤ[1/N]`; `N = 5`, `H = 1` | `ℙ¹` proper (Tau Ceti instance); `X₁(5) → ℙ¹_j` finite of degree 12, so proper; `Y₁(5)` affine, not proper | true | none |
| §10.5 smoothness of `X_H` | `N = 5`, `N = 11`, `H = 1`; `R[x,y]/(xy − π)` | `X₁(5)` genus 0, `X₁(11)` genus 1, smooth over `ℤ[1/N]`; `xy − π` regular, flat, singular closed fibre | true; regularity alone excluded | none |
| §10.5 geometric-fibre comparison | `D(t) ⊂ Spec k[t]` at `t = 0`; `N = 5`, `H = 1`, `k = 𝔽̄₂` | comparison `∅ → Spec k`, not iso; both sides `ℙ¹_k`, degree 12 over `ℙ¹_k`, 4 cusps | true; hypotheses needed | none |
| §10.5 naturality under `normalizationMap` | `Y₁(N) → Y₀(N)` over `ℙ¹_j`; diamond automorphisms | both composites `Norm(Y₁(N)_k) → X₀(N)_k` agree on `Y₁(N)_k`, lie over `ℙ¹_k`; target affine over `ℙ¹_k`, so equal by `normalization.hom_ext` | true | C03 |
| §10.5 Check 1 (density) | `X₀(5)`, `char k ≠ 5`; `D(t) ⊂ Spec k[t]` | `[∞] + 5[0]`, degree 6; equation `q₀⁵` a nonzerodivisor in `k[[q₀]]`; `Tor₁^{k[t]}(k, k) = k ≠ 0`; `∅` not dense in `Spec k` | true | none |
| §10.5 Check 2 (normality) | `X_{H,k}`, `k = k̄` | curve over a perfect field: normal ⟺ regular ⟺ smooth at closed points; source normal since `Y_{H,k}` smooth | true | none |
| §10.2 cusp counts (seeded) | `N = 5`, `H = 1` and `H = Δ`; `N = 13`, `H = Δ` | `(25−1)/2 = 12 = [PSL₂(ℤ):Γ₁(5)]`; 4 cusps, `2·1 + 2·5 = 12`; `24/4 = 6`, rank `4/2 = 2`; `168/12 = 14`, rank `12/6 = 2` | true | none |
| §§10.3, 10.4 gain §10.5 on *Needs:* | χ-constancy in smooth proper families; miracle flatness between smooth curves | both use smoothness of `X_H`, now §10.5's | correct | none |
| Fourth headline (Summary) | `N = 11`, `H` of order `gcd(10,12)/2` | `|H| = 1`; Shimura degree `num(10/12) = 5`; `X₁(11)` reduced cusps rank `10/1 = 10` | true | none |
| Description: "no mathematical statement is added" | this folder's diff | 2 new Check bullets, 1 restated clause, 0 dropped | false for this folder | C03 |

Downstream use: the Summary's fourth headline (`X_H` smooth proper over `ℤ[1/N]`, reduced cusp scheme finite étale of rank `(N − 1)/|H|`), 9 clauses: `N ≥ 5` prime → Layer 10 standing hypothesis; `H ≤ Δ` and the diamond action → §6.2; `Y_H` → §6.4; `j`-map → §6.5; `ℙ¹_j` → Tau Ceti `TauCeti.AlgebraicGeometry.projectiveLine`; `X_H` → §10.1 on Mathlib `Scheme.Hom.normalization`; proper → §10.1 with the properness of `ℙ¹`; smooth → §10.5 (§6.4 and §10.2); reduced cusps → §10.2.

- Source locators checked against the text: 0; every locator in the changed text is Katz–Mazur (Not verifiable).
- Library declarations opened at the pins: 18 — Mathlib `Scheme.Hom.normalizationPullback` with its `IsIso` instance for smooth base change, `normalizationDesc`, `normalization.hom_ext` (`AlgebraicGeometry/Normalization.lean`); Tau Ceti `Scheme.Hom.normalizationMap`, `isFinite_fromNormalization_of_isJapanese`, `tateCurve`, `isElliptic_baseChange_tateCurve`, `exists_tateCurve_j_eq`, `Scheme.Hom.isRelativeEffectiveCartier_ker_of_smoothOfRelativeDimension`, the properness of `projectiveLine`, and seven declarations under `Algebra/AlgebraicGroup/Fppf/Quotient`.
- Cross-roadmap citations resolved: 8 — FiniteFlatGroupsAndIntegralPadicHodgeTheory and SmallRamificationAndAbelianVarietyBaseCases now cite §0.10 for the quotient; GroupSchemesOverABase and SchemeAndStackFoundations cite 0B/0C for what stays there; AbelianSchemesAndArithmeticModuli §A3.3; ModularCurvesPartII cites "Layer 10, item 1" only for the recognition criterion, which stays in §10.1.
- Dependency check: `depcheck: 51 roadmaps, 246 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks at this head all passed; elaboration of `Suggested.lean` (unchanged by this change): 0 errors, 32 warnings, all `declaration uses sorry`; the five unresolved-name leads are declarations of `Suggested.lean`.
- Merge: the head merges into current `main` without conflict, and the five other open pull requests that change this roadmap merge cleanly with it.
- Record: 0 headings removed, 2 added, 0 Lean declarations changed; every sentence removed from §§0.2 and 10.1 is found again in §§0.10 and 10.5.
- Wording: 999 added words against six cached source texts: 0 shared runs of seven words.

Overlap check: read SchemeAndStackFoundations (on main and at two open heads), JacobianChallenge and PurityForFlatCohomology, and for §0.10's object AbelianSchemesAndArithmeticModuli §A3.3 and GroupSchemesOverABase §4.1: quotients of abelian schemes are AbelianSchemesAndArithmeticModuli's (it cites ModularCurves 0E), quotients over a field GroupSchemesOverABase's; the representable quotient over a general base stays ModularCurves', as on main in §0.2; nothing else shared.

Source independence: changed passages only; 9 passages compared with 4 sources (Conrad, Loeffler, Conrad's reductive-group notes, three Stacks extracts), none shared; largest share KM, about 211 of about 430 source mentions, not readable; contents not compared (the change adds sections, no layer).

Research link: Layer 10 is the curve geometry of Mazur, *Modular curves and the Eisenstein ideal* (1977), Ch. II §§1–2, and Layers 3–9 the Drinfeld-level moduli theory of Katz–Mazur (1985), consumed by ModularCurvesPartII and FiniteFlatGroupsAndIntegralPadicHodgeTheory; rests on the README's Summary and Layer 10 introduction.

## Not verifiable

- KM 8.6.3.2, 8.7–8.11, 10.6 and 10.8 (§10.2, the one seeded target in affected text), and KM's Notes Added in Proof, pp. 508–509, and KM 8.5 (§10.5): Katz–Mazur, *Arithmetic Moduli of Elliptic Curves* (Princeton University Press, 1985), is not in the roadmap's source manifest or the sources cache and has no open edition; looked only there.
- The other fourteen targets of the seeded sample lie in untouched text that the change does not affect and were not checked.

Automatic checks set aside as false positives: run by hand without the list of this pull request's own folders, the check for changes outside the folder flags the 41 other roadmap folders the pull request also changes; each is one of its own folders, and the diff outside them is empty.

## Source issues

- none

## For the human reviewers

- Not tested: Katz–Mazur (KM), the source with the largest share of the README's source mentions (about 211 of 430), could not be read; the wording of the changed passages (§§0.10, 10.1, 10.5) was not compared with it.
