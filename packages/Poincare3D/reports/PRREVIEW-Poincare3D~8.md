# Review of Poincare3D (pull request #6212 at 7da0b3f)

**Verdict:** needs changes

**Summary.** A review of the change against `main`: 6 changed lines since `5fb24ec`. Checked: the two sentences added to 9.5 and its new citation of MinimalSurfaces §6.3b, against that section and against Morgan–Tian, Lemmas 18.10–18.11; the new supplier row; the dependency check (no upward or cyclic edge); the record against the merge base (nothing removed or renumbered); and the elaboration of the unchanged `Suggested.lean` (only `sorry` warnings). One finding needs a change. The least-area theorem of 9.5 is stated for closed manifolds of every dimension, but the definition it now takes from MinimalSurfaces §6.3b covers only targets of dimension at least three, so in the surface case the theorem's conclusion is undefined. There are two small corrections, one of them in untouched text, and no format notes; nothing is left for a human to decide.

## R01 (P2) — The least-area theorem of 9.5 holds for closed manifolds of every dimension, but the definition it now takes from MinimalSurfaces §6.3b exists only for targets of dimension at least three

For a closed surface with nonzero `π₂` (the round `S²`, or `ℝP²`), 9.5 now says that the least area is attained by an object that no section defines. An implementer therefore cannot state 9.5 at the generality its hypotheses give.

9.5 (lines 1069–1072) assumes only that "`π₂(M)` is nonzero and `M` is closed". That is the generality of Morgan–Tian, Lemma 18.10 (p. 424), which takes any compact Riemannian manifold with `π₂ ≠ 0`. Dimension three enters only with the Ricci-flow inequality that follows ("In dimension three along Ricci flow", line 1076). The added sentence defines a branched minimal sphere as "a branched minimal immersion of the Riemann sphere" in the sense of MinimalSurfaces §6.3b. That section's first sentence (MinimalSurfaces README, line 1423) takes `(N,g)` to be "a Riemannian m-manifold, `m ≥ 3`", and its Conventions (line 127) give submanifolds codimension at least one. On the round `S²`, the least area among non-nullhomotopic maps is `4π`, attained by the identity. That map is nonconstant, weakly conformal and harmonic, but its target has `m = 2`, so it is not a branched minimal immersion of §6.3b. On `ℝP²` the least area is attained by the conformal double cover, which is likewise outside §6.3b.

Any of the following would repair it:

- Add a clause to the new sentence: "when `M` is a surface, a nonconstant smooth map of the Riemann sphere satisfying the same three equations". This keeps Lemma 18.10's generality.
- State the theorem for closed `M` of dimension at least three. This covers every use (9.6, Layer 11, and the uniform-time statement of SingularRicciFlows §7.2, all in dimension three), but it narrows the source's statement.
- Let §6.3b admit `m = 2`, which would be a change in the MinimalSurfaces folder.

## C01 — The Downstream consumers paragraph of MinimalSurfaces still says no roadmap on main uses it, although 9.5 now cites its §6.3b

A reader of the supplier cannot see that Poincare3D depends on §6.3b, which matters when §6.3b is renumbered or changed. The MinimalSurfaces README at this head, line 2711, opens its Downstream consumers paragraph with "No roadmap on main consumes this sub-roadmap", while Poincare3D (on main) cites §6.3b in 9.5 (lines 1071 and 1095) and in its supplier table (line 1698). One sentence there would repair it, in the MinimalSurfaces folder: "Poincare3D §9.5 uses §6.3b for its branched minimal spheres."

## C02 — Untouched text: in the Needs line of 9.5 (line 1094), "PDE harmonic-map compactness" names a result the PDE roadmap does not state

An implementer who looks in PDE for compactness of harmonic maps finds nothing. The PDE README has no statement about harmonic maps; the phrase occurs there only in the title of a reference (line 3454). What PDE does supply is the general Sobolev theory: §1.4 (embeddings, A4) and §1.6 (Rellich compactness, A6). From these, 9.5 itself builds the harmonic-map compactness and bubbling ("Build the Sobolev compactness, harmonic replacement, …", lines 1073–1075). The item would read "PDE §§1.4 and 1.6 (Sobolev embeddings, Rellich compactness)". This text is on main and the change does not affect it: it is for a separate pull request.

## Verified sound

**Adversarial table.** The rows cover the passages the diff adds or changes and the statements R01 touches. The headline rows carry forward from the previous review, whose text and `Suggested.lean` are unchanged at this head.

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 9.5 new sentence: branched minimal sphere = §6.3b branched minimal immersion of `ℂP¹` | equator `S² ⊂ S³`; `z ↦ z²` onto equator; `S²×{pt} ⊂ S²×S¹`; round `S²` (dim 2); `ℝP²` | equator: conformal, harmonic, `B = ∅`; `z²`: `B = {0,∞}`, orders 1, 1; slice: `B = ∅`; `S²`: `m = 2` excluded by §6.3b | holds for `dim M ≥ 3`; undefined for surfaces | R01 |
| 9.5 least-area theorem (Lemma 18.10) | `S³`; `S²×S¹`; round `S²`; `ℝP²` (area 2π) | `π₂ = 0`, no competitors; least area `4π` (slice); `4π` by identity; `4π` by double cover | true; surface minimizers lie outside §6.3b | R01 |
| 9.5 inequality `A′ ≤ −4π − (ρ/2)A`, branch terms included | round `S³`, `g(t) = (1−4t)g₀`, `R = 6/(1−4t)`; equator; its double cover `z ↦ z²` | equator: `A = 4π(1−4t)`, `A′ = −16π` = RHS `−16π`; cover: `A′ = −32π` ≤ RHS `−28π`, gap `−4π = −2π·Σk` | true; branch points only help | none |
| Gauss–Bonnet for a branched sphere | `z ↦ z²`, round target | `∫K = 8π = 2π·χ(S²) + 2π·(1+1)` | `−∫K ≤ −4π`, the Check's `−4π` | none |
| Check: round `S²` in `S²×S¹` is nonzero in `π₂` | slice `S²×{pt}` | `π₂(S²×S¹) ≅ π₂(S²) ≅ ℤ`, slice ↦ 1 | true | none |
| Check: `π₂ = 0` gives no competitors | `S³`, `T³` | every sphere map nullhomotopic | true | none |
| `*Needs:*` + supplier row: MinimalSurfaces §6.3b | §6.3b statement and hypotheses | nonconstant smooth `u`, `⟨u_z,u_z⟩ = 0`, `D_z̄ u_z = 0`, `m ≥ 3`; branch set, order `k` | supplies dim ≥ 3 use; consistent with RiemannianGeometry row ("branched sphere … owned here") | R01 |
| `poincare_3d_smooth`, `smoothable_closed_three_manifold`, `poincare_3d_topological`, `…_homotopyEquiv` (two) | as in previous review | unchanged types; `π₁ = ℤ, ℤ/2, I*` excluded; `∅`; `ℝ³`; long plane | carried forward; file byte-identical to merge base | none |

**Supplier citations of the changed section.**

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 9.5 (text and *Needs:*) | MinimalSurfaces §6.3b | yes, MinimalSurfaces README line 1420 at this head (added by this pull request) | yes for `dim M ≥ 3`; no for surfaces (`m ≥ 3` assumed) | R01 |
| 9.5 (*Needs:*) | RiemannianGeometry "area variation" | yes, R5a, R5a.2 (`δVol = ∫div X^⊤ − m⟨H,X^⊥⟩`, line 2514) | yes; metric-time variation is owned in 9.5 | none |
| 9.5 (*Needs:*) | PDE "harmonic-map compactness" | PDE has §§1.4, 1.6 (Sobolev, Rellich); no harmonic-map statement | no, named in prose (untouched) | C02 |
| supplier table, line 1698 | MinimalSurfaces §6.3b | yes, link resolves to `TauCetiRoadmap/RiemannianGeometry/MinimalSurfaces/README.md` | yes | none |

- Downstream use: 9.5 least area as SingularRicciFlows §7.2 consumes it, 4 clauses: closed `M`, `π₂ ≠ 0` → hypothesis; `W₂ > 0` and attainment → 9.5 (Lemma 18.10); branched minimal sphere → MinimalSurfaces §6.3b (dim 3 covered); `A′ ≤ −4π − (R_min/2)A` → 9.5 (Claim 18.12), branch terms from §6.3b's local form `u_z = z^k ψ`.
- Sources checked at their locators: Morgan–Tian (Clay 2007 text), Lemma 18.10 p. 424, its proof pp. 425–426, Lemma 18.11 and Claim 18.12 p. 426, proof of Claim 18.12 with (18.1)–(18.3) p. 427 (mt07 lines 19096–19217). The other sampled targets lie in untouched text and are carried forward from the previous review.
- Cross-roadmap citations resolved at this head: MinimalSurfaces §6.3b and Conventions; RiemannianGeometry R5a and R5a.2; PDE §§1.4, 1.6; SingularRicciFlows lines 799–836 (a consumer of 9.5, in dimension three). RiemannianGeometry line 4177 mentions Poincare3D 8.1 only to say R7.9 does not consume it, so there is no cycle.
- Record against the merge base: 15 layers at both; no heading, item or Lean declaration removed, retitled or added; the diff adds four lines and appends one item to one line.
- Dependency check: `depcheck: 24 roadmaps, 102 edges, 0 problem(s)`. There is no UPWARD or CYCLE line; MinimalSurfaces, RiemannianGeometry, PDE and PseudoholomorphicCurveAnalysis are all on main.
- Elaboration: `lake env lean` on a copy of `Suggested.lean` with `#check @` for all five declarations took 5 s, with four `sorry` warnings only. Each elaborated type equals its README statement; no binder is lost. The pull request changes nothing outside the eight roadmap folders it revises.
- Overlap check: read RicciFlow, SingularRicciFlows, RiemannianGeometry (main and #5417), DiffeomorphismGroupsOfThreeManifolds (#4019), FourManifolds, HomotopySpheres. The objects the change touches are branched minimal spheres and least sphere area. Their owners are MinimalSurfaces §6.3b for branched minimal immersions and Poincare3D 9.5 for least area, which SingularRicciFlows consumes. DiffeomorphismGroupsOfThreeManifolds's least-area tori are a different object. #5417 changes Poincare3D lines 316 and 987 only and merges cleanly with this head.
- Previous review: accepted with no findings, so there was nothing to repair.
- Source independence: changed passages only. Three passages (the two sentences added to 9.5, the added *Needs:* item, the added supplier row) were compared with one source (Morgan–Tian, pp. 424–427). The longest shared run is two words, the standard term "branched immersion". The largest share is Morgan–Tian, 32 of 82 source mentions in the README. The arrangement was not compared, since no layer is added, removed or reordered.
- Research link: the roadmap carries out Perelman's proof of the Poincaré conjecture (2002–03) in Morgan and Tian's account (2007). 9.5 is their Lemmas 18.10–18.11, the π₂ step toward finite extinction, which SingularRicciFlows on main also consumes. This rests on the README's summary and references and on Morgan–Tian Chapter 18.

## Not verifiable

- Nothing the change touches. The paywalled citations of untouched text (Cairns 1940, Morrey 1948, Jost 1985, A. J. S. Hamilton 1976, Hildebrandt 1969, the AMS surveys) are unchanged and are cited by their locators only.

Automatic checks set aside as false positives: the rule against existence-only conclusions, raised on the smooth and topological Poincaré theorems, whose conclusions are Mathlib's own wanted existence statements and admit no canonical map to name; and the rule against `letI` in a signature, raised on the smoothing theorem, where the bound atlas is the existentially quantified one and cannot be an instance binder. All three lie in untouched text.

## Source issues

- **Gap** in mt07 at the proof of Claim 18.12 (inside Lemma 18.11), p. 427: the source applies Gauss–Bonnet to a branched minimal sphere over its immersed part without the branch-point term; it should state that `∫K = 4π + 2π·Σ(orders) ≥ 4π`, which then gives (18.3); affects the proof.
- **Misprint** in mt07 at the proof of Lemma 18.10, p. 425: the limit is called a harmonic map into `M`, where the manifold of the lemma is `X`; it should read `X`; affects nothing.

## For the human reviewers

- none
