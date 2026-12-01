# Review of LocalVariationalFieldTheory (pull request #3391 at 8297569)

**Verdict:** accepted

**Summary.** An incremental re-review of 2 changed lines since `673e3d9`: the change replaces six link fragments in the "Downstream consumers" paragraph, and all six now land on the layer headings they name, on main, at this head and at the open head of the RelativisticQuantumFieldTheory revision. No heading, statement or Lean declaration changes, `Suggested.lean` elaborates with its four `sorry` warnings only, the dependency check is clean, and the pull request's title and description agree with this head for this folder; there are no findings, so the folder is accepted. Three small corrections from the previous review remain in untouched text (a citation of SmoothBundlesConnections B8.1–B8.2, which do not exist; two `Suggested.lean` theorems that close in one step from Tau Ceti; three stale link anchors), none blocking. One licence question is left for the human reviewers.

## C01 — Untouched text: README §4.1 (lines 721, 737), Scope and ownership (line 1093) and the supplier contracts (line 1164) cite SmoothBundlesConnections B8.1–B8.2, which do not exist

The comparison of the all-signature Yang–Mills action with "SmoothBundlesConnections B8.1–B8.2 on a positive Riemannian metric" has no supplier: SmoothBundlesConnections on main has Layers 1–7 only, and its Scope and ownership hands the Yang–Mills energy on a closed Riemannian manifold to a Part II that is not yet a roadmap. The smallest repair is to state the positive-metric energy `∫‖F_A‖²` and its first variation here as part of the comparison target, or to cite that scope sentence; either way drop the B8 numbers.

## C02 — Untouched text: `Suggested.lean` lines 96 and 102: the two real-field theorems close with one `exact` from the pinned Tau Ceti

As the previous review's probe showed, `realField_descent` closes with `TauCeti.realPointsEquiv` and `TauCeti.realPointsEquiv_tmul` applied to the star map, and `realField_finrank` with `exact TauCeti.finrank_selfAdjoint_submodule`, the latter without the `[FiniteDimensional ℂ V]` binder, which is therefore unused. The file is unchanged since. As acceptance targets they ask an implementer for nothing. If they are kept as sanity checks of the supplier interface, say so in their docstrings and name them in §1.2; otherwise they would sit in §1.2 as Checks naming the two library declarations.

## C03 — Untouched text: three links still carry anchors their targets do not have (README lines 251, 529, 1020)

The change repairs the six fragments of the "Downstream consumers" paragraph but leaves the same stale fragments elsewhere, so these three links land at the top of files several thousand lines long. Line 251 and line 1020 point to SmoothBundlesConnections `#b6-circle-bundles-integral-classes-and-flat-ambiguity` and `#b3-connections-and-covariant-differentiation`; the headings are "Layer 6: Circle bundles, integral classes, and flat ambiguity" and "Layer 3: Connections and covariant differentiation". Line 529 points to RelativisticQuantumFieldTheory `#milestone-rqft0--conventions-test-functions-and-exact-solution-carriers`; the heading is "Layer 0: conventions, test functions and exact solution carriers". Replace the fragments by `#layer-6-circle-bundles-integral-classes-and-flat-ambiguity`, `#layer-3-connections-and-covariant-differentiation` and `#layer-0-conventions-test-functions-and-exact-solution-carriers`, the first and third exactly as line 1084 now has them.

## Previous findings

The previous review (at `673e3d9`) had no findings (no R-numbered remark). Its four small corrections:

- C01 (six stale anchors in the Downstream consumers paragraph) — repaired: line 1084 now links `#layer-6-circle-bundles-…`, `#layer-6-composite-systems-fock-models-and-ccr-representations`, and `#layer-0-…`, `#layer-2-…`, `#layer-5-…`, `#layer-9-…` of RelativisticQuantumFieldTheory; each matches a heading.
- C02 (SmoothBundlesConnections B8.1–B8.2) — not repaired: lines 721, 737, 1093, 1164 still cite "B8.1–B8.2". Written again as C01.
- C03 (two one-step theorems in `Suggested.lean`) — not repaired: the file is unchanged since `673e3d9`. Written again as C02.
- C04 (stale anchors at lines 251, 529, 1020) — not repaired: the three fragments are unchanged. Written again as C03.

The repair introduced no new problem: the link texts and every other character of the paragraph are unchanged.

## Verified sound

### Adversarial table

| Statement | Instances | Computed left | Computed right / control | Result |
|---|---|---|---|---|
| Six repaired fragments, line 1084 | Slugs of target headings at head, on main, and at the open RelativisticQuantumFieldTheory revision | SBC `## Layer 6: Circle bundles…` (its line 1541); QF `## Layer 6: composite systems, Fock models and CCR representations` (626); RQFT Layers 0, 2, 5, 9 (19, 442, 1301, 4935) | Old fragments (`b6-…`, `qf-fock-operator-api-…`, `milestone-rqft*`) match no heading or `<a id>` on main | All six resolve; the revision keeps the four RQFT headings |
| Link text against target subject | "B6.0–B6.1", "QF Fock-operator API and QF4–QF6", "RQFT0–RQFT1" | SBC Layer 6 opens with `### B6.0 Smooth good covers`, `### B6.1 … Čech complexes`; QF Layer 6 builds Fock/second-quantization operators on D8 carriers | RQFT Layer 0 is "conventions, test functions and exact solution carriers" | Text and target agree |
| Whole README, relative links | 29 links, files and fragments, head and main | 26 resolve | 3 fragments match nothing: lines 251, 529, 1020 | C03 |
| Čech–de Rham on a good cover (SBC B6.1, cited by the changed paragraph and §2.3) | S¹ with three arcs; control: two arcs | Čech: `ℝ³ → ℝ³`, rank 2, `H⁰ = ℝ`, `H¹ = ℝ` | de Rham `b₀ = b₁ = 1`; two arcs: intersection has 2 components, nerve gives `H¹ = 0 ≠ 1`, not a good cover | Agreement; goodness needed |
| Total differential `D = δ + (−1)^p d` (line 251) | Bidegree `(p,q)`, δ and d commuting | `D² = (−1)^p(δd − dδ) = 0` | Without the sign: `D² = 2δd ≠ 0` | Sign pinned |
| Supply direction of the changed paragraph | Merge-order positions | SBC 13, QuantumFoundations 224, RQFT 227 | LocalVariationalFieldTheory 239; all three on main | No upward edge |

The rows for the untouched statements stand as in the previous review, of `673e3d9`.

- Record: from the merge base to this head the folder changes 6 lines of the README (three HopfRinow link targets, six fragments); 0 headings and 0 Lean declarations added, removed or restated; all six layers keep their ids and titles.
- Source locators checked against the text: 0 this round; no sampled target lies in or depends on the changed passage, which contains no locator.
- Library declarations opened: none new; `Suggested.lean` is identical to the file read at `673e3d9`.
- Cross-roadmap citations resolved: the 29 relative links of the README (files and fragments) at head and on main; the four RelativisticQuantumFieldTheory headings also at its open revision's head; SmoothBundlesConnections has no B8 (C01).
- Automatic checks: all passed on this head. Dependency check output: `depcheck: 42 roadmaps, 349 edges, 0 problem(s)`; no UPWARD, CYCLE or moved line.
- Elaboration: `lake env lean` on `Suggested.lean` gives four `sorry` warnings (lines 65, 77, 96, 102), nothing else; no `set_option`, no sorry'd data; the seven elaborated signatures lose no binder.
- Pull request text: the S7 row ("`LocalVariationalFieldTheory` (3)", then six more links to SmoothBundlesConnections Layer 6, QuantumFoundations Layer 6 and RelativisticQuantumFieldTheory Layers 0, 2, 5, 9, link texts unchanged) matches the 6-line diff against main exactly; "18 roadmap READMEs" and "the diff (20 files)" match the change (18 READMEs, 2 `Suggested.lean`, none of this folder); nothing is changed outside the roadmap folders the pull request names. No sentence about this folder is contradicted by the head and no change to it is left unstated.
- Overlap check: read RelativisticQuantumFieldTheory (main and open revision), NoncompactQuantumSymmetry, SpinGeometry (main), HeegaardFloer, ComplexKahlerGeometry (open); nothing shared. No other open pull request changes this roadmap, and none drops an id it cites.

Source independence: changed passages only; 1 passage compared with 0 sources, none shared — the changed text is six link fragments and adds no wording. Largest share of locators: Anderson, *The Variational Bicomplex*, whose text was not read; arrangement not compared, since the diff adds, removes or reorders no layer.

Research link: the roadmap formalises Anderson's variational bicomplex (1989) with local Koszul–Tate/BRST cohomology after Barnich–Brandt–Henneaux, and uses Bär–Gauduchon–Moroianu (2003, Theorem 5.1) for the metric variation of the Dirac operator; rests on the README's References and Layers 2, 5, 6.

## Not verifiable

- Seeded sample (§§2.3, 2.4, 3.1, 3.2, 3.4, 3.5, 3.6, 3.10, 5.1, 5.4–5.7, 6.2, 6.3): every target lies in untouched text the change does not affect; not re-read against sources this round.
- Anderson, *The Variational Bicomplex*: the linked copy is on a host with no known licence class, so the text was not opened.
- The pull request's description beyond the point where its quotation is cut (inside "Not done") was not read.

## Source issues

- none

## For the human reviewers

- Licence: README References (line 1187) links Anderson's *The Variational Bicomplex* as a PDF under `ncatlab.org/nlab/files/`; nothing seen here shows the copy is posted with the author's permission.
- Not tested: Anderson's book has the largest share of the README's locators and its text was not read; wording and arrangement were not compared against it (the change touches neither).
