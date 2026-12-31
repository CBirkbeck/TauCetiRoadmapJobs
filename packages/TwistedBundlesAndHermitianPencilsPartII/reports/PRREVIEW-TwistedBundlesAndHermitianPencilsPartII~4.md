# Review of TwistedBundlesAndHermitianPencilsPartII (pull request #7915 at f0368bc)
**Verdict:** needs changes

**Summary.** Changes are needed, for one reason: the renumbering of the supplier additions (SchemeAndStackFoundations §§4.26–4.27 → §§4.27–4.28, AlgebraicModuliForArithmeticGeometry §1.10 → §1.11) was carried through the routes, the Conventions, the Scope and the supplier contracts, but not through the *Needs:* lines of 2.1 and 2.2 nor one clause of Layer 2's Dependencies, which now cite sections on other subjects. The other changed passages, the new import and the description's account of the numbering are correct. One small correction and two format notes remain, none blocking; one licence question is left for the human reviewers.

## R01 (P2) — The *Needs:* lines of 2.1 and 2.2 and Layer 2's Dependencies still cite the supplier additions under their old numbers, which now belong to other sections

The work is scheduled from the *Needs:* lines, so 2.1 and 2.2 are now held behind sections they do not use and are not held behind the ones they do.

- The *Needs:* line of 2.1 (README lines 465–466) reads "SchemeAndStackFoundations §§0.3, 4.11, 4.26 and 5.9" and "AlgebraicModuliForArithmeticGeometry §§1.4 and 1.10". At this head SchemeAndStackFoundations §4.26 is "Ideal sheaves monomial along a strict normal crossings support" and AlgebraicModuliForArithmeticGeometry §1.10 is "Detection of cohomology on thickenings"; the route of 2.1 uses neither, and cites §4.27 (line 432) and §1.11 (lines 436 and 449).
- The *Needs:* line of 2.2 (line 547) reads "SchemeAndStackFoundations §§4.13 and 4.27". §4.27 is now the embedding of a blow-up; the route of 2.2(f) uses the connectedness of zero schemes, which it cites as §4.28 (line 532).
- Layer 2's Dependencies (line 623) reads "AlgebraicModuliForArithmeticGeometry §§1.4 and 1.10 for relative very ampleness and its powers and composites"; powers and composites are §1.11. The same paragraph already has §4.27 and §4.28 right.

The repair is three numbers: "§§0.3, 4.11, 4.27 and 5.9" and "§§1.4 and 1.11" on the *Needs:* line of 2.1, "§§4.13 and 4.28" on that of 2.2, and "§§1.4 and 1.11" in the Dependencies.

## C01 — Other open pull requests add the same two ids to SchemeAndStackFoundations, and the description names the wrong ones

This pull request adds SchemeAndStackFoundations §4.27 and §4.28. §4.27 is also added by #9840 (CrystalsAndSyntomicWindows, "Jouanolou's device") and #9941 (AbelianDualityAndLiftingPartII, "Embedded deformations of regularly immersed subschemes"), and §4.28 by #9941 ("Smoothness of Hilbert schemes at a point"). The second to merge renumbers its addition and its citations. The description's paragraph on numbering names #8268 and #8589 instead; at their heads those add a §4.26, which main has since taken. Its general sentence ("of any two pull requests that add sections there, the second to merge renumbers") is right; naming #9840 and #9941 would make the paragraph agree with the heads.

## N01 — In the added AlgebraicVectorBundles §4.3, the *Needs:* line still has no blank line before it

In `TauCetiRoadmap/AlgebraicVectorBundles/README.md` the *Needs:* line follows the last line of the route for (c) directly ("… `ν` is an isomorphism over that neighbourhood."), so it renders inside that paragraph. A blank line before it, inside the new unit, fixes this.

## N02 — The docstring of `exists_frobenius_factorization` uses the title of 4.1(d) for 4.1(f)

Unchanged: the docstring (`Suggested.lean` line 241) is headed "README 4.1(f), explicit parametrisation"; in the README that is the title of 4.1(d), and 4.1(f) is the hypersurface form. It would read "README 4.1(f), the hypersurface form of 4.1(d)".

## Previous findings

The previous report had no finding (no R01); its small corrections and format notes are accounted for here.

- C01 (two adders of one id) — not repairable before a merge; main took §4.26 and §1.10, the additions moved to §§4.27–4.28 and §1.11, and the move left three citations behind (R01); the shared ids are now those of C01.
- C02 (contract for the connectedness section said "projective") — repaired: "(b) for X proper, geometrically normal and geometrically connected over k of dimension at least 2, it is geometrically connected."
- N01 — not repaired: written again as N01.
- N02 — not repaired: written again as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 2.1(a), citation of the blow-up embedding (§4.27) | 𝔸²_k, origin, H = 𝒪, t = (x, y) | X′ = {x·T_1 = y·T_0} in 𝔸² × ℙ¹; 𝒪(1) restricts to 𝒪(−E) = b^*H ⊗ 𝒪(−E) | §4.27 states what the route uses; the *Needs:* line names §4.26 | R01 |
| 2.1(a)–(b), citation of powers and composites (§1.11) | blow-up p of ℙ²_k at a point, L = p^*𝒪(1) ⊗ 𝒪(−E), N = 𝒪(1) | L·L = 1 − 1 = 0, not very ample over k; (L ⊗ p^*N)² = 4 − 1 = 3 | §1.11 states what the route uses; the *Needs:* line and the Dependencies name §1.10 | R01 |
| 2.1(b), square after one step | K on T, E·E = −1, E·p^*K = 0, n = 1, 2 | (p^*K − nE)² = K·K − 0 − n²: K·K − 1, K·K − 4; README: K·K − n² | holds | none |
| 2.2(f), citation of connectedness (§4.28) | ℙ²_k, 𝒪(2), s = xy; ℙ² ⊔ ℙ²; a curve, degree 2 | two lines meeting, connected; two disjoint lines (X not connected); two points (depth 1) | §4.28(a) states what the route uses; the *Needs:* line names §4.27 | R01 |
| Contract for SchemeAndStackFoundations §4.28(b) | section at this head | section: connected proper X, geometrically normal and connected, dim ≥ 2; contract: "proper", same | agree | none |
| `Suggested.lean` import | `TauCeti.AlgebraicGeometry.Morphisms.Projective.Basic` | module present at the pin (Morphisms/Projective/Basic.lean); file elaborates, four `sorry` warnings | holds | none |

The rows for untouched statements stand as in the previous review, of `a2ea18b`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | SchemeAndStackFoundations §§0.3, 4.11 and 5.9 | main | yes | unchanged; as the earlier reviews recorded |
| 2.1 | SchemeAndStackFoundations §4.26 | main | no | monomial ideal sheaves; the route uses §4.27 (R01) |
| 2.1 | StableReduction §4.1 | main | yes | unchanged |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | relative very ampleness |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.10 | main | no | cohomology on thickenings; the route uses §1.11 (R01) |
| 2.1 | CyclotomicClassGroupsAndStickelberger §4.3 | main | yes | unchanged |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | main | yes | unchanged |
| 2.2 | SchemeAndStackFoundations §4.13 | main | yes | Bertini, Serre's criterion |
| 2.2 | SchemeAndStackFoundations §4.27 | added here | no | blow-up embedding; the route uses §4.28 (R01) |
| 2.2 | ModularCurves §0.9 | main | yes | unchanged |
| 2.2 | StableReduction §2.5 | main | yes | unchanged |
| 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | main | yes | unchanged |

- Changed passages: fourteen lines of the README (the Conventions, the routes of 2.1 and 2.2, Layer 2's Dependencies, the Scope, two supplier contracts) and one import of `Suggested.lean`; every occurrence of the five ids in the README was read (17 lines), three of them stale.
- Cross-roadmap citations resolved at this head: SchemeAndStackFoundations §§4.26, 4.27, 4.28 and AlgebraicModuliForArithmeticGeometry §§1.10, 1.11 by their headings and statements; AlgebraicVectorBundles §4.3 by its heading.
- Other heads read: #9840 and #9941 (their §§4.27–4.28), #8268 and #8589 (their §4.26).
- The description against the head: the numbering paragraph (§1.11, §§4.27–4.28) agrees with the supplier diffs; RankGapsOnThickCrosses and TwistedBundlesAndHermitianPencils are on main, as "every supplier is a roadmap on main" says; outside the folder the diff against main changes only the three supplier READMEs.
- Automatic checks: all passed at this head. Re-run here: "depcheck: 164 roadmaps, 1140 edges, 0 problem(s)"; "sections: 0 finding(s)". The section check resolves the stale ids because sections of those numbers exist; it does not read what they state. No supplier gap in the folder.
- Elaboration: `lake env lean` on `Suggested.lean` gives four warnings, each "declaration uses `sorry`", and nothing else.
- Filed text: one paragraph compared (the supplier citations of §§9–10 of board issue 40708, which name the suppliers and not these section numbers); departures: none.
- Fingerprints: no unit of the folder changes fingerprint against main; the roadmap is new. `metadata.toml`: math.AG, `core = true`.

Overlap check: read TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, TwistedBundlesAndHermitianPencilsPartIII, LogCalabiYauPairs, DynamicalDegreesOfRationalMaps, AlgebraicModuliForArithmeticGeometryPartII as the earlier reviews did; nothing shared, and the change adds no object. Shared new ids in one supplier: C01.

Source independence: changed passages only — 2 passages compared with 1 source (StacksVarieties, at the locator the §4.28 contract names), none shared; the arrangement was not compared again (no layer added, removed or reordered). Largest share as before: OAI26lib, about 58 of 72 locators.

Research link: the roadmap supplies the surface geometry (positioning, pencil, Fermat endpoint with H²(𝔾_m)[n] = 0) for the deformation argument toward the Tate conjecture for divisors over finite fields in OAI26TCD (OpenAI, 2026), §8 and Theorem 3.11; the endpoint makes explicit Shioda's 1974 unirationality of Fermat surfaces of degree p^ν + 1. Rests on the README and OAI26TCD §8.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics, personal-mathematics and importance tests. The positioning, the pencil, the endpoint and the lattice are carried by OAI26lib (openai/math: Position, Pencil, HermitianSurfaces/Chern, HermitianSpec). Field: algebraic geometry. No author match (OpenAI and the Stacks authors, against CBirkbeck). The lowest rung is Mathlib's finite flat morphisms.

## Not verifiable

- The supplier additions (AlgebraicVectorBundles §4.3, SchemeAndStackFoundations §§4.27–4.28, AlgebraicModuliForArithmeticGeometry §1.11) were read only where this roadmap cites them; each of those folders has a review of its own.
- The unchanged citations of 2.1 and 2.2 (marked "unchanged" in the table) were not reopened this round beyond their resolution by the section check.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `PlaneSheet` and `exists_planeSheet_birational` follow the shape of OAI26lib's `Sheet` (SurfaceDeformation/Sheet.lean) and `Surface.position` (Position.lean). That repository, openai/math, is under Apache-2.0 with the copyright line left blank. Names and binders differ.
