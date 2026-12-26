# Review of RiemannianGeometry (pull request #9035 at e8a1c23)
**Verdict:** accepted

**Summary.** An incremental re-review of 4 changed lines since `b358030`: the closing clause of the cone Check of §1.4 now says that the closure of the holonomy group fixes the same tensors, which is true and repairs the previous small correction. No finding; the pull request's title and description agree with this head for this folder. Accepted, with two format notes carried from the previous review, neither blocking; for the human reviewers there is only the untested largest-share source, which the added section does not cite.

## N01 — The new section's Tau Ceti input and its consumer are not in the roadmap's lists

§1.4's *Needs:* line names Tau Ceti `TauCeti.OrthonormalFrameBundle`, which `### From Tau Ceti` does not list, and `## Downstream consumers` does not name RicciFlatManifoldsAndSpecialHolonomyDictionary, which uses §1.4 in its §§6.1 and 6.2. One line in each list would keep the record complete.

## N02 — Untouched text: `TauCetiRoadmap/RiemannianGeometry/README.md`, R4.10, R5a.4, R5a.5 and R5d cite no source

Carried from the earlier reviews and outside this change: these four sections carry no locator into the literature. A locator for the standard notions would let a reader compare generality and conventions with a text. This is for a separate pull request.

## Previous findings

The previous report (at `b358030`) had no finding; its other remarks are accounted for here.

- C01 — repaired: "so the holonomy group need not be closed; its closure fixes the same tensors, since `O(T_x M)` acts continuously on each tensor space." The repair introduces no new problem.
- N01 — not repaired: `### From Tau Ceti` and `## Downstream consumers` are unchanged; carried as N01.
- N02 — not repaired, untouched text: carried as N02.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result |
|---|---|---|---|
| Cone Check, new clause: closure of `Hol_x` fixes the same tensors | cone with irrational β: group ⟨R_(2πβ)⟩ against its closure SO(2); vectors, 2-forms, trace-free symmetric 2-tensors | vectors: R_α v = v iff α ∈ 2πℤ, so 0 only, both sides; 2-forms: det = 1, all fixed, both; trace-free symmetric: turned by 2α, fixed iff 2β ∈ ℤ, so 0 only, both | true |
| Same clause, general reason | G ⊂ O(V), tensor t; β = 1/2 as a closed control | stabiliser of t is closed (continuous polynomial action), so it contains G iff it contains the closure; β = 1/2: {±1} closed, fixes v⊗v and not v | true; reason stated is the right one |
| Cone Check, first clauses (unchanged, cited by the new clause) | frame `e_r`, `e_θ = r⁻¹∂_θ`; β = 1 and irrational | `∇_(∂θ) e_r = e_θ`, `∇_(∂θ) e_θ = −e_r`: rotation through 2πβ up to sign; β = 1 identity; irrational: `kβ ∉ ℤ` for k ≠ 0, infinite cyclic, dense | true |
| §1.4 holonomy principle (which the Check illustrates) | cone, irrational β | fixed tensors of type (1,0): 0, so no parallel vector field; area form fixed, parallel; consistent with the principle for the group and for its closure | consistent |

The rows for the untouched statements stand as in the previous review, of `b358030`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.4 | SmoothBundlesConnections B3.3 | yes (`### B3.3 Induced connections on associated bundles`) | yes, as read in the previous review | SmoothBundlesConnections unchanged since `b358030` |
| 1.4 | SmoothBundlesConnections B5.0 | yes (`### B5.0 Horizontal lifts and the group equation`) | yes, as read in the previous review | unchanged |
| 1.4 | SmoothBundlesConnections B5.2 | yes (`### B5.2 Holonomy and flat connections`) | yes; closedness of the holonomy group is not asserted there | agrees with the changed Check |

- Change since `b358030`: 2 lines replaced in `TauCetiRoadmap/RiemannianGeometry/README.md` (the last clause of the third Check of §1.4); no section, target, source or *Needs:* line added or changed. `Suggested.lean` and `metadata.toml` (`core = true`) unchanged. Against the merge base the folder still changes by 55 inserted lines and nothing removed; no layer or item removed or retitled; no fingerprint of this folder changes.
- Consumers of the changed passage: RicciFlatManifoldsAndSpecialHolonomyDictionary cites RiemannianGeometry §1.4 in seven places (its §§6.1, 6.2, their Dependencies and its supplier lists), each for the holonomy group, naturality, scaling or the holonomy principle; none relies on the reworded clause.
- The pull request's text against this head: the title names the roadmap the pull request adds; the description lists `TauCetiRoadmap/RiemannianGeometry` among the supplier additions as a new section at the end of a layer with nothing else changed in the folder, which is what the diff against the base shows (§1.4 at the end of Layer 1, 55 insertions, 0 deletions, no Lean declaration touched). No sentence is contradicted by this folder at this head.
- Changes outside the pull request's own folders: none.
- Dependency check: `depcheck: 168 roadmaps, 953 edges, 0 problem(s)`. Section check: `sections: 0 finding(s) against 211529247972 (CYCLE, UNRESOLVED and HELD block)`.
- Automatic checks: all passed, none set aside, no supplier gap. Elaboration of `TauCetiRoadmap/RiemannianGeometry/Suggested.lean`: 30 `sorry` warnings and nothing else.
- Source locators: the changed clause cites none; the seeded sample (1.1–1.3, 2.1–2.3) lies in untouched text and 1.4 cites no source, so no locator was opened this round.
- Filed text: none found.

Overlap check: read RiemannianManifoldsWithConvexBoundary, RicciFlow (main), MinimalSurfaces and SemiRiemannianFoundations (open), as in the previous review; nothing shared. The change adds no object. Another open pull request also changes this folder; the two merge cleanly and it adds no id here.

Source independence: changed passages only; 1 passage (the reworded clause) compared with 1 source (nicolaescu-lectures, the nearest cached text, searched for its wording), none shared; largest share of the README's locators milnor-morse-theory (uncertified, text not read); no layer added, removed or reordered, so contents not compared.

Research link: §1.4's holonomy principle is the step by which holonomy in G₂ is identified with torsion-free G₂-structures, as RicciFlatManifoldsAndSpecialHolonomyDictionary §6.1 uses it; the roadmap's own headlines include Taimanov's three-geodesics theorem (1992) and the Bochner vanishing that Petersen–Wink (2019) extend. Rests on the READMEs and their source lists.

Scope: mainstream mathematics — graduate Riemannian geometry (math.DG). The added §1.4 is the classical theory of holonomy groups (Kobayashi–Nomizu I, Interscience 1963, Ch. II §4, cited so by SmoothBundlesConnections), used by Corti–Haskins–Nordström–Pacini (Duke Math. J. 164, 2015). Venues are as the reference lists record them, not re-opened.

## Filed text

Filed text: none found.

## Not verifiable

- No textbook statement of the holonomy principle was opened: §1.4 cites none and the cached sources state none; the changed clause was checked by computation.
- milnor-morse-theory, oneill-submersion, lee-irm, fulton-harris: settled as uncertified, text not read; cited only in passages this change does not touch.

## Source issues

- none

## For the human reviewers

- **Not tested.** milnor-morse-theory has the largest share of the README's locators and is uncertified (text not read). The section this pull request adds cites it nowhere, so neither wording nor arrangement was compared against it.
