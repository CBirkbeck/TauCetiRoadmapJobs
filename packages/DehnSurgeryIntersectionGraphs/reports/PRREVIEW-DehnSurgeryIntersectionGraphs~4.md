# Review of DehnSurgeryIntersectionGraphs (pull request #7224 at 6a29589)
**Verdict:** accepted

**Summary.** Accepted: the folder is unchanged since the review of `5607c94`, and the pull request's title and description, read sentence by sentence against this head, say nothing the head contradicts and leave no change unstated. There is one small correction (the folder's `metadata.toml` does not mark this topology roadmap as core) and one format note carried from the previous review, neither blocking. One point stays with the human reviewers: the Culler–Gordon–Luecke–Shalen paper could not be read.

## C01 — `metadata.toml` does not mark the roadmap as core

`TauCetiRoadmap/DehnSurgeryIntersectionGraphs/metadata.toml` holds the single line `topic = "math.GT"`. The roadmap is three-dimensional topology, a core area by the repository README's section "Filing a roadmap", and its suppliers GeometricTopology, GraphManifolds and CerfTheory each carry `core = true` after the same topic on main. Without the key, workers that choose among the core roadmaps pass this one over. Add the line `core = true` after the topic.

## N01 — In the first Check of §3.5, "a great `1`-web" reads as a `k`-web of §3.4 with `k = 1`

The Check (line 552) means a great `x`-web for the label `x = 1`; §3.4 writes `k`-web with a number in the same place. Both readings are true of this graph; "a great `x`-web for the label `x = 1`" would remove the ambiguity. Unchanged since the previous review.

## Previous findings

- The previous report had no finding (R) and no small correction (C).
- N01 — not repaired: line 552 still reads "a great `1`-web"; written again above as N01.

## Verified sound

| statement | instances tried | values computed (each side) | result | change |
|---|---|---|---|---|
| 6.4 annulus lemma (the description's `p = 2` sentence) | `T(2, 3)` cabling annulus; decomposing annulus of `K₁ # K₂`; `Δ = 1` and `Δ ≥ 2` in the group step | slope `6/1` against `1/0`: `|6·0 − 1·1| = 1`; meridional slope: `Δ = 0`, excluded by `γ ≠ μ_K`; `⟨x, y | x^w = y^Δ⟩ → ℤ/w * ℤ/Δ`, nonabelian for `w, Δ ≥ 2`, `ℤ` for `Δ = 1` | holds; inputs are GeometricTopology §§4.11, 5.4, 8.1, 8.4, as the description says | none |
| Lean 6.4 `exists_int_slopeEquiv_of_not_isSphereBoundsBall` against "integrality does not depend on the framing" | longitude changed by `k` meridians; unknot, slope `0` | value `p/q ↦ (p + kq)/q`: integer iff `q = ±1` on both sides; unknot excluded by `hK` (its `0`-filling `S¹ × S²` is reducible and integral anyway) | holds; statement unchanged | none |
| Lean deductions the description names (`kronheimerMrowkaPropertyPTheorem`, `property_P`, `gordon_luecke_theorem`) | elaborated | three proofs with no `sorry`, from `not_simplyConnectedSpace_of_dehnFilling` and `isEmpty_homeomorph_sphere_of_dehnFilling`; the file's 6 `sorry` warnings are the six theorems the description lists | as described | none |

The rows for untouched statements stand as in the previous review, of `5607c94`.

- The diff of the folder since `5607c94` is empty, so no section's citations changed and the table of supplier citations of the previous report stands unchanged (19 rows, re-resolved there).
- Description against the head, 5 paragraphs: headline list (§§6.2–6.5), route (Layers 1–5), annulus lemma (§6.4 and its *Needs:* line), preferred framing (*Conventions*, `TauCeti.IsSolidTorusNeighborhood.preferredFramedBoundaryTorus`), taming lemma (§6.1, GeometricTopology §§2.1, 11.2, 11.2.1), the five roadmap suppliers with the sections named (`### From …` subsections: GraphManifolds §§1.4 and 3.2, Poincare3D §15.1), the three files of the folder, the stated and not-statable headlines of the module docstring: each agrees.
- Description against the GeometricTopology change (76 README lines, 18 docstring lines): attributions in §§5.3, 8.1 and 8.5.2, the complement-to-exterior passage and product theorem in 8.1, the *Downstream consumers* entry, the Kirby–Siebenmann bullet naming TopologicalManifolds §§1.2, 1.3, 1.5, 2.2 and 5.2, no heading removed or renumbered and no Lean declaration changed: each agrees. GeometricTopologyPartII at its open head already cites this roadmap (§4.3 and the proofs of the filling theorem and Property P), as the last sentence announces.
- Automatic checks: all passed. Dependency check: `depcheck: 52 roadmaps, 178 edges, 0 problem(s)`. Section check: `sections: 0 finding(s)`. No change outside the two folders of the pull request.
- Elaboration of `Suggested.lean`: 6 `sorry` warnings, no errors.
- Library and roadmap files opened: `metadata.toml` of GeometricTopology, GraphManifolds and CerfTheory on main (each `topic = "math.GT"`, `core = true`).
- Overlap check: read GeometricTopologyPartII (open), GeometricTopology (main, this head, and the open revisions listed for it), GraphManifolds and SurfacesInFourManifolds; nothing shared beyond what the previous review recorded: the proofs of the Gordon–Luecke filling theorem and of Property P are owned here, cable spaces and fillings of a general `M` by GraphManifolds §§3.2 and 1.4, the product theorem for tori in `T² × I` by GeometricTopology §8.1.

Source independence: changed passages only; the folder has no changed passage, so 0 passages were compared this round. Largest share: Gordon97, about 35 of about 95 source citations; Culler–Gordon–Luecke–Shalen has 20 and could not be read. The diff adds, removes and reorders no layer, so the arrangement was not compared again.

Research link: Layers 3–6 carry out the intersection-graph method of Culler–Gordon–Luecke–Shalen (1987) and Gordon–Luecke (1987, 1989, 1996), which proves the knot complement theorem; Kronheimer–Mrowka (2004, p. 296) record that Property P follows from it with the Poincaré conjecture. Rests on the README's summary, Gordon97 §6 and KM04 p. 296.

Scope: mainstream mathematics — Gordon–Luecke, J. Amer. Math. Soc. 2 (1989) and Kronheimer–Mrowka, Geom. Topol. 8 (2004), venues read from the papers' headers; Culler–Gordon–Luecke–Shalen (Ann. of Math. 125, 1987), Gordon–Luecke (Math. Proc. Cambridge 102, 1987) and Parry (Proc. AMS 110, 1990) through Gordon's bibliography. No source is by the pull request's author.

## Not verifiable

- Gordon–Luecke, Topology 35 (1996), §2; Waldhausen (1968), Proposition 3.1; Culler–Gordon–Luecke–Shalen, Ann. of Math. 125 (1987): paywalled, as in the previous review. No passage citing them changed.

## Source issues

- none

## For the human reviewers

- Not tested: Culler–Gordon–Luecke–Shalen (Ann. of Math. 1987) carries 20 of about 95 source citations, the second largest share. No legal copy was found, so neither the wording nor the arrangement of §§3.1, 3.2 and 4.3 was compared with it.
