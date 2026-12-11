# Review of DerivedModuleAlgebra (pull request #5319 at 9699a59)

**Verdict:** accepted

**Summary.** An incremental re-review of the 109 lines changed since `9998ec0`: the branch has merged `main`, which now carries §0.26 (the homological edge morphisms and five-term sequence), and the pull request accordingly no longer adds §S.2 or its sentence on CohomologyOfGroups. Against `main` the folder's change is now §1.10 and one consumer sentence, both word for word as the previous review read them; I recomputed a sample of §1.10's Checks and the Check of §0.26 that the consumer paragraph cites, and all hold. There are no findings and no small corrections; the previous small correction is repaired, one format note stands, and nothing is left for a human to decide.

## N01 — The guide to the layers still does not place §1.10

"How to read the build" gives Layer 3 as "Sections 1.1–1.9" (line 64). Writing "Sections 1.1–1.10" and adding "and the completion of unbounded complexes with bounded torsion" to that sentence would place the new unit.

## Previous findings

The previous report (of `9998ec0`) had no finding; its two other remarks:

- C01 — repaired: §S.2 is gone; §0.26 (line 1176) is `main`'s text; lines 2884–2885 read "CohomologyOfGroups uses the double-complex spectral sequence of §S.1 and the homological edge morphisms and five-term sequence of §0.26", and the description says so.
- N01 — not repaired: line 64 still reads "Sections 1.1–1.9 prove the exactness of the supplied derived limit and build the tensor–Hom adjunction, …"; written again above as N01.

## Verified sound

The change since `9998ec0`: §S.2 (71 lines) removed; §0.26 and the CohomologyOfGroups sentence arrive from `main` unchanged; the QWittVectors sentence is re-wrapped. Against `main` the folder differs by 106 inserted lines and nothing else (§1.10, lines 2413–2515, and lines 2886–2887); `Suggested.lean` is `main`'s. §S.2 was never on `main`, so no recorded layer or item is removed; no roadmap at this head, on `main` or at an open head cites "§S.2". The description's paragraph on §0.26 agrees with the head: CohomologyOfGroups cites DerivedModuleAlgebra §0.26 in 6.3, 6.4 and 6.7 (its lines 1385, 1405, 1540) and the supplier-gap token for it is gone. The table row "DerivedModuleAlgebra | §1.10 | QWittVectors" and the shared-folder line (#5331 also changes this folder; the second to merge is rebased on the first) are accurate; #5331 numbers its Layer 3 additions 1.11–1.14 and carries the same §0.26, so no id clashes.

| Statement | Instances | Values on each side | Result | Change |
| --- | --- | --- | --- | --- |
| §0.26 Check (cited by the consumer paragraph) | `a (2,0)`, `b (1,1)`, `c (1,0)`, `e (0,1)`; `a ↦ c`, `b ↦ c`, `b ↦ e` over `R ≠ 0` | column 1 acyclic; `E² = R` at `(2,0)`, `(0,1)`, else `0`; `Tot`: `2×2` unit determinant, acyclic; sequence `0 → R → R → 0 → 0` | exact iff `d²` iso; zero map fails at `E²_(2,0)` | none |
| §0.26 edge positions | `r ≥ 2`, leaving `(0,n)`, `(1,0)`; `r ≥ 3` leaving `(2,0)` | target columns `−r`, `1−r`, `2−r`, all `< 0`; entering `(n,0)` from row `1−r < 0` | True | none |
| §1.10 Check 1 | `ℤ`, `f = p`, `N = ℤ[1/p]/ℤ` | `N/p^n = 0`, so `N^∧ = 0`; `N[p^n] ≅ ℤ/p^n`, transitions `×p` onto, `lim = ℤ_p`, `lim¹ = 0`: `Λ_p(N[0]) = ℤ_p[1]` | True | none |
| §1.10 Check 2 | same, `i = −1` | `H^(−1)(M) = 0` completes to `0`; `H^(−1)(Λ_p M) = ℤ_p`; `H^0(M) = N` unbounded | hypothesis on `H^(i+1)` needed | none |
| §1.10 Check 4 | `f = 1`; `f = 0` | `N/1^n = 0`; at `0`: `n ≥ 1` kills all of `N`, so `c = 0` fails, `c = 1` works; `lim N/0 = N` | True | none |
| §1.10 Check 5 | `ℤ[q]/(q²−1)`, `f = q−1 = (0,−2)`, `g = 2` | basis `(1,1), (0,2)`: `N/2N` has 4 elements, `f(1,1) = (0,−2) ≠ 0`, `f² = (0,4) ∈ 2N`; `N^∧ = ℤ(1,1) ⊕ ℤ₂(0,2)`, so `N^∧/2 = ℤ/2 ⊕ ℤ₂/2`, 4 elements | True | none |
| §1.10 cohomology law | `ℤ`, `p`, `M = [ℤ --p→ ℤ]` | `H^0 = F_p`, bounded (`c = 1`); termwise `[ℤ_p --p→ ℤ_p]`, `H^0 = F_p = F_p^∧` | True | none |
| Consumer sentence, lines 2886–2887 | QWittVectors §9.5 at this head | its *Needs* ends "DerivedModuleAlgebra §1.10" (line 1197); its contract reads §1.10 with `f = q−1`, `g = p` (line 1382) | True | none |

The rows of the previous review for the remaining laws and Checks of §1.10 stand as in that review, of `9998ec0`; its rows for §S.2 no longer apply.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §1.10 | DerivedModuleAlgebra §0.K.1, §§1.1–1.4 | yes | yes, as in the previous review | internal; the unit cites no other roadmap |
| Downstream consumers (lines 2886–2887) | QWittVectors §9.5 | yes, line 1183 | yes: it uses the cohomology/completion comparison of §1.10 (lines 1195, 1197) | a consumer, not a supplier |

- Source locators: none in the changed passages; §1.10 cites no source and its routes are written out.
- Library declarations confirmed at the Tau Ceti pin `f98bd9c`: `TauCeti.derivedComplete_singleFunctor_of_pow_le_annihilator`, `TauCeti.derivedComplete_iff_isDerivedComplete_homology` (RingTheory/AdicCompletion/DerivedComplete.lean); `TauCeti.ModuleTower.derivedLimit`, `derivedLimitIsoLimComplex` (Algebra/Category/ModuleCat/Tower/DerivedLimit.lean); `subsingleton_limOne_of_isMittagLeffler` (Tower/ProZero.lean uses it).
- Cross-roadmap citations resolved: 5 (CohomologyOfGroups 6.3, 6.4, 6.7 and ownership paragraph on §0.26; QWittVectors §9.5 on §1.10), plus this README at #5331's head.
- Dependency check: `depcheck: 28 roadmaps, 124 edges, 0 problem(s)`; no UPWARD, CYCLE or `moved:` line.
- Elaboration: `lake env lean` on `Suggested.lean` exits 0 with 33 "declaration uses `sorry`" warnings and nothing else (Mathlib `9a422c5`, Tau Ceti `f98bd9c`); the file is unchanged against `main`, so no signature or padding question arises.
- Automatic checks: all of the worker's pass. Nothing changes outside the pull request's ten folders.
- Seeded sample: of the fifteen targets only 1.10 lies in the pull request's change; it has no source locator and was unchanged since the previous review. The README flags no locator as unverified.

Overlap check: read DerivedDeRhamCohomology, EnhancedDerivedSheaves, SpectralSequencesAndConvergencePartII; nothing shared. The object formerly shared with #5313 (§0.26) now has one statement, on `main`.

Source independence: changed passages only; 1 passage (the consumer sentences) compared with 0 sources, since it and §1.10 cite none; largest share StacksMA, 45 of 211 bracketed citations; contents not compared again, since the change adds, removes or reorders no layer.

Research link: §1.10 generalises the completion lemma that QWittVectors §9.5 needs for q-de Rham–Witt complexes (Wagner 2024, per that README), in the setting of Bhatt–Scholze 2019 derived completion. Rests on the READMEs and StacksMA §15.95.

## Not verifiable

- IllusieCC is settled as uncertified; the change does not touch it.

Automatic checks set aside as false positives: my own run of the checks, made without the pull request's folder list, reported the changes in BelyiMaps, DGAInfinity, DirectSummandsAndBigCohenMacaulay, K3SurfacesAndSymplecticBoundedness, ProfiniteCohomologyPartII, QWittVectors and SporadicOrders as changes outside the folder; they are folders of this same pull request, each with its own review.

## Source issues

- none

## For the human reviewers

- none
