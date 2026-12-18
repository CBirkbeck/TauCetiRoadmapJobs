# Review of GeometricTopology (pull request #7224 at f9f2f93)
**Verdict:** needs changes

**Summary.** A review of the change against `main`: 31 changed lines since `f50dae0`. Checked: the rewritten passages of the overview, Layers 5.3 and 8.1 and *Scope and ownership*, every citation they make of DehnSurgeryIntersectionGraphs §§6.2 and 6.5 at this head, GeometricTopology, Part II at its open head, and Gordon–Luecke (1989) and Kronheimer–Mrowka (2004) at the cited pages. There is one finding. Layer 8.1 now says it deduces `gordon_luecke` from the filling theorem itself, but that theorem assumes a homeomorphism of the open complements, and the deduction it points to starts from a homeomorphism of the compact exteriors. Nothing owns the step from one to the other. There are also three small corrections and two format notes, none blocking, and nothing for a human to decide.

## R01 (P2) — Layer 8.1 now deduces `gordon_luecke` itself, but no layer, supplier or library takes a homeomorphism of open complements to one of compact exteriors, which is where the deduction starts

On `main`, the whole proof of `gordon_luecke` belonged to GeometricTopology, Part II. This change brings that proof into Layer 8.1, which now says "the third is deduced below from the Gordon–Luecke filling theorem, whose proof is DehnSurgeryIntersectionGraphs §6.2" (line 8364). It also drops the theorem from Part II's list in *Scope and ownership*. At its open head, Part II now cites "GeometricTopology 8.1, deduced there" for the complement form. So one step of that deduction now has no owner.

The gap is between the hypothesis and the starting point:
- **The hypothesis.** `gordon_luecke` in `Suggested.lean` assumes `Nonempty (((range K)ᶜ : Set S³) ≃ₜ (range J)ᶜ)`, for arbitrary smooth `K` and `J`. These are the open complements, as in Gordon–Luecke's Theorem 1 (p. 371).
- **The starting point.** The deduction "below" is the paragraph *Meridian uniqueness and actual filling extensions* (line 8381). It starts from `h : X_K ≃ₜ X_J`, a homeomorphism of compact exteriors, for nontrivial `K` and `J`.

Nothing supplies the passage between them:
- Layer 5.1 gives only the opposite direction: the interior of the exterior is diffeomorphic to `S³ ∖ L`.
- The preparation in 8.5.2 compares the exterior with the open complement only up to homotopy.
- The pinned Tau Ceti has no comparison of complement homeomorphisms with exteriors.
- Gordon–Luecke call Theorem 1 an easy consequence of Theorem 2 (p. 371) and do not write this step out.

The smallest repair is to add, in that paragraph, a target for the passage. A homeomorphism `S³ ∖ K ≃ₜ S³ ∖ J` makes `K` and `J` both trivial or both nontrivial, by the knot-group theorem of this layer. For nontrivial knots it gives `X_K ≃ₜ X_J`. Suggested route:
- For a small tube `N_J`, the preimage of `∂N_J` is a torus in `ν(K) ∖ K ≅ T² × (0, 1]` that separates its two ends.
- That torus is incompressible there, because `∂N_J` is incompressible in `S³ ∖ J`.
- So it is parallel to `∂ν(K)`, and the region between them is `T² × [0, 1]`.

This uses the product theorem for incompressible tori in `T² × I`, which no section of this roadmap states. State it here, with a source at its locator. In the same edit, add Layer 5.2 to 8.1's *Needs:* line, since the extension step uses 5.2's marked solid-torus extension.

## C01 — Two untouched sentences still assign the proof of the Gordon–Luecke theorem to GeometricTopology, Part II, which the change now contradicts

- **8.5.2, *Knot equivalence and sharp scope* (line 8808).** It says "Assuming in addition 8.1's Gordon–Luecke filling theorem (proved in GeometricTopology, Part II)". Would read: "(proved in DehnSurgeryIntersectionGraphs §6.2)".
- **The module docstring of `Suggested.lean` (lines 51–55).** It lists "the Gordon–Luecke theorem in its filling form (Layer 5.3) and on complements (Layer 8.1)" among Part II's proofs. Would read: the filling form is proved in DehnSurgeryIntersectionGraphs, and the form on complements is deduced from it in Layer 8.1. `gordon_luecke` then joins the targets of this roadmap listed earlier in the docstring.

Part II's head disowns both proofs (its README, lines 1649 and 1696–1697).

## C02 — The description misstates what `main` said about Property P, and leaves out that Layer 8.1 now deduces `gordon_luecke` itself

The description says §§5.3 and 8.1 "now cite DehnSurgeryIntersectionGraphs §6.2 and §6.5 for the proofs, which GeometricTopology previously assigned to GeometricTopology, Part II". On `main`, only the Gordon–Luecke proof went to Part II. The proof of Property P went to no roadmap: 5.3 says "Their proofs (gauge theory, foliations) are not owned here".

Corrected text: "…for the proofs: the Gordon–Luecke theorem's, which GeometricTopology previously assigned to GeometricTopology, Part II, and Property P's, which it assigned to no roadmap. Layer 8.1 now deduces `gordon_luecke` (knots are determined by their complements) itself from §6.2."

## C03 — Untouched text: the Kirby–Siebenmann bullet of *Scope and ownership* (`TauCetiRoadmap/GeometricTopology/README.md`, line 10845) names FourManifolds' contract `gap:tangent-microbundle-stable-classifier` and says no roadmap meets it

This is inherited from `main` and the change does not affect it. In a separate pull request:
- If this roadmap should own the stable classification of tangent microbundles, add it as a new section and cite that section.
- Otherwise, describe the missing statement in words and name the roadmap that would own it, without the token.

## N01 — *Downstream consumers* has no entry for DehnSurgeryIntersectionGraphs

DehnSurgeryIntersectionGraphs consumes §§1.5, 1.7.2, 3.3, 4.11, 5.1–5.4, 8.1–8.4 and 11.2. Only the scope bullet names it. An entry beside Poincare3D's would let readers find it with the other consumers.

## N02 — Wording in the overview (line 59)

"proves the Gordon–Luecke theorem … and with it Property P" could be read as saying Property P follows from Gordon–Luecke alone. Would read: "and, with the Poincaré conjecture, Property P".

## Verified sound

Adversarial table:

| statement | instances tried | values on each side | result | change |
|---|---|---|---|---|
| Gordon–Luecke filling theorem, ownership moved to DehnSurgeryIntersectionGraphs §6.2 (lines 59, 6716, 6740, 8380) | unknot; right trefoil `+1`; meridian | unknot: `S³` along every `1/n`, so nontriviality is needed; trefoil `+1`: `H₁ = 0`, `|π₁| = 120`, not `S³`; meridian filling is `S³` | consistent with §6.2's hypotheses | none |
| `gordon_luecke_theorem` as the locally flat case of §6.2 | binders of each side | GT: `hΦ` locally flat, `slopeEquiv s ≠ ∞`, singleton-link nontriviality; §6.2: no `hΦ`, `s ≠ meridian`; bridged by `singleton_iff` and `value_meridian = ∞` | §6.2 is strictly more general | none |
| Property P by Poincaré + Gordon–Luecke, owned by §6.5 (line 6735) | unknot `+1`; slope `0`; Kronheimer–Mrowka p. 296 | unknot `+1` gives `L(1;1,1) = S³`, simply connected; slope `0`: `H₁ ≅ ℤ ≠ 0`; KM record this derivation | consistent | none |
| `gordon_luecke` deduced in 8.1 (line 8364) | `K = J =` unknot; unknot vs trefoil; two nontrivial knots | both unknots: holds; unknot vs trefoil: `π₁ = ℤ` vs nonabelian, so hypothesis empty; nontrivial: hypothesis is open complements, deduction starts from `X_K ≃ₜ X_J` | the open-to-compact step is unowned | R01 |
| 8.5.2 "(proved in GeometricTopology, Part II)" | text of 5.3, 8.1, Part II head | head: DehnSurgeryIntersectionGraphs §6.2; Part II head line 1649 disowns it | stale | C01 |
| Part II's list in *Scope and ownership* after removal | Part II head table, rows 1696–1697 | GT keeps cyclic surgery, hyperbolic Dehn surgery, JSJ for Part II; Part II defers Gordon–Luecke and Property P to DehnSurgeryIntersectionGraphs | consistent | none |
| Gordon–Luecke, J. Amer. Math. Soc. 2 (1989), Theorems 1 and 2 | printed page | both stated on p. 371, Theorem 2 proved on p. 373, matching the citations | verified | none |

Supplier citations of the changed sections. These are ownership citations of a consumer; none is on a *Needs:* line:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.3, Gordon–Luecke corollary (line 6716) | DehnSurgeryIntersectionGraphs §6.2 | yes | yes: every neighbourhood, slope not the meridian, filling not `S³` | covers the locally flat case |
| 5.3, Property P route (line 6735) | DehnSurgeryIntersectionGraphs §6.5 | yes | yes: from §6.2 and Poincare3D §15.1 | its Lean file derives GT's `property_P` |
| 5.3, `gordon_luecke_theorem` (line 6740) | DehnSurgeryIntersectionGraphs §6.2 | yes | yes | its Lean file derives GT's form through `singleton_iff` |
| 8.1, `gordon_luecke` (line 8365) | DehnSurgeryIntersectionGraphs §6.2 | yes | yes for the filling theorem | complement step: R01 |
| 8.1, meridian uniqueness (line 8380) | DehnSurgeryIntersectionGraphs §6.2 | yes | yes for smooth knots | "tame knot" here is the native smooth knot, as in 8.5.2 |
| Scope, proofs owned elsewhere (lines 10778–10781) | DehnSurgeryIntersectionGraphs §§6.2, 6.5 | yes | yes | DehnSurgeryIntersectionGraphs consumes this roadmap |

- **Sources.** 3 locators checked against the text: Gordon–Luecke 1989, Theorems 1 and 2 (p. 371, proof p. 373); Kronheimer–Mrowka, p. 296. The seeded sample (1.4, 1.7.2, 4.2.1, 4.2.2, 4.3.5, 4.4.8, 4.5, 4.5.7, 4.7.4, 4.8.1, 4.10.3, 4.14, 7.3, 9.1.3, 9.3) lies wholly outside the changed and affected passages and was not rechecked.
- **Library declarations opened at the pin.**
  - `TauCeti.KronheimerMrowkaPropertyPTheorem` (`LowDimTopology/DehnSurgery/NontrivialKnot.lean`).
  - `TauCeti.SmoothLinkEmbedding.SmoothAmbientIsotopic.singleton_iff` (`KnotTheory/SmoothLink/AmbientIsotopy.lean`).
  - Searched for a comparison of complement homeomorphisms with exteriors: none found.
- **Cross-roadmap citations resolved.** 7 (DehnSurgeryIntersectionGraphs §6.2 five times, §6.5 twice), plus GeometricTopologyPartII head lines 1649 and 1696–1697.
- **Record.** The README at the merge base against the head: no layer, heading or item removed, renumbered or retitled. Only sentences on ownership changed.
- **Overlap check.** I read GeometricTopologyPartII (open head) and TanglesLongKnotsAndSatellites (open head), and searched every open head and `main` for the Gordon–Luecke theorem and Property P. GraphManifolds, SurfacesInFourManifolds and TeichmullerGeometry on `main` mention neither. Owners:
  - the statements: GeometricTopology 5.3 and 8.1;
  - the proofs: DehnSurgeryIntersectionGraphs §§6.2 and 6.5 alone;
  - nothing else is shared.

  Other open pull requests changing this folder (#1791, #5417, #6794, #7156, #7219, #7229) do not conflict with it there, and the description states the rebase rule.
- **Dependency check.** `depcheck: 43 roadmaps, 155 edges, 0 problem(s)`: no UPWARD and no CYCLE line. Every automatic check passed.
- **Elaboration.** `Suggested.lean` (unchanged by the pull request) elaborates with only `sorry` warnings (38). I re-ran `#check` on `property_P`, `gordon_luecke_theorem` and `gordon_luecke`: every binder is explicit and nothing was lost.

Source independence: changed passages only. 5 passages compared with 2 sources (Gordon–Luecke 1989, Kronheimer–Mrowka 2004). The longest shared run is 5 words, inside a one-line theorem statement. In the changed passages the largest share of locators is Gordon–Luecke 1989, 2 of 3. No layer was added, removed or reordered, so the arrangement was not compared.

Research link: Layers 5.3 and 8.1 state the Gordon–Luecke theorem (Gordon–Luecke 1989, answering Tietze's question) and Property P (Kronheimer–Mrowka 2004, Kirby's Problem 1.15). DehnSurgeryIntersectionGraphs proves them. This rests on the README's overview and references and on both texts, read at pp. 371 and 296.

Scope: mainstream mathematics — the change adds no section, target or source, only ownership citations. The theorems it touches are stated in Gordon–Luecke, J. Amer. Math. Soc. 2 (1989) 371–415, and Kronheimer–Mrowka, Geom. Topol. 8 (2004); I read both venues from the printed headers of the texts.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
