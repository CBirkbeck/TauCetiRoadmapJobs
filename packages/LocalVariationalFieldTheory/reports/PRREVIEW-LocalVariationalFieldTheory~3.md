# Review of LocalVariationalFieldTheory (pull request #3391 at 7e07ecc)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 6 changed lines since `e4921d5`. The three repointed HopfRinow links now resolve: the target file exists at this head and on main, the Layer 1 anchor matches its heading, and that layer still states the nondegenerate Levi–Civita and metric-family contract §6.3 relies on, including the connection-variation identity, which was recomputed on a conformal test. No layer, item, statement or Lean declaration changes, `Suggested.lean` elaborates with only its four `sorry` warnings, and the dependency check is clean, so the folder is accepted with no findings. There are four small corrections, none blocking. One is about stale heading anchors in the paragraph the change edits; three concern untouched text: a citation of SmoothBundlesConnections B8.1–B8.2, which no longer exist; the two real-field theorems in `Suggested.lean`, which close in one tactic (the earlier padding finding, still unrepaired); and one more stale anchor. One licence question about the linked copy of Anderson's book is left for the human reviewers.

## C01 — Six heading anchors in the Downstream consumers paragraph that the change edits point to headings that no longer exist

The paragraph at README line 1084 is the one the change rewrites to fix its HopfRinow link. Six other links in the same paragraph still carry anchors that the target READMEs on main no longer have, so a reader who clicks them lands at the top of a file of several thousand lines. This happened when those roadmaps were reorganised into layers; the change did not cause it. The current headings give these anchors:

- SmoothBundlesConnections `#b6-circle-bundles-integral-classes-and-flat-ambiguity` → `#layer-6-circle-bundles-integral-classes-and-flat-ambiguity` (heading at its line 1541);
- QuantumFoundations `#qf-fock-operator-api-on-d8-carriers` → `#layer-6-composite-systems-fock-models-and-ccr-representations` (line 626; the Fock operators are §§6.3–6.4);
- RelativisticQuantumFieldTheory `#milestone-rqft0--conventions-test-functions-and-exact-solution-carriers` → `#layer-0-conventions-test-functions-and-exact-solution-carriers`, and likewise `#layer-2-lorentz-spinors-and-classical-to-quantum-field-bridges`, `#layer-5-graph-combinatorics-amplitudes-and-formal-perturbation-theory` and `#layer-9-electromagnetic-examples-and-perturbative-qed` (lines 19, 442, 1301, 4935).

The labels RQFT0, QF4–QF6 and B6.0–B6.1 in the link text still match those layers, so only the fragments need to change.

## C02 — Untouched text: README §4.1 (line 721) and Scope and ownership (line 1093) cite SmoothBundlesConnections B8.1–B8.2, which do not exist

§4.1's API bullet compares the all-signature action with "SmoothBundlesConnections B8.1–B8.2 on a positive Riemannian metric", and the scope paragraph says the Yang–Mills theory "extends SmoothBundlesConnections B8.1–B8.2". On main, SmoothBundlesConnections has Layers 1–7 only. Its Scope and ownership (around its line 2290) hands the Yang–Mills energy on a closed Riemannian manifold, and its first variation, to "SmoothBundlesConnections, Part II", which is not yet a roadmap. So the comparison has no supplier that states the energy it compares against. The normalisation itself is right: with `F₁₂ = 3` on a positive two-plane, `‖F‖² = 9` and `−F_{μν}F^{μν}/4 = −9/2`, and the derivatives in the amplitude are 6 and −3.

The smallest repair is either to state the positive-metric energy `∫‖F_A‖²` and its first variation here, as part of the comparison target, or to cite SmoothBundlesConnections' scope sentence that names Part II as the future owner. Either way, drop the B8 numbers.

## C03 — Untouched text: `Suggested.lean` lines 86–106: the two real-field theorems close with one `exact` from Tau Ceti

`realField_descent` closes with `exact ⟨TauCeti.realPointsEquiv (K := (starLinearEquiv ℂ (A := V)).toLinearMap) star_star, TauCeti.realPointsEquiv_tmul (K := …) star_star⟩`. `realField_finrank` closes with `exact TauCeti.finrank_selfAdjoint_submodule`, and it still does with the `[FiniteDimensional ℂ V]` binder removed, so that hypothesis is unused. As acceptance targets they ask an implementer for nothing. The module docstring (line 31) says native real descent is "an imported supplier, not a new acceptance theorem", and neither name appears in the README. This is the earlier review's padding finding: the secondary file it was raised against is gone, but the two statements moved into `Suggested.lean` unchanged.

If they are kept as sanity checks of the supplier interface, say so in their docstrings and name them in §1.2. Otherwise they would sit in §1.2 as Checks naming `TauCeti.realPointsEquiv` and `TauCeti.finrank_selfAdjoint_submodule`.

## C04 — Untouched text: README §6.3, line 1020: the SmoothBundlesConnections B3–B4 link uses a stale anchor

`#b3-connections-and-covariant-differentiation` no longer exists. The heading is now "Layer 3: Connections and covariant differentiation" (its line 1102), so the anchor is `#layer-3-connections-and-covariant-differentiation`.

## Verified sound

### Earlier findings

| Previous finding | At this head | Disposition |
|---|---|---|
| R01, delete the real-descent padding theorems | `Suggested.lean:96` "theorem realField_descent", `:102` "theorem realField_finrank", both still closing by one `exact` (probe below) | Not repaired; untouched by the change, so C03 |
| R02, Lean form of the secondary file | The secondary Lean file is gone; the statements sit under `import Mathlib` and `namespace TauCetiRoadmap.LocalVariationalFieldTheory` | Repaired, except that the names are still absent from the README (folded into C03) |

### Adversarial table

| Statement | Instances | Computed left | Computed right / control | Result |
|---|---|---|---|---|
| Repointed link target, lines 1018, 1084, 1187 | Relative path from `TauCetiRoadmap/LocalVariationalFieldTheory/` | `../../Completed/HopfRinow/README.md` = `Completed/HopfRinow/README.md`, present at head and on main | Old `TauCetiRoadmap/HopfRinow/README.md` absent at `e4921d5` and at head | Link repaired |
| Layer 1 anchor | Heading at HopfRinow line 264 | Slug after dropping `:` and `,`: `layer-1-the-geodesic-equation-the-flow-and-the-exponential-map` | Fragment in lines 1018 and 1084: identical | Agreement |
| Connection-variation identity consumed in §6.3 (HopfRinow 295–297) | Flat ℝ², `h = x¹g₀`; X=Y=Z=∂₁ | `2g(δ∇_X Y,Z) = 2·δΓ¹₁₁ = 2·½ = 1` | `X(f)+Y(f)−Z(f) = 1+1−1 = 1` | Agreement |
| Same identity, second instance | X=Y=∂₂, Z=∂₁; and h=0 | `2·δΓ¹₂₂ = 2·(−½) = −1`; h=0 gives 0 | `0+0−1 = −1`; 0 | Agreement; a fixed connection would give 0 |
| HopfRinow supplier contract, line 1172 | HopfRinow lines 265–298 | Symmetric nondegenerate sections, families on P×M, fixed signature per component, the identity above | No positivity or completeness premise; HopfRinow 298 names LVF6 as consumer | Agreement; single direction (HopfRinow on main) |
| §6.3 metric/density variation (line 1020) | `g_t=(1+t)g₀`, n=4 | `d/dt g_t⁻¹ = −g₀⁻¹`; `d/dt (1+t)² = 2` | `−g⁻¹hg⁻¹ = −g₀⁻¹`; `½tr_g(h) = ½·4 = 2` | Agreement |
| `diracClifford_spin_comparison` | Native e₃, e₀; s=±1 | e₃: X=I, det 1, `(−iC)² = −I₄`; e₀: X=[[0,−i],[i,0]], det −1, `(−iC)² = I₄` | Q(e₃)=−1, Q(e₀)=1; `diracWeyl(±1) = ±I₄` | Square law holds; agreement |
| `dirac_covariance_and_pairing` | A=[[1,1],[0,1]], X=I; A=diag(2,½) | `X′ = AA† = [[2,1],[1,1]]`, `X′(A†)⁻¹ = [[1,1],[0,1]]` | `AX = A`; `W†H₀W = [[0,A†(A†)⁻¹],[A⁻¹A,0]] = H₀` | Agreement |
| `realField_descent` (C03) | V=ℂ with conj; V=0; trivial star on ℂ | ℝ, and `z⊗1 ↦ z` is bijective; 0≅0 | Trivial star violates StarModule: `star(i·1) = i ≠ −i`; probe closes by one `exact` | True; padding |
| `realField_finrank` (C03) | ℂ², 0, without FiniteDimensional | 2, 0 | 2, 0; probe closes by `exact TauCeti.finrank_selfAdjoint_submodule` with the binder removed | True; padding, hypothesis unused |
| §4.1 SBC B8 comparison (C02) | `F₁₂ = a = 3`, positive two-plane | `‖F‖² = 9`, derivative 6 | `−F_{μν}F^{μν}/4 = −9/2`, derivative −3: ratio −½ | Formula true; cited section absent |
| Stale anchors (C01, C04) | RQFT line 19, QF 626, SBC 1102, 1541 | Slugs `layer-0-…`, `layer-6-composite-…`, `layer-3-…`, `layer-6-circle-…` | Link fragments `milestone-rqft0--…`, `qf-fock-operator-api-…`, `b3-…`, `b6-…` | Mismatch |

- Record: the head's README keeps all six layers of the README at `e4921d5`, with no heading removed or retitled; the diff changes three link targets only. Main's README (244e895) equals the merge-base README.
- Source locators checked against the text: none; the change alters no locator or statement (see Not verifiable).
- Library declarations opened at Tau Ceti `2fd255d`: `LinearAlgebra/Complex/Conjugation.lean` 295, 302, 320, 326; `LinearAlgebra/CliffordAlgebra/RealForm/ThreeOne.lean` 79, 151; `RealForm/Basic.lean` 113.
- Cross-roadmap citations resolved: every relative link of the README (21 links; 7 anchors stale, C01 and C04), plus HopfRinow Layer 1 at `Completed/HopfRinow/README.md` lines 264–298, and SmoothBundlesConnections Layers 1–7 and Scope (C02).
- Automatic checks, run here: every count zero except the folder-scope check (see below). Dependency check: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 65, 77, 96, 102) and nothing else. `#check @name` for all seven declarations: no section binder dropped; the real-field theorems keep the four star-module instances.
- One-tactic probe: both real-field theorems close by one `exact` (C03). The two Dirac theorems are not one-step consequences: the previous review's `simp` probe left their goals open, and the Clifford extension plus the block identities still require the comparison argument.
- Overlap check: read RelativisticQuantumFieldTheory, NoncompactQuantumSymmetry and SpinGeometry (main), and ComplexKahlerGeometry and HeegaardFloer (open heads). Nothing is shared. RQFT and NoncompactQuantumSymmetry consume LVF (NQS line 9304 names LVF as owner of Euler–Lagrange/Noether theory); SpinGeometry is Riemannian Dirac only; HeegaardFloer consumes HopfRinow Layer 1 as LVF does. The nondegenerate Levi–Civita contract is owned by HopfRinow (on main, under Completed).

Source independence: changed passages only. 3 passages were compared (each changes only a relative link target and adds no wording from any source), and no source text was opened. The largest share by mentions is Barnich et al. (two papers), about 20 of roughly 70 source mentions. The arrangement was not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap develops Anderson's variational bicomplex (1989) and the local BRST/Koszul–Tate cohomology of Barnich–Brandt–Henneaux (2000), and uses Bär–Gauduchon–Moroianu (2003) for the metric variation of Dirac operators. This rests on the README's References and its Layers 2, 5 and 6 alone.

## Not verifiable

- Seeded sample (§§1.1–6.2): every sampled target lies outside the changed and affected passages, and the change alters no statement or locator in them, so none was re-checked against its source this round.
- Anderson, *The Variational Bicomplex*: the References line the change edits keeps its locators (Def. 2.11 p.44; Thm 2.12 pp.46–47; Cor. 2.13(i) p.49; Cors 5.3, 5.5 pp.197, 200; Thm 5.9 pp.203–204). The sources service found no legal copy (the linked host has no licence class), so they were not re-read.

Automatic checks set aside as false positives: the check that flags files changed outside the roadmap folder listed the 17 other roadmap READMEs this pull request changes; each belongs to this pull request and has its own review.

## Source issues

- none

## For the human reviewers

- Licence: README References (line 1187) links Anderson's *The Variational Bicomplex* as a PDF under `ncatlab.org/nlab/files/`. The sources service assigns that host no licence class, and nothing seen here shows that the copy is posted with the author's permission.
