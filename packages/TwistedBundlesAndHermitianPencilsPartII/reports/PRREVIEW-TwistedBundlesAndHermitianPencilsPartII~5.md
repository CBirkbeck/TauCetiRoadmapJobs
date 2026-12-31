# Review of TwistedBundlesAndHermitianPencilsPartII (pull request #7915 at d15c48c)
**Verdict:** accepted

**Summary.** Accepted: the one finding of the previous review is repaired, and the repair introduced no new problem. The *Needs:* lines of 2.1 and 2.2 and Layer 2's Dependencies now cite the supplier additions under the numbers they carry at this head (SchemeAndStackFoundations §§4.27 and 4.28, AlgebraicModuliForArithmeticGeometry §1.11), and each cited section states what the route uses. One small correction and one format note remain, neither blocking; one licence question is left for the human reviewers.

## C01 — Two other open pull requests add the same two ids to SchemeAndStackFoundations

This pull request adds SchemeAndStackFoundations §4.27 and §4.28. §4.27 is also added by #9840 (CrystalsAndSyntomicWindows) and #9941 (AbelianDualityAndLiftingPartII), and §4.28 by #9941, each on another subject. The second to merge renumbers its addition and its citations; for this roadmap those are the *Needs:* lines of 2.1 and 2.2, Layer 2's Dependencies, the routes of 2.1 and 2.2(f), the Conventions, the Scope and the supplier contracts (eleven lines of the README). The description now names both pull requests and says this correctly; nothing is asked of the text before a merge.

## N01 — In the added AlgebraicVectorBundles §4.3, the *Needs:* line still has no blank line before it

In `TauCetiRoadmap/AlgebraicVectorBundles/README.md` the *Needs:* line follows the last line of the route for (c) directly ("… `ν` is an isomorphism over that neighbourhood."), so it renders inside that paragraph. A blank line before it, inside the new unit, fixes this.

## Previous findings

- R01 — repaired: 2.1 now reads "*Needs:* SchemeAndStackFoundations §§0.3, 4.11, 4.27 and 5.9; StableReduction §4.1; AlgebraicModuliForArithmeticGeometry §§1.4 and 1.11"; 2.2 "§§4.13 and 4.28"; the Dependencies "§§1.4 and 1.11".
- C01 (shared ids; the description named the wrong pull requests) — repaired in the description, which names #9840 and #9941; the shared ids remain until a merge and are recorded again as C01.
- N01 — not repaired: written again as N01.
- N02 — repaired: the docstring of `exists_frobenius_factorization` is headed "README 4.1(f), the hypersurface form of 4.1(d)", the README's title for 4.1(f).

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| 2.1(a), citation of SchemeAndStackFoundations §4.27 | 𝔸²_k, origin, H = 𝒪, t = (x, y); ℙ² at a point, H = 𝒪(1) | X′ = {x·T_1 = y·T_0}, 𝒪(1) ↦ 𝒪(−E); twisted case 𝒪(1) ↦ b^*𝒪(1) ⊗ 𝒪(−E), as the route's p^*f^*H ⊗ E^(−1) | cited section states what is used | none |
| 2.1(a)–(b), citation of AlgebraicModuliForArithmeticGeometry §1.11 | blow-up p of ℙ²_k at a point, L = p^*𝒪(1) ⊗ 𝒪(−E), N = 𝒪(1), n = 1 | L·L = 1 − 1 = 0 (not very ample over k); (L ⊗ p^*N)² = 4 − 1 = 3 > 0; A′ of the route is L^n ⊗ p^*A, the section's two clauses | cited section states what is used | none |
| 2.1(b), square after one step | E·E = −1, E·p^*K = 0, n = 0, 1, 2 | (p^*K − nE)² = K·K − n²: K·K, K·K − 1, K·K − 4; README: K·K − n² | holds | none |
| 2.2(f), citation of SchemeAndStackFoundations §4.28 | ℙ²_k, 𝒪(2), s = xy; ℙ² ⊔ ℙ²; a curve with a degree-2 section | connected pair of lines; two disjoint lines (X not connected); two points (depth 1). Route supplies connected, proper, ample p^*H, depth ≥ 2 | §4.28(a) hypotheses all supplied | none |
| 4.1(f), the docstring's heading and statement | q = 2 (p = 2), q = 3; d = 0 | c^q + c = −1: q = 2, c² + c + 1 = 0, c ∈ 𝔽_4; q = 3, c = 1 + i ∈ 𝔽_9: (1 − i) + (1 + i) + 1 = 0; F_0 = 1 − 1 + 1 − 1 = 0 | heading now matches README 4.1(f); statement unchanged | none |

The rows for untouched statements stand as in the previous review, of `f0368bc`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 2.1 | SchemeAndStackFoundations §§0.3, 4.11 and 5.9 | main | yes | headings present: Proj and relative Proj; modifications; the intersection pairing on surfaces |
| 2.1 | SchemeAndStackFoundations §4.27 | added by this pull request | yes | closed immersion X′ → ℙ^n_X with 𝒪(1) ↦ b^*H ⊗ 𝒪(−E); smoothness of a point blow-up |
| 2.1 | StableReduction §4.1 | main | yes | blow-ups as projective morphisms |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.4 | main | yes | relative very ampleness |
| 2.1 | AlgebraicModuliForArithmeticGeometry §1.11 | added by this pull request | yes | L^n very ample relative to f; L ⊗ f^*N relative to g∘f |
| 2.1 | CyclotomicClassGroupsAndStickelberger §4.3 | main | yes | numerical intersections; as the earlier reviews recorded |
| 2.1 | NeronModelsAndSemistableAbelianVarietiesPartII §4.0 | main | yes | blow-up numbers; as the earlier reviews recorded |
| 2.2 | SchemeAndStackFoundations §4.13 | main | yes | Bertini, Serre's criterion |
| 2.2 | SchemeAndStackFoundations §4.28 | added by this pull request | yes | (a): connected proper X, ample L, regular section, depth ≥ 2 at closed points ⇒ Z(s) connected |
| 2.2 | ModularCurves §0.9 | main | yes | as the earlier reviews recorded |
| 2.2 | StableReduction §2.5 | main | yes | as the earlier reviews recorded |
| 2.2 | CyclotomicClassGroupsAndStickelberger §4.3 | main | yes | as the earlier reviews recorded |

- Changed passages: four lines of the README (the *Needs:* lines of 2.1 and 2.2, one clause of Layer 2's Dependencies) and three docstring lines of `Suggested.lean`; every occurrence of the five ids in the README was read again (17 lines), none stale.
- Cross-roadmap citations resolved at this head: SchemeAndStackFoundations §§4.27 and 4.28 and AlgebraicModuliForArithmeticGeometry §1.11 by statement; §§0.3, 4.11, 4.13, 5.9, StableReduction §§2.5 and 4.1, AlgebraicModuliForArithmeticGeometry §1.4, CyclotomicClassGroupsAndStickelberger §4.3, NeronModelsAndSemistableAbelianVarietiesPartII §4.0 and ModularCurves §0.9 by heading.
- The description against the head: the numbering paragraph (§1.11, §§4.27–4.28; #9840 and #9941) agrees with the supplier folders and with the other heads' additions; outside the folder the diff against main changes only the three supplier READMEs; no sentence is contradicted.
- Automatic checks: all passed at this head. Re-run here: "depcheck: 164 roadmaps, 1140 edges, 0 problem(s)"; "sections: 0 finding(s)". No supplier gap.
- Elaboration: `lake env lean` on `Suggested.lean` gives four warnings, each "declaration uses `sorry`", and nothing else. The diff changes no signature (docstring only).
- Filed text: one paragraph compared (the supplier citations, which name the suppliers and not these section numbers; board issue 40708); departures: none.
- Fingerprints: no unit of the folder changes fingerprint against main; the roadmap is new. `metadata.toml`: math.AG, `core = true`.

Overlap check: read TwistedBundlesAndHermitianPencils, RankGapsOnThickCrosses, TwistedBundlesAndHermitianPencilsPartIII as the earlier reviews did; nothing shared, and the change adds no object. Shared new ids in one supplier: C01.

Source independence: changed passages only — 1 passage compared with 1 source (the reworded docstring heading against OAI26lib; a six-word title of the roadmap's own), none shared; the arrangement was not compared again (no layer added, removed or reordered). Largest share as before: OAI26lib, about 58 of 72 locators.

Research link: the roadmap supplies the surface geometry (positioning, pencil, Fermat endpoint with H²(𝔾_m)[n] = 0) for the deformation argument toward the Tate conjecture for divisors over finite fields in OAI26TCD (OpenAI, 2026), §8 and Theorem 3.11; the endpoint makes explicit Shioda's 1974 unirationality of Fermat surfaces of degree p^ν + 1. Rests on the README and OAI26TCD §8.

Scope: in scope by a maintainers' decision — Decision 1 ("Roadmaps whose headline targets and central notions are carried by … the OpenAI mathematics collection") meets the published-mathematics, personal-mathematics and importance tests. The positioning, the pencil, the endpoint and the lattice are carried by OAI26lib (openai/math: Position, Pencil, HermitianSurfaces/Chern, HermitianSpec). Field: algebraic geometry. No author match (OpenAI and the Stacks authors, against CBirkbeck). The lowest rung is Mathlib's finite flat morphisms.

## Not verifiable

- The supplier additions (AlgebraicVectorBundles §4.3, SchemeAndStackFoundations §§4.27–4.28, AlgebraicModuliForArithmeticGeometry §1.11) were read only where this roadmap cites them; each of those folders has a review of its own.
- The unchanged citations of 2.1 and 2.2 (marked "as the earlier reviews recorded") were checked this round by heading and by the section check only.

## Source issues

- none

## For the human reviewers

- Licence: `Suggested.lean`'s `PlaneSheet` and `exists_planeSheet_birational` follow the shape of OAI26lib's `Sheet` (SurfaceDeformation/Sheet.lean) and `Surface.position` (Position.lean). That repository, openai/math, is under Apache-2.0 with the copyright line left blank. Names and binders differ.
