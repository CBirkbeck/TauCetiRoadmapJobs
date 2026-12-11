# Review of NeronModelsAndSemistableAbelianVarietiesPartII (pull request #4246 at 82a4d3a)

**Verdict:** accepted

**Summary.** An incremental re-review of the 108 lines changed since `78e9b88`, all in §6.4 and its dependency, supplier-contract and reference lines. Both findings of the previous review are repaired: §6.4 no longer restates the irregularity of a ruled surface, and the Picard-scheme inputs of the non-nef route are now written out as steps with a supplier section or a source locator for each; the new steps were recomputed and compared with Mumford's Steps IV–VI and Kleiman's Theorems 5.4 and 5.11. There is no finding, no small correction and no format note. One locator (Bosch–Lütkebohmert–Raynaud §9.2) could not be read, and the placement question for a human stands.

## Previous findings

- R01 — repaired: the statement reads "For such a ruling, prove `dim_{ℚ_ℓ} H¹_et(S, ℚ_ℓ) = 2g(C)` for every prime `ℓ ≠ char(k)`", and the Check keeps only `b₁ = 2`; K3Surfaces §0.2 and LogCalabiYauPairs §5.3 use only ruledness and `b₁`.
- R02 — repaired: "use the Picard scheme of any proper scheme over a field (AlgebraicModuliForArithmeticGeometryPartII §2.1)"; tangent space by Kleiman, Theorem 5.11; projective `Pic⁰` by Theorem 5.4; `Pic⁰_B` abelian as the image of `Pic⁰_S`.
- C01 — repaired: the description now says the proof of §6.4 "uses EllipticKTheory §6.5 to contract exceptional curves of the first kind and AlgebraicModuliForArithmeticGeometryPartII §2.1 for Picard representability over a field".

## Verified sound

| Statement | Instances | Values computed | Result |
| --- | --- | --- | --- |
| §6.4: `dim H¹_et(S, ℚ_ℓ) = 2g(C)` and its Check | `E × ℙ¹`, characteristic 2, `ℓ` odd; `ℙ¹ × ℙ¹` | Künneth: `2g·1 + 1·0`; gives 2 and 0; a point blowup adds a class in degree 2 only | Pass |
| Route: `\|K+D\| = ∅` passes to `B ≤ D` | `B ≤ D` effective | `H⁰(K+B) ↪ H⁰(K+D)` by multiplying by the section of `D − B`; so 0 | Pass |
| Route: `H¹(𝒪_S) → H¹(𝒪_B)` surjective (Step IV) | `S = E×ℙ¹`: `B` a fibre `ℙ¹`; `B = E×pt`. `ℙ²`: nodal cubic | 1 → 0 onto; 1 → 1 iso, `Pic⁰_B = E`. Nodal cubic: `K+D = 0` effective, hypothesis fails, `Pic⁰ = 𝔾_m` | Pass; Mumford source lines 138–148 |
| Route: `Pic⁰_B` an abelian variety | `B` reducible or nonreduced | Tangent map onto, both groups smooth (`H² = 0`), image open, hence all; image of a proper connected smooth group | Pass |
| Route: smooth components, forest (Step V (i), (iii)) | Connected reduced `B`, `r` components, `m_p` branches at `p` | Kernel dimension `δ − r + 1`; `δ_p ≥ m_p − 1`, `Σ(m_p − 1) ≥ r − 1`, equality iff tree and unibranch points smooth; planar triple point `δ = 3 > 2` | Pass; Mumford source lines 149–161 |
| Route: repeated component (Step V (ii)) | `2L ⊂ ℙ²`; twice a conic; genus 0, 1, ≥ 2 | Units sequence: kernel `H¹(E, 𝒪_E(−E))`; `H¹(ℙ¹, 𝒪(−1)) = 0`; conic: `K+2C = L` effective, `h¹(𝒪(−4)) = 3`; vanishing iff `E² ≤ 1 − g` or genus 1, `E² = 0`, nontrivial normal bundle | Pass; agrees with Mumford source lines 152–171 |
| Route: genus bound (Step VI) | `B = D_red` | `Σ g(Eᵢ) ≤ dim Pic⁰_B ≤ h¹(𝒪_S)`; Mumford: `q + 1` components of genus ≥ 1 contradict it | Pass; source lines 172–193 |
| Route: `Pic⁰_S` abelian, Albanese | `E × ℙ¹`; `ℙ²` | `H²(𝒪_S) = H⁰(ω_S)^∨ = 0`; `Pic⁰` smooth and projective; dimension 1 and 0; `S → (Pic⁰)^∨` is the projection to `E`, a point | Pass; Kleiman Theorems 5.4, 5.11 |

The rows of the previous review for the untouched statements stand as in that review, of `78e9b88`.

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §6.4 | AlgebraicModuliForArithmeticGeometryPartII §2.1 | yes, on `main` | yes | Picard scheme of every proper `k`-scheme, separated, locally of finite type; no reducedness or connectedness assumed |
| §6.4 | JacobianChallenge §D.1 | yes | yes | rigidified Picard functor for proper, geometrically integral `X` with a section; applied to the surface only |
| §6.4 | JacobianChallenge §D.4 | yes | yes | projective geometrically integral: the surface; the divisors now go through the row above |
| §6.4 | JacobianChallenge §§E.3–E.4 | yes | yes | dual of an abelian variety; the abelian variety is now supplied by the route (Kleiman 5.4, smoothness) |
| §6.4 | SchemeAndStackFoundations §3.2 | yes | yes | `deg L > 2g − 2` gives `H¹ = 0`; `deg L ≥ g` gives a section; with §2.20 this is Step V (ii) |
| §6.4 | SchemeAndStackFoundations §§0.6, 0.9, 2.11, 2.16, 2.20, 4.3–4.6, 4.9, 5.9–5.10 | yes | yes | as in the previous review; §4.6 carries deformations of line bundles |
| §6.4 | EllipticKTheory §6.5 | yes | yes | as in the previous review |
| §6.4 | EtaleCohomologyFoundations §§F.4.5, F.5–F.7 | yes | yes | as in the previous review |

- Source locators checked against the text: 4. Kleiman (arXiv:math/0504020v1), Theorem 5.4, p. 37, and Theorem 5.11, p. 42; Mumford, Part I, §1, Key Step IV and Steps V–VI, printed pp. 328–329, and Step VII, pp. 329–330. No target of the seeded sample lies in the changed passages.
- Cross-roadmap citations resolved: 8 rows above, all on `main`; §§1.8, 4.0, 4.1, 4.16 and 6.1 of this README exist, §1.8 being line-bundle patching over a conductor square.
- New supplier: AlgebraicModuliForArithmeticGeometryPartII, on `main`; it names this roadmap once, among its consumers (§2.9 here as a case of its §§4.7–4.10), not as a supplier.
- Dependency check: `depcheck: 28 roadmaps, 131 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `TauCetiRoadmap/NeronModelsAndSemistableAbelianVarietiesPartII/Suggested.lean`: exit 0, five `declaration uses sorry` warnings (lines 43, 53, 67, 83, 95), nothing else; the file is unchanged, so the six signatures stand as last compared.
- Automatic checks: all passed at this head. Changes outside the pull request's four folders: none.
- Record: 7 layers at the merge base, all kept; one section added (§6.4), none removed; two reference entries added (Kleiman; Bosch–Lütkebohmert–Raynaud).
- Overlap facts: seven other open pull requests change this roadmap and all merge cleanly; no cited id dropped, none defined only by an open revision.

Overlap check: read EllipticSurfacesAndUniruledness, SchemeAndStackFoundations, ModularCurves; irregularity of a ruled surface: owner EllipticSurfacesAndUniruledness §§1.3–1.4, no longer stated here; Enriques' ruledness theorem and `b₁` of a ruled surface: owner this roadmap; nothing shared with the other two.

Source independence: changed passages only; 6 passages of §6.4 compared with 2 sources (Mumford Part I, Kleiman), none shared beyond formulas and step names; largest share of the README's locators schroer, as in the earlier reviews; contents not compared, no layer added, removed or reordered; Bosch–Lütkebohmert–Raynaud could not be read.

Research link: the roadmap supplies the genus-one fibration theory and the classification over `F₂` used in Schröer, *There is no Enriques surface over the integers* (arXiv:2004.07025v3); §6.4 is Enriques' ruledness theorem in every characteristic (Mumford 1969; Bombieri–Mumford 1977; Liedtke, Theorem 4.4). Rests on the README's summary and the sources read.

## Not verifiable

- Bosch–Lütkebohmert–Raynaud, *Néron Models*, §9.2, Propositions 9–10 and Corollaries 11–12, pp. 248–250: the book has no legal open copy. Proposition 10 at p. 249 agrees with a citation in another roadmap on `main`, and two cached papers cite 9.2/10 for the torus and 9.2/12 for tree-like configurations; the claim it supports was recomputed independently (table above).

## Source issues

- none

## For the human reviewers

- **Scope.** §6.4 places Enriques' ruledness theorem for arbitrary smooth projective surfaces in a roadmap on genus-one fibrations; `main` has EllipticSurfacesAndUniruledness, which defines ruled surfaces and plurigenera (`README.md` §§1.3–1.5). Which roadmap hosts it is a placement decision.
