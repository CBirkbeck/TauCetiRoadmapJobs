# Review of GaugeQuiltFieldTheory (pull request #4352 at 36aec1b)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 78 lines changed since `22651bd`, all of which arrive from merging `main` (eleven `*Needs:*` lines of `README.md` now cite supplier layers as "Layer n" instead of `Bn`/`G4`, plus the generated progress and status files). The pull request's own change to this folder is still the one-word rename in four sentences, and every re-spelt supplier citation resolves to the same layer with the same subject. No finding; one small correction to the description, no format note; one point (prose term against library identifiers) remains for a human.

## C01 — The description still names GaugeQuiltFieldTheory as a folder where open pull requests edit the same lines

The description says "Several open pull requests edit the same lines (for example in GeometricQuantization and GaugeQuiltFieldTheory)", and promises to merge `main` and reapply the rename once they go first. For this folder that has happened: the head merges `main` with the two citation revisions that touched these sentences, the rename is reapplied (the folder differs from `main` in exactly the four renamed sentences), and the one open pull request that still changes this roadmap merges cleanly with this head. A reader is told of a pending conflict here that no longer exists. Dropping "and GaugeQuiltFieldTheory" from the example, or saying that `main` has been merged and the rename reapplied, would make the paragraph describe this head.

## Previous findings

- The previous report had no finding (no R-numbered remark), no small correction and no format note.

## Verified sound

| Statement | Instances tried | Values computed on each side | Result | Change |
|---|---|---|---|---|
| §2.3 dimension Check, cited by the changed `*Needs:*` line of §2.3 | `r=2`: `g=1`, `g=2`; the `U(r)` variant | `g=1`: `0·3+3 = 3 = 6/2`; `g=2`: `6+3 = 9 = (6+12)/2`; `U(2)` variant `6+4 = 10 ≠ 9` | holds; variant excluded | none |
| §1.5 line-tensoring Check (changed `*Needs:*` line) | `r=3`, `d=5`, `ℓ=−1`; wrong shift by `ℓ` | `d′=2`; `exp(10πi/3) = exp(4πi/3)` both sides; shift by `ℓ`: `d=4` gives `exp(2πi/3)`, `d=3` not coprime | holds | none |
| §1.2 clock-and-shift Check (changed `*Needs:*` line) | even `r`, primitive `ζ` | `det C = ζ^(r(r−1)/2) = (−1)^(r−1) = −1`; `det S = (−1)^(r−1) = −1`; scaling by central roots leaves the commutator `ζ·1` | holds | none |
| Re-spelt citations "SmoothBundlesConnections Layers 1–5" against the old `B1`–`B5` | supplier README at this head | Layer 1 holds `B1.0`–`B1.5`, Layer 2 `B2.1`–`B2.5`, Layer 3 `B3.1`–`B3.3`, Layer 4 `B4.1`–`B4.2`, Layer 5 `B5.0`–`B5.2` | same layers, same subjects | none |
| Re-spelt citation "SpinGeometry Layer 4" against the old `G4` | supplier README on `main` | Layer 4 "Spin lifts, obstruction and classification" holds 4.1–4.4a, tagged `G4.1`–`G4.4a` | same layer | none |
| Description: the folder's change is a pure rename | folder diff against the merge base `e8d110d` | 4 insertions, 4 deletions, all in `README.md`; 4 "momentum map", 0 other "moment"; 0 headings, 0 Lean declarations changed | true | none |
| Description: fourteen named roadmaps, completed ones left alone | three-dot diff against `main` | 24 files, all in the named folders and the SymplecticGeometry family; 0 elsewhere, 0 under `Completed/` | true | none |

The rows for the other statements stand as in the previous review, of `22651bd`: no statement changed.

Supplier citations of the changed sections:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §0.1 | SmoothBundlesConnections Layers 1–3 | yes, at this head | yes: principal and associated bundles, exterior powers (B2.1), connections (B3.1, B3.3) | determinant line is the top exterior power of B2.1 |
| §1.1 | SmoothBundlesConnections Layers 3–4 | yes | yes: connections, curvature (B4.1), gauge group (B4.2) | |
| §1.1 | HamiltonianReduction R5 | yes, at this head | yes: R5.1 momentum map, R5.6 central-curvature level, R5.7 stabilizers | heading renamed in this pull request with its old anchor kept |
| §1.2 | SmoothBundlesConnections Layer 5 | yes | yes: B5.0 transport, B5.2 holonomy and flat connections | |
| §1.5 | SmoothBundlesConnections Layers 2–3 | yes | yes: tensor bundles (B2.1), tensor connections (B3.3) | |
| §1.6 | SmoothBundlesConnections Layer 2 and Layer 4 | yes | yes: adjoint bundle (B2.5), gauge group (B4.2) | |
| §2.1 | SmoothBundlesConnections Layers 2–5 | yes | yes | |
| §2.2 | SpinGeometry Layer 4; SmoothBundlesConnections Layers 1–2 and 5 | yes (`main`; this head) | yes: spin lifts 4.2, obstruction 4.3, torsor 4.4, stabilization 4.4a | |
| §2.3 | SpinGeometry Layer 4 | yes | yes | |
| §2.4 | SpinGeometry Layer 4; SmoothBundlesConnections Layers 1–2 | yes | yes | |
| §3.2 | SmoothBundlesConnections Layer 5 | yes | yes | |
| §0.1 | GeometricTopology §1.1 | yes (`main`) | yes: a smooth collar as an embedding `∂M × [0,1) → M`, kept as data | |
| §0.1 | GeometricTopology §1.3 | yes (`main`) | yes: `M ∪_f N` from two collars and a boundary diffeomorphism, with its smooth structure | |
| §1.2 | HamiltonianReduction R5 | yes, at this head | yes: R5.4 states continuity of holonomy and its comparison with the smooth holonomy of B5.2 | |
| §1.6 | CharacteristicClasses C3.2 | yes (`main`, §3.2) | yes: `w_i`, `c_i`, and `w_(2i)(E_R) = c_i(E) mod 2` for complex `E` | |
| §1.6 | AlgebraicTopology §6.1 | yes (`main`) | yes: cochains and cohomology with coefficients in any module, `ℤ/2` included | |
| §2.1 | DifferentialGeometry Layers 5, 6 and 8 | yes (`main`) | yes: integration and Stokes, de Rham complex, de Rham theorem | cited by layer, as on the base |
| §2.1 | AlgebraicTopology §2.6, Layer 4 and Layer 6 | yes (`main`) | yes: local systems (2.6), CW pairs and cellular homology, cohomology and duality | cited by layer, as on the base |
| §2.1 | HamiltonianReduction R5 | yes, at this head | yes: R5.4 flat quotients and holonomy, R5.6 central-curvature level, for the two surface ends | |
| §2.2 | CharacteristicClasses C3.2 | yes (`main`) | yes: Whitney laws for `w` and `c`; `w₂(E_R) = c₁(E) mod 2` | |
| §2.2 | AlgebraicTopology §6.1 | yes (`main`) | yes: universal coefficients, coefficient long exact sequences and Bocksteins, with `0 → ℤ → ℤ → 𝔽₂ → 0` named | |
| §2.3 | CharacteristicClasses C3.2 | yes (`main`) | yes: Whitney sum formula | |
| §2.4 | FukayaTheory FK1.1 | yes (`main`, §1.1) | yes: relative-spin lift of `TL|L^(2) ⊕ c*V` on skeletal models; sign changes `(−1)^⟨α,∂β⟩`, `(−1)^⟨δ,β⟩` | FukayaTheory is earlier in the merge order |
| §2.4 | AlgebraicTopology Layer 4 | yes (`main`) | yes: cellular approximation is stated in Layer 4 | |
| §2.4 | HeegaardFloer F1.4 | yes (`main`, §3.4; this head) | yes: the Fredholm determinant line of F0.0 with its dual, exact-sequence and gluing comparisons | |
| §3.2 | AlgebraicTopology Layer 4 and Layer 6 | yes (`main`) | yes: CW pairs and cellular approximation; cohomology with coefficients | cited by layer, as on the base |

- Source locators checked against the text: 8 in `ww-coprime` named by the changed `*Needs:*` lines (Definition 2.2.6, Theorem 2.2.13, Theorem 3.3.3, Lemma 3.3.6, Remark 3.3.7, Theorem 3.4.3, Lemma 3.4.4; `ww-coprime` lines 442, 1225, 1290, 1320, 1366, 1386); Lemma 3.3.6 read in full against §1.5 (coprime `r,d`, bundle isomorphisms over orientation-preserving diffeomorphisms).
- Library declarations opened: 0 new (`Suggested.lean` unchanged since `22651bd`).
- Cross-roadmap citations resolved: every supplier citation of the 10 changed `*Needs:*` lines, 26 rows (table above); the tool's list of unresolved citations and names is empty.
- Record comparison with the README at the merge base: 6 layers, none removed, retitled or added; no heading and no Lean declaration changed.
- Changes outside the pull request's own roadmap folders: none.
- Automatic checks: all passed on this folder. Elaboration of `TauCetiRoadmap/GaugeQuiltFieldTheory/Suggested.lean`: three `sorry` warnings (lines 59, 67, 78), nothing else.
- Dependency check: `depcheck: 24 roadmaps, 102 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Overlap check: read InstantonFloerTheory, FukayaTheory, HeegaardFloer (scope as in the previous review; the change adds no object); nothing shared.

Downstream-use check: not run (incremental re-review; no statement changed).

Source independence: 11 passages compared (changed passages only) with 1 source (`ww-coprime`); none shared, the changed text being supplier layer names in `*Needs:*` lines; arrangement not compared (the diff adds, removes and reorders no layer).

Research link: Layers 1–5 plan the Floer field theory of Wehrheim and Woodward (2016) for coprime rank and degree, with the orientations of Wehrheim–Woodward (2015) and the functors of Ma'u–Wehrheim–Woodward (2016); its rank-two surface moduli feed InstantonFloerTheory toward the Atiyah–Floer statement of Daemi–Fukaya–Lipyanskiy (2021). Rests on the README's sources and its downstream consumers.

## Not verifiable

- The description's claim that the rename reaches every roadmap meaning the symplectic notion, and its list of deliberate exceptions, were checked for this folder only; the other folders have reviews of their own.

## Source issues

- none

## For the human reviewers

- Scope of the term: the README says "momentum map" while the pinned Tau Ceti identifiers keep `MomentMap` (`IsMomentMap`, `.../MomentMap.lean`), as the description states. Whether prose and library names may diverge is a project decision.
