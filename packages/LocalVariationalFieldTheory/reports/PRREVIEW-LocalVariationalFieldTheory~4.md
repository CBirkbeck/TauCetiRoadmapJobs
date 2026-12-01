# Review of LocalVariationalFieldTheory (pull request #3391 at 673e3d9)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `e4921d5`. The change repoints three HopfRinow links to `Completed/HopfRinow/README.md`; the file exists at this head and on main, the Layer 1 anchor matches its heading, and that layer still states the nondegenerate Levi–Civita, metric-family and connection-variation contract that §6.3 consumes (the variation identity and the two density formulas were recomputed on test metrics, one Lorentzian). No layer, heading, statement or Lean declaration changes; `Suggested.lean` elaborates with its four `sorry` warnings only and the dependency check is clean, so the folder is accepted with no findings. The previous review had no findings to repair, and this head leaves the folder as that review read it. There are four small corrections, none blocking: stale heading anchors in the paragraph the change edits, and three in untouched text (a citation of SmoothBundlesConnections B8.1–B8.2, which do not exist; two `Suggested.lean` theorems that close in one step from Tau Ceti; three more stale anchors). One licence question is left for the human reviewers.

## C01 — Six links in the Downstream consumers paragraph that the change edits carry anchors the target READMEs no longer have

The paragraph at README line 1084 is rewritten by this change to repair its HopfRinow link, but six other links in it land at the top of files several thousand lines long, because the targets were reorganised into layers. Each fragment was compared with the headings of the target at this head; the current ones are:

- SmoothBundlesConnections `#b6-circle-bundles-integral-classes-and-flat-ambiguity` → `#layer-6-circle-bundles-integral-classes-and-flat-ambiguity` (its line 1541);
- QuantumFoundations `#qf-fock-operator-api-on-d8-carriers` → `#layer-6-composite-systems-fock-models-and-ccr-representations` (its line 626);
- RelativisticQuantumFieldTheory `#milestone-rqft0--…`, `#milestone-rqft2--…`, `#milestone-rqft5--…`, `#milestone-rqft9--…` → `#layer-0-conventions-test-functions-and-exact-solution-carriers`, `#layer-2-lorentz-spinors-and-classical-to-quantum-field-bridges`, `#layer-5-graph-combinatorics-amplitudes-and-formal-perturbation-theory`, `#layer-9-electromagnetic-examples-and-perturbative-qed` (its lines 19, 442, 1301, 4935).

Only the fragments need to change; the link texts (B6.0–B6.1, QF4–QF6, RQFT0…) still name the right layers. The other anchors of the paragraph (P1.0, I3, D8, UO milestone names, HopfRinow Layer 1) resolve.

## C02 — Untouched text: README §4.1 (lines 721, 737), Scope and ownership (line 1093) and the supplier contracts (line 1164) cite SmoothBundlesConnections B8.1–B8.2, which do not exist

The comparison of the all-signature Yang–Mills action with "SmoothBundlesConnections B8.1–B8.2 on a positive Riemannian metric" has no supplier: SmoothBundlesConnections on main has Layers 1–7 only, and its Scope and ownership (its line 2290) hands the Yang–Mills energy on a closed Riemannian manifold to a Part II that is not yet a roadmap. The smallest repair is to state the positive-metric energy `∫‖F_A‖²` and its first variation here as part of the comparison target, or to cite that scope sentence; either way drop the B8 numbers.

## C03 — Untouched text: `Suggested.lean` lines 96 and 102: the two real-field theorems close with one `exact` from the pinned Tau Ceti

On a probe copy of the file, `realField_descent` closes with `exact ⟨TauCeti.realPointsEquiv (K := (starLinearEquiv ℂ (A := V)).toLinearMap) star_star, TauCeti.realPointsEquiv_tmul (K := …) star_star⟩` and `realField_finrank` with `exact TauCeti.finrank_selfAdjoint_submodule`, the latter without the `[FiniteDimensional ℂ V]` binder, which is therefore unused. As acceptance targets they ask an implementer for nothing, and the module docstring itself says real descent is "an imported supplier, not a new acceptance theorem". If they are kept as sanity checks of the supplier interface, say so in their docstrings and name them in §1.2; otherwise they would sit in §1.2 as Checks naming the two library declarations.

## C04 — Untouched text: three further links carry stale anchors (README lines 251, 529, 1020)

Line 251 and line 1020 point to SmoothBundlesConnections `#b6-circle-bundles-…` and `#b3-connections-and-covariant-differentiation`; the headings are now "Layer 6: Circle bundles, integral classes, and flat ambiguity" and "Layer 3: Connections and covariant differentiation" (its lines 1541, 1102). Line 529 points to RelativisticQuantumFieldTheory `#milestone-rqft0--…`; the heading is now "Layer 0: conventions, test functions and exact solution carriers" (its line 19). Replace the fragments by the `layer-…` slugs as in C01.

## Verified sound

### Earlier findings

The previous review (at `7e07ecc`) had no findings; its four small corrections are untouched by this head (the folder is byte-identical between `7e07ecc` and `673e3d9`) and are restated above as C01–C04.

### Adversarial table

| Statement | Instances | Computed left | Computed right / control | Result |
|---|---|---|---|---|
| Repointed link targets, lines 1018, 1084, 1187 | Path from `TauCetiRoadmap/LocalVariationalFieldTheory/` | `../../Completed/HopfRinow/README.md` → `Completed/HopfRinow/README.md`, present at head and on main | `TauCetiRoadmap/HopfRinow/` absent at head | Links resolve |
| Layer 1 anchor (1018, 1084) | HopfRinow heading, its line 264 | slug `layer-1-the-geodesic-equation-the-flow-and-the-exponential-map` | fragment identical | Agreement |
| Supplier contract consumed in §6.3 (line 1018) vs HopfRinow Layer 1 (its lines 265–298) | Items claimed: musical isomorphisms, Koszul, uniqueness, overlaps, families over P×M, fixed signature, variation identity | Each present in HopfRinow text; no positivity or completeness premise | HopfRinow line 298 names LVF6 as consumer | Agreement; one owner |
| Variation identity `2g((∂_t∇)_X Y,Z)=…` | Flat ℝ², `g_t=e^{2tφ}g₀`, φ=x¹, h=2φg₀; (X,Y,Z)=(∂₁,∂₂,∂₂) | `2δΓ²₁₂ = 2∂₁φ = 2` | `2+0−0 = 2` | Agreement |
| Same identity, sign of the Z term | (∂₂,∂₂,∂₁); and `g_t=(1+t)g₀` | `2δΓ¹₂₂ = −2`; scaling: 0 | `0+0−2 = −2` (a `+` on the Z term gives +2); scaling: ∇h=0 → 0 | Agreement; sign pinned |
| `δ(dvol_g)=(1/2)tr_g(h)dvol_g` (line 1020) | Lorentzian `g_t=diag(−(1+t),1)` | `d/dt √(1+t) = 1/2` | `h=diag(−1,0)`, `tr_g h = (−1)(−1) = 1`, half is 1/2 | Agreement in indefinite signature |
| `δg⁻¹=−g⁻¹hg⁻¹` (line 1020) | same family | `d/dt diag(−1/(1+t),1) = diag(1,0)` | `−(−1)(−1)(−1) = 1` in the 00 slot, 0 elsewhere | Agreement |
| §6.3 locator, Bär–Gauduchon–Moroianu §5, Theorem 5.1, p.14 (line 1022) | Text read (arXiv v1) | Theorem 5.1 at BGM line 743, page 14; §5 from page 12; §6 from page 14 | Hypothesis: smooth 1-parameter family of semi-Riemannian metrics on a spin manifold; identification of spinor spaces | Locator and use supported |
| `realField_descent` (C03) | V=ℂ with conjugation; V=0 | fixed points ℝ, `z⊗r ↦ zr` bijective; 0≅0 | probe: one `exact` closes it | True; asks nothing |
| `realField_finrank` (C03) | ℂ²; without `FiniteDimensional` | 2 = 2 | probe: `exact TauCeti.finrank_selfAdjoint_submodule` closes it with the binder removed | True; hypothesis unused |
| SBC B8.1–B8.2 (C02) | SmoothBundlesConnections headings on main | Layers 1–7; no B8 | scope sentence at its line 2290 defers Yang–Mills energy to Part II | Cited section absent |
| Stale anchors (C01, C04) | 29 relative links checked against target headings and `<a id>` lines | 9 fragments match no heading or id (lines 251, 529, 1020; six at 1084) | 20 resolve; every target file exists | Mismatch as listed |

- Record: the head's README has the same headings, line for line, as the README at `e4921d5`; the diff changes three link targets only; main's folder equals the merge base's.
- Source locators checked against the text: 1 (BGM Theorem 5.1, p.14; BGM lines 652, 743, 755). The other sampled targets lie in untouched, unaffected text.
- Library declarations opened at Tau Ceti `2fd255d`: `LinearAlgebra/Complex/Conjugation.lean` lines 295, 302 and the `finrank_selfAdjoint_submodule` entry (line 65); Mathlib pin `1b1ccf4`.
- Cross-roadmap citations resolved: all 29 relative links of the README; HopfRinow Layer 1 (lines 264–298); SmoothBundlesConnections layers and scope.
- Automatic checks: all passed on this head. Dependency check output: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 65, 77, 96, 102), nothing else. The elaborated signatures of the seven declarations were compared with the file: no binder lost. One-tactic probe: the two real-field theorems close (C03); the two Dirac theorems need the Clifford extension and are not one-step.
- Pull request text: the S7 row ("`LocalVariationalFieldTheory` (3)", anchors kept and present in the archived README) and "changes no `Suggested.lean`" agree with the head.
- Overlap check: read RelativisticQuantumFieldTheory, NoncompactQuantumSymmetry, SpinGeometry (main), HeegaardFloer, ComplexKahlerGeometry (open); nothing shared. RQFT consumes LVF Layer 3; SpinGeometry is Riemannian only; HeegaardFloer and ComplexKahlerGeometry consume HopfRinow Layer 1, which owns the nondegenerate Levi–Civita contract.

Source independence: changed passages only; 3 passages compared with 1 source (Bär–Gauduchon–Moroianu), none shared — the changed text is link targets and adds no wording. Largest share of locators: Anderson, *The Variational Bicomplex*, whose text was not read; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap formalises Anderson's variational bicomplex (1989) with local Koszul–Tate/BRST cohomology after Barnich–Brandt–Henneaux, and uses Bär–Gauduchon–Moroianu (2003, Theorem 5.1, read here) for the metric variation of the Dirac operator; rests on the README's References and Layers 2, 5, 6.

## Not verifiable

- Seeded sample other than §6.3: every target lies in untouched text the change does not affect; not re-read against sources this round.
- Anderson, *The Variational Bicomplex*: the References sentence the change edits keeps its locators unchanged; the linked copy is on a host with no known licence class, so the text was not opened.

## Source issues

- none

## For the human reviewers

- Licence: README References (line 1187) links Anderson's *The Variational Bicomplex* as a PDF under `ncatlab.org/nlab/files/`; nothing seen here shows the copy is posted with the author's permission.
- Not tested: Anderson's book has the largest share of the README's locators and its text was not read; wording and arrangement were not compared against it (the change touches neither).
