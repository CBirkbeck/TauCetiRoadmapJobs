# Review of KnottedSurfaceMovies (pull request #3921 at d5991d8)

**Verdict:** accepted

**Summary.** Accepted: no finding. The change since `b953289` settles the main correction of the previous review: a planar-isotopy letter of 4.1 is now the path of diagrams induced by a path of diffeomorphisms, the homotopy relation fixes the endpoint diffeomorphisms, and the Check of 4.5 computes the two-circle example correctly (`τ = σ² ≠ 1` in `B₂`); Convention 5 now smooths the corners of `F × I`. The title and description agree with this head. Three small corrections and two format notes of the previous review are unchanged in the text and are written again, none blocking. Roseman 1998 and Smale 1959 still could not be read legally, which is left to the human reviewers.

## C01 — SurfacesInFourManifolds §§1.2 and 5.1–5.2 are cited for cornered and unoriented cases that they do not state

Convention 4 (lines 88–91) takes equivalence of tangle cobordisms from SurfacesInFourManifolds §5.1, and the *Needs:* line of 1.2 lists §§1.1–1.3 and 5.1–5.2. At that roadmap's head, §§1.2 and 5.1–5.2 are stated for `S` over `𝓡∂ (k + 1)` in `W` over `𝓡∂ (n + 1)`, half-space models without corners, and "equivalent rel boundary" is defined for oriented neat submanifolds, preserving orientations; its scope section says that surfaces with tangle boundary in pieces with corners are not treated there. For `∂M ≠ ∅` the product `M × [0, 1]` is a cornered triad (CerfTheory §1.3), and the default setting here is unoriented. The route of 2.3 already says this for §7.1 ("for `∂M ≠ ∅` its route applies unchanged"). The same sentence is missing in 1.2: neat embeddings in the cornered product, equivalence without orientations and isotopy extension rel `∂W` for `∂M ≠ ∅` are this roadmap's own targets, by the supplier's routes applied away from the fixed boundary germ.

## C02 — Gluing along a proper subsurface or an arc gives a manifold with corners, which Conventions 1 and 5 do not admit

In 1.3 `M = M₁ ∪_S M₂` is glued along compact subsurfaces `S_i ⊂ ∂M_i`, and in 4.4 `F = F₁ ∪ F₂` along arcs of the boundaries, both by GeometricTopology §1.3. That section's face gluing "produces corners along `∂A`", and its Check says that two discs glued along a proper arc give a disc with corners at the two ends of the arc. Conventions 1 and 5 take `M` and `F` smooth with boundary and a fixed collar, so the glued `M` or `F` is not yet an object the later layers accept (the annular closure of 4.4 is such a case). Convention 5 now smooths the corners `∂F × {0, 1}` of `F × I`; the same sentence is wanted for the corners that gluing creates. Say in 1.3 that the corners along `∂S` are straightened, by a straightening fixed near `E`, and that the result is independent of it up to a diffeomorphism isotopic to the identity; or restrict to `S` a union of boundary components where that suffices (the planar insertions of the canopolis are of this kind).

## C03 — The first specialization of 4.5 identifies cobordisms "supported over that disc" without bounding the depth

In 4.5 (the bullet on links in `ℝ³`, lines 541–547) inclusion is said to identify the oriented cobordisms of `Cob(F × I, ∅)` with those in `ℝ³ × [0, 1]` supported over the disc `F`. The image of `F × I` in `ℝ² × ℝ` has depth in `[0, 1]` only: an unknot over the disc at depth `5` lies over `F` and is not in `F × I`, and the radial shrinking invoked acts on the plane coordinates. Say "contained in the interior of `F × J` for a compact interval `J`", with the depth rescaled to `I`, or let the shrinking act on depth as well.

## N01 — The canopolis of 4.4 is not tied to the roadmap that defines the notion

Section 4.4 says the categories of tangle cobordisms "form a canopolis" and cites only Bar-Natan §8.2. Foams §7.1, on main, defines the reusable canopolis structure; naming it in 4.4 and its *Needs:* line tells an implementer which structure the instance is of.

## N02 — A garbled phrase in 4.5

The bullet on links in thickened surfaces reads "the movie theorem for oriented for link cobordisms"; one "for" is superfluous.

## Previous findings

The previous report (of `b953289`) had no finding (no R-numbered remark). Its small corrections and format notes at this head:

- C01 (planar-isotopy letters and whose endpoints are fixed) — repaired: "A planar-isotopy letter is the path of diagrams `φ_s(D)` … two such paths with the same action on `D` give the same letter"; "homotopy of the inducing paths `φ_s` relative to their endpoint diffeomorphisms"; the Check of 4.5 says "the same endpoint diffeomorphisms".
- C02 (SurfacesInFourManifolds cited for cornered and unoriented cases) — not repaired: 1.2 and Convention 4 are unchanged; written again as C01.
- C03 (gluing produces corners) — not repaired: 1.3 and 4.4 are unchanged (the new sentence of Convention 5 smooths the corners of `F × I`, not those of a glued `F` or `M`); written again as C02.
- C04 (depth in the first specialization of 4.5) — not repaired: "supported over that disc" is unchanged; written again as C03.
- N01, N02 — not repaired: unchanged; written again.

## Verified sound

| Statement | Instances tried | Values computed (README side / computed side) | Result |
|---|---|---|---|
| Convention 5, corners of `F × I` | `F = D²`; `F` closed; `E ⊂ ∂F × (0, 1)` | corner circles `∂D² × {0, 1}`, smoothed off `E`, gives `B³` / `E` at positive distance from the corners; closed `F`: no corner, clause vacuous | sound |
| 4.1 planar-isotopy letter | round circle `D`, tapered rotation `φ_s` by `2πs` | same letter as the constant path / `φ_s(D) = D` for all `s`, same action as `id`; the earlier counterexample is gone | sound (repaired) |
| 4.1 homotopy relation | paths `φ`, `ψ` from `id` with equal action on `D` | invariant of a letter under both identifications / `ψ_1 ∈ φ_1 · Stab(D)₀`, so the coset `φ_1 · Stab(D)₀` is kept | sound |
| 4.2 Check (translations of `T²`) | loop of translations along `γ` | "induced by a closed path of diffeomorphisms" / `φ_1 = id` after tapering, class `(1, 0) ≠ 0` in `π₁ Diff₀(T²) = ℤ²` | sound |
| 4.5 Check, disc | `Diff(D²)` fixing the collar | reduces to equality of endpoint diffeomorphisms / contractible group: paths with equal ends homotopic rel ends | sound (Smale not read) |
| 4.5 Check, two circles | `D` two unnested circles; revolution once | `π₀ Stab(D) = B₂ ≅ ℤ`, `τ = σ² ≠ 1` / pairs of unparametrized circles ≃ unordered 2-point configurations of `ℝ²`, `π₁ = ℤ`; twists about each single circle trivial in `Stab(D)` | sound |
| 4.5 Check, realizations equivalent | the same loop in `D² × I` | null-homotopic / with one circle at larger depth the loop contracts; in `ℝ³` `σ² = 1` in `π₁ = ℤ/2` of unordered pairs | sound |
| 1.2 citation of the supplier | SurfacesInFourManifolds §§1.2, 5.1 at 0243e35 | cited for cornered, unoriented `W` / stated over `𝓡∂`, "two oriented neat submanifolds" | C01 |
| 1.3, 4.4 gluing | two discs glued along a proper arc | README: glued `F` / GeometricTopology §1.3: corners at the two ends of the arc | C02 |
| 4.5 links in `ℝ³` | unknot over the disc at depth `5` | README: in the image of inclusion / not in `F × [0, 1]` | C03 |

The rows of the previous review for untouched statements stand as in that review, of `b953289`.

- Source locators checked against the text: 0 new; the changed passages cite one source, Smale 1959, Theorem B, whose text could not be read (below).
- Library declarations opened at the pin: none new; the change touches no Lean statement.
- Cross-roadmap citations resolved in the changed passages and the carried remarks: 7, all present (GeometricTopology §§1.3, 1.7 and KhovanovHomology §§7.5, 8.1 and Foams §7.1 on main; SurfacesInFourManifolds §§1.2, 5.1 at 0243e35); the README's own §4.5, §4.1, §4.2 references in the new text resolve.
- Dependency check: `depcheck: 36 roadmaps, 161 edges, 0 problem(s)`. No change outside the folder.
- Automatic checks: all passed. Elaboration of `Suggested.lean`: no error and no warning (three definitions, no `sorry`, no theorem to probe); signatures `MorseEvent : Type`, `MorseEvent.index : MorseEvent → ℕ`, `morseEulerCount : List MorseEvent → ℤ` agree with 2.2.
- Title and description read against this head: the title ("add the … roadmap") is right, the roadmap is new; each sentence of the summary block and of the prose holds at this head (relations of 2.4, "planar-isotopy relations up to homotopy of paths of diffeomorphisms of `F`", the four specializations, the suppliers and the two consumers named); the change since `b953289` alters nothing they describe.

Overlap check: no layer or ownership changed since the previous review; read GlNLinkHomologyFunctoriality, AnnularKhovanovHomology, SurfacesInFourManifolds, KhovanovHomology, CerfTheory, DiagrammaticCoherence as there; SurfacesInFourManifolds at its present head still leaves Morse movies of tangle cobordisms in `M × [0, 1]` downstream; nothing shared.

Source independence: changed passages only: 4 passages (Convention 5, the letter of 4.1, the relation of 4.1, the Check of 4.5), the only source they cite is Smale 1959, which could not be read; the wording is the roadmap's own computation and nothing was found shared; largest share Bar-Natan 2005, 6 of about 38 locators, contents independent as in the previous review (no layer added, removed or reordered). Roseman 1998, Smale 1959 and the two Carter–Saito texts could not be read.

Research link: Layers 2–4 are the movie presentation and completeness theorems (Carter–Saito 1993; Roseman 1998) that Jacobsson (2004) and Bar-Natan (2005) use for functoriality of Khovanov homology, Ehrig–Tubbenhauer–Wedrich (2018) for colored link homologies, Queffelec–Wedrich (2021) in thickened surfaces, Hughes–Kim–Miller (2020) for surfaces in 4-manifolds; rests on the README's references and the texts read.

## Not verifiable

- Smale 1959, Theorem B (Check of 4.5): the DOI's landing page at the publisher refuses access; no legal copy found.
- Roseman 1998, Theorem 1 and §§1–2 (4.2, 4.3): the DOI resolves to a host in no licence class (as in the previous review; not in a changed passage).
- Carter–Saito 1993; Carter–Saito, *Knotted surfaces and their diagrams*; Carter–Rieger–Saito 1997; Swenton 2001; Kearton–Kurlin 2008: not readable, as in the previous review; not in a changed passage.

## Source issues

- none

## For the human reviewers

- Licence: Roseman 1998 (Banach Center Publ. 42) resolves to a host the sources service does not classify, and Smale 1959 to a page that refuses access; their locators (README §§4.2–4.3, Check of 4.5, References) were not checked against the text.
