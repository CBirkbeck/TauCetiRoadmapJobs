# Review of LubinTateFormalModulesAndQuasiCanonicalLifts (pull request #4687 at 608f067)
**Verdict:** accepted

**Summary.** A review of the change against `main`: 8 changed lines since `0a7d567`. The change adds ModularCurves §0.10 to four citations (§2.1's *Needs* line, Layer 2's Dependencies, the Scope and ownership bullet on finite locally free group schemes, and the ModularCurves supplier contract); each was resolved against ModularCurves at this head, where §0.10 states the fppf quotient by a closed finite locally free subgroup and its exact sequence, and §0.2 (label 0B) now only points to it. The previous review's one small correction (Layer 2's Dependencies and the scope bullet still naming §0B alone) is repaired at this head. There are no findings, no small corrections and no format notes; nothing is left for a human to decide.

## Verified sound

Earlier remark, checked against this head: the previous review's C01 asked for §0.10 in Layer 2's Dependencies and in the scope bullet. The head reads "ModularCurves §§0B, 0.10;" in Layer 2's Dependencies (line 933) and "ModularCurves §§0B, 0C, 0.10, 2B, 7C, 7D, 7E, 7F." in the scope bullet (line 2347): repaired.

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| §2.1: `0 → G[π^m] → G[π^(m+n)] → G[π^n] → 0` exact (*Needs* now ModularCurves §§0B, 0.10) | `𝔾̂_m` over `ℤ₂`, `m = n = 1` (`p = 2`) | `A_2 = ℤ₂[T]/(T⁴−1)` free on `1, T` over `A_1 = ℤ₂[U]/(U²−1)`, `U = T²`; kernel `A_2/(U−1) = ℤ₂[T]/(T²−1) = μ₂`; ranks `2·2 = 4` | holds |
| Same, equal characteristic | `R = 𝔽₂[[t]]`, `f = tX + X²`, `m = n = 1` | `f∘f = t²X + (t+t²)X² + X⁴`, rank `4 = q²`; `A_2` free on `1, X` over `A_1` (`Y = f(X)`); kernel `A_2/(Y) = R[[X]]/(f) = A_1` | holds |
| Same, degenerate levels | `m = 0`; `n = 0` | `m = 0`: `Spec R → G[π^n] → G[π^n]`, second map identity; `n = 0`: `G[π^m] → G[π^m] → Spec R` | holds |
| ModularCurves §0.10 as cited: quotient of `G` as in §0.2 by a closed finite locally free (normal) subgroup, exact as fppf sheaves | `G = G[π^(m+n)]`, `C = G[π^m]`, base `Spec R` affine | `G` finite locally free commutative, so every closed subgroup is normal (§0.10 says so); affine case is Tau Ceti's `fppfQuotientSheaf` with kernel and local surjectivity | citation fits |
| Contract line "§0.10 (fppf quotients by closed finite locally free subgroups and their exact sequences)" | ModularCurves README §0.10 at this head | heading "Quotients by finite locally free subgroups"; statement: construct the fppf quotient, prove the sequence exact, representability for `G` affine | matches |
| Untouched §§5.1, 5.2, 5.5 citing §§0B, 0C, 2B without 0.10 | read each | §5.1 uses closed subgroups only (§0.2); §5.2 builds the quotient by the Serre product itself; §5.5 takes `E/H` from §2B (ModularCurves §2.2) | not affected |
| §2.1 locator VZ07, Definition 2.2, pp.60–61 | VZ07 lines 2795–2845 | printed page 60 carries §2 "Heights", Lemma 2.1, Definition 2.2 (height of `[π]_F`); Lemma 2.4's proof on printed 61 | supported |
| §2.1 locator Y95, §3, p.295 | Y95 lines 99–125 | printed page 295: §3 begins, `T(G)` as limit over `G[π₀^m]` with transition `[π₀]`, free of rank `n` | supported |
| Headline `finrank_adjoin_primitive_lubinTate_root` (unchanged; cited from Layer 2) | `ℚ₂`, `f = (1+X)² − 1`, `m = 1, 2` | `[ℚ₂(−1):ℚ₂] = 1 = (2−1)·2⁰`; `[ℚ₂(i):ℚ₂] = 2 = (2−1)·2¹` | holds |

- Source locators checked against the text: 2 (VZ07 Definition 2.2 with its printed pages; Y95 §3 p.295), the locators of the one sampled target, §2.1, that the change touches. The other sampled targets lie in untouched text the change does not affect.
- Library declarations opened at the pinned Tau Ceti: `TauCeti.CommHopfAlgCat.fppfQuotientSheaf` and `fppfQuotientProjection` (Algebra/AlgebraicGroup/Fppf/Quotient/Basic.lean), `isLimitFppfQuotientKernel` (…/Quotient/Exact.lean), `isLocallySurjective_fppfQuotientProjection` (…/Quotient/Projection.lean), `isPullback_fppfQuotientTorsor` (…/Quotient/Torsor.lean), `TauCeti.FiniteLocallyFreeCommAffineGroupSchemeCat` (AlgebraicGeometry/AffineGroupScheme/CartierDuality/FiniteLocallyFree.lean): all present.
- Cross-roadmap citations resolved at this head: ModularCurves §0.10 (new in this pull request), §0.2 and §0.3 with the former-label table (0B is 0.2, 0C is 0.3); FiniteFlatGroupsAndIntegralPadicHodgeTheory §§R07.1.8, R07.1.12, R07.1.13, R07.1.20, R07.1.20a; BordismFormalGroups §F5.
- Record: the merge-base README has 10 layers; the head keeps every id and title; no heading and no Lean declaration is removed, added or restated.
- Overlap check: read AnticyclotomicLocalUnits, FiniteFlatGroupsAndIntegralPadicHodgeTheory, BordismFormalGroups; the one object the change concerns, the fppf quotient by a closed finite locally free subgroup, is owned by ModularCurves §0.10 (its affine sheaf by Tau Ceti) and cited from here and from FiniteFlatGroupsAndIntegralPadicHodgeTheory; nothing else shared by the change. No cited id is dropped by an open pull request. Of the other open pull requests that touch this folder, the four ordering and citation revisions and the Dirichlet L-function one merge cleanly with this head; the three that conflict do so only in LFunctions and ModularCurves files, outside this folder.
- Dependency check: `depcheck: 45 roadmaps, 197 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line. ModularCurves is on main.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: 8 warnings, each `declaration uses sorry`, nothing else. No file outside the roadmap folders this pull request owns is changed.
- The pull request's text: its sentence on this roadmap (citations of ModularCurves Layers 0B–0C add §0.10, where the fppf quotient now is) agrees with the head; the change removes no section, headline or declaration and adds no supplier (ModularCurves was already one).

Source independence: changed passages only: the 4 changed lines are cross-roadmap citations with no source wording; the §2.1 statement they attach to was compared with 2 sources (VZ07, Y95), none shared; largest share Y95, 24 of 96 locators by pattern count; contents not compared (the diff adds, removes or reorders no layer).

Research link: Layers 5–7 build the quasi-canonical lifts of Gross (1986) and Yu (1995); Layers 8–9 build the towers and formal traces used by Burungale, Kobayashi and Ota (2021) for Rubin's conjecture on local units. Rests on the README's summary and references.

## Not verifiable

- none: every locator in the changed and affected passages was read. LT65 is recorded as uncertified and is not cited in them.

## Source issues

- none

## For the human reviewers

- none
