# Review of ComplexKahlerGeometry (pull request #3027 at 382c87f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 17 lines changed since `61d121e`: eight `*Needs:*` lines now cite SmoothBundlesConnections by layer ("Layer 2", "Layers 3–4", "Layer 5", "Layer 6", "§B6.1") where they said "B2", "B3–B4", "B5", "B6". Seven of the eight arrive from `main` through the merge; the eighth is the `*Needs:*` line of this pull request's own 4.2a, brought into the same form. Every relabelled citation resolves to a layer of SmoothBundlesConnections that states what the section uses, and no statement changed. No finding; two small corrections in text that `main` already has (one carried from the previous review) and one format note, none blocking. Nothing new is left for the human reviewers to decide.

## C01 — Untouched text: README 2.1 names a Tau Ceti declaration that the pinned library does not have

A reader who searches the pinned Tau Ceti for `TauCeti.differentiableOn_integral_sub_inv_smul_compl`, cited in 2.1 (line 347) for the holomorphy of the Cauchy transform off a compact set outside which `f` vanishes, finds nothing. At the pin the statement is `TauCeti.differentiableOn_cauchyTransform_compl_tsupport` in `TauCeti/Analysis/Complex/Pompeiu/Basic.lean`. The sentence is `main`'s, not this pull request's: the repair, replacing the name, belongs in a separate pull request.

## C02 — The `*Needs:*` line of 4.4 places the curvature and torsion of covariant derivatives in Layer 3 of SmoothBundlesConnections, which states neither

In the `*Needs:*` line of 4.4 (lines 1159–1160), "SmoothBundlesConnections Layer 3's covariant-derivative curvature and torsion" sends an implementer to a layer that only identifies the induced connection with Mathlib's `CovariantDerivative` (B3.3). The comparison of curvature with `CovariantDerivative.curvatureOperator` is in Layer 4 (B4.1), and no section of that roadmap states a torsion API: the torsion of a covariant derivative on the tangent bundle is Mathlib's `CovariantDerivative.torsion` (`Mathlib/Geometry/Manifold/VectorBundle/CovariantDerivative/Torsion.lean`). The line would be right as "SmoothBundlesConnections Layers 3–4's induced covariant derivatives and their curvature; Mathlib's `CovariantDerivative.torsion`". This wording is `main`'s (the old "B3's" had the same defect) and reaches this head through the merge, so the repair can equally go in a separate pull request.

## N01 — Griffiths 1969 is cited without a locator

At the end of 4.2a(a) (line 1032) and in the References, Griffiths 1969 carries only the page range of the article. Give a section or page, or say that it is cited for the definition of Griffiths positivity.

## Previous findings

- The previous review, of `61d121e`, had no finding (no R-numbered remark). Its small correction C01 (the library name in 2.1) is not repaired and is repeated above as C01; its format note N01 (Griffiths 1969 without a locator) is not repaired and is repeated above as N01.

## Verified sound

| Statement | Instances tried | Values computed | Result | Change |
|---|---|---|---|---|
| 4.2a(b), flatness taken from SmoothBundlesConnections Layers 3–4 (the one `*Needs:*` line this pull request itself rewrote) | B4.1's `d_∇²α = ρ_*(F)∧α` with `F = 0`; `V = ℂ²` on the disc, `S = span(1,z)`, `k = diag(1,−1)` | `∇² = 0`, whose `S`-block is `Θ(S) + τ∧σ = 0`; metric `1−|z|²` gives `Θ_(11̄) = (1−|z|²)^(−2) > 0` | consistent with B4.1 | none |
| 4.2, Chern connection on Layers 3–4 (cited by a relabelled line) | trivial line, weight `e^(−φ)`; B3.3's dual-character line with potential `a` | Chern curvature `∂∂̄φ`; `∇ = d − ia` has curvature `d(−ia) = −iF`, as B3.3's Check says | conventions agree | none |
| 2.5, soft-sheaf acyclicity taken from §B6.1 | constant sheaf ℝ on `S¹`; smooth functions on `S¹` | `H¹(S¹;ℝ) = ℝ ≠ 0`, so the constant sheaf is not soft; smooth functions are a module over a soft sheaf of rings, `H^q = 0` for `q ≥ 1` | B6.1 states the paracompact Hausdorff theorem and the module form 2.5 uses | none |
| 4.4, curvature and torsion taken from "Layer 3" | headings and text of B3.1–B3.3, B4.1; pinned Mathlib | curvature comparison is in B4.1; no torsion statement in the roadmap; `CovariantDerivative.torsion` in Mathlib | mislocated | C02 |

The rows of the previous review for untouched statements stand as in that review, of `61d121e`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 1.3 | SmoothBundlesConnections Layer 2 (complexification of TM) | yes, on `main` and at this head (identical) | yes | B2.1 constructs the complexification of real bundles |
| 2.5 | SmoothBundlesConnections Layer 6 (scalar good-cover comparison) | yes | yes | B6.1, comparison on good covers for constant coefficients |
| 2.5 | SmoothBundlesConnections §B6.1 (acyclicity of soft sheaves, module form) | yes | yes | paracompact Hausdorff; modules over a soft sheaf of rings |
| 4.1 | SmoothBundlesConnections Layer 2 | yes | yes | B2.1 associated bundles and complex structures |
| 4.2 | SmoothBundlesConnections Layers 3–4 (connections, curvature) | yes | yes | B3.1–B3.3, B4.1 |
| 4.2a | SmoothBundlesConnections B2.2 (fibre metrics) | yes | yes | positive-definite metrics; the indefinite form of (b) is defined in 4.2a |
| 4.2a | SmoothBundlesConnections Layers 3–4 (connections, flatness, curvature) | yes | yes | flatness through B4.1's `d_∇²` identity |
| 4.3 | SmoothBundlesConnections Layer 5 (parallel transport, holonomy) | yes | yes | B5.0–B5.2; B5.2 gives the `FundamentalGroupoid` dictionary |
| 4.4 | SmoothBundlesConnections Layer 3 (covariant-derivative curvature and torsion) | yes | partly | curvature is in Layer 4 and torsion in Mathlib: C02; wording is `main`'s |
| 5.4 | SmoothBundlesConnections Layers 2–4 | yes | yes | bundles, `L²` sections, connections and curvature |
| 5.4 | PDE §1.3 (A3) | yes, on `main` and at this head (section untouched by the pull request) | yes | `W^{k,2}(ℝⁿ) = H^{k,2}(ℝⁿ)` with equivalent norms for every `k`, against Mathlib's `TemperedDistribution.MemSobolev k 2`; 5.4 uses it componentwise at nonnegative integer `k` |
| 5.4 | PDE §2.2 (B9) | yes | yes | named in prose only as the owner of the `Lp` Riesz–Thorin theorem, which 5.4 does not use: its `p = 2` Hilbert interpolation is built in 5.4 |
| 5.4 | PseudodifferentialOperators P1.0 (operator and symbol core) | yes, on `main` (folder unchanged by the pull request) | yes | P1.0 constructs differential operators between bundles with the order filtration, principal symbols, density transposes and formal adjoints; none of it needs the general calculus or P1.1 |

- Origin of the change: of the nine added lines, eight are the text of `main` (its relabelling of supplier citations) arriving through the merge; the folder's change against `main` is still the seven hunks of the previous review (3.5a, 4.2a, K6.0, the Dependencies, scope and reference sentences), 148 insertions and 8 deletions.
- Supplier at this head: `TauCetiRoadmap/SmoothBundlesConnections/README.md` is identical to `main`; its layers are "Layer 1" to "Layer 7" with sections B1.0–B6.6, so both forms of citation resolve.
- Library declarations opened at the pin: 3 (`TauCeti.differentiableOn_cauchyTransform_compl_tsupport`; Tau Ceti's `curvatureOperator` in `TauCeti/Geometry/Manifold/VectorBundle/CovariantDerivative/Curvature/Basic.lean`; Mathlib's `CovariantDerivative.torsion`).
- Cross-roadmap citations resolved: 10 (table above). Consumers of §§3.5a and 4.2a at this head still cite them (SingularHermitianMetricsAndL2Methods, ComplexComparisonPartII).
- Dependency check: `depcheck: 36 roadmaps, 152 edges, 0 problem(s)`. No upward or cyclic supplier.
- Automatic checks: all passed at this head. Elaboration of `Suggested.lean`: 27 `sorry` warnings, nothing else; no declaration changed, so no signature was compared again and no padding probe was needed.
- The pull request's text: the description's sentence on this roadmap ("ComplexKahlerGeometry gains §3.5a … and §4.2a …; its K6.0 takes Nakano positivity from §4.2a") agrees with the head; the relabelled citations are `main`'s and need no mention.
- Seeded sample: 1.3, 4.2, 4.3 and 4.4 fall in the changed passages only through their `*Needs:*` lines, which carry no source locator; no source was reopened.

Overlap check: read ComplexComparisonPartII, SmoothBundlesConnections, RealAnalyticGeometry; ComplexComparisonPartII uses the `∂̄`-extension and the sub-bundle curvature as a consumer, owner ComplexKahlerGeometry (§§3.5a, 4.2a); nothing else shared. Of the open pull requests reported as conflicting, the three whose copy of this README I read either leave it as on `main` or differ from `main` in one `*Needs:*` line of 2.5 that this pull request does not change; none touches 3.5a, 4.2a or K6.0.

Source independence: changed passages only; the changed passages are eight `*Needs:*` lines with no source text, 0 passages to compare; largest share of locators as in the previous review (demailly-agbook); contents not compared (no layer added, removed or reordered).

Research link: 3.5a and 4.2a are inputs of Skoda's division theorem (Skoda 1972) and Demailly's `L²` estimates for semipositive bundles (Demailly 1982); 4.2a(b) is Griffiths' curvature of Hodge bundles (Griffiths 1970). Rests on the README's citations and the sources read.

## Not verifiable

- Griffiths 1969 (in the Kodaira volume): no legal open copy found; it is cited without a locator (N01) and no stated result rests on it alone.

Automatic checks set aside as false positives: of the two names the citation resolver could not find, `TauCeti.Analysis.Distribution.DeltaSeries` is a module path that exists at the pinned Tau Ceti, not a declaration (the other is C01).

## Source issues

- none

## For the human reviewers

- The decision that published theorems of the family live in the general roadmaps was applied: §§3.5a and 4.2a state in full what SingularHermitianMetricsAndL2Methods now cites; nothing beyond it was found in this folder.
