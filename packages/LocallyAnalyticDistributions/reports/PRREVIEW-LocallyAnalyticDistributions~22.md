# Review of LocallyAnalyticDistributions (pull request #7285 at de2081b)
**Verdict:** accepted

**Summary.** Accepted: the eight changed lines repair the dependency summaries and the Dirichlet consumer citation without changing any mathematical target. One small correction from the previous review remains in untouched text; there are no blocking findings or format notes. Nothing requires a separate human decision beyond final approval.

## C01 — The CompactOperators citations in §4.16 still need their supplier's name

The prerequisites for local Fredholm windows remain ambiguous in `TauCetiRoadmap/LocallyAnalyticDistributions/README.md`, line 2364: “§4.1–§4.3 (finite fibre slope bands and field factorization), §3.4 (Riesz decomposition from coprime factors)”. These are CompactOperators' sections, not this roadmap's sections with those numbers. `TauCetiRoadmap/CompactOperators/README.md`, lines 872 and 940–984, supplies precisely the decomposition and scalar slope factors used here. Write `CompactOperators §§1.5, 1.7, 3.4 and 4.1–4.3`, and extend `CompactOperators Layers 0–3` to `Layers 0–4` in the Layer 4 Dependencies paragraph, line 2516. This is the previous C03, in text unchanged since that review, and remains nonblocking.

## Previous findings

The previous report had no blocking findings.

- C01 — repaired: line 872 adds §0.0; line 1119 retains §1.4; line 1329 retains §§1.2–1.3. These agree with the corresponding layers' Needs lines.
- C02 — repaired: line 2520 now names “Amice, distribution operations and character evaluation, §§1.1–1.4 and 3.1–3.2”, matching DirichletPadicLFunctions' supplier contract, line 1809.
- C03 — not repaired: line 2364 still leaves the CompactOperators name implicit before §§4.1–4.3 and §3.4; line 2516 still lists Layers 0–3. Carried as C01 above.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §1.3 external product, using the restored §0.0 prerequisite | λ=μ=dδ₀ over ℚ₃; test xy and x² | (λ⊠μ)(xy)=1·1=1; mixed derivative=1. On x²: 0·0=0; mixed derivative=0. | agrees | none |
| §4.16 slope factors cited in C01 | U=diag(1,3) over ℚ₃; cutoff 1/2 | det(1−TU)=1−4T+3T²=(1−T)(1−3T); slopes 0,1; selected degree=rank=1. | supplier's finite-band calculation agrees | clarify citation only |
| Layer 1 dependency summary | earlier own sections named by Needs | summary {0.0,0.1,0.3}; Needs {0.0,0.1,0.3}; symmetric difference ∅ | agrees | previous C01 repaired |
| Layer 2 dependency summary | own inputs from Layers 0–1 | summary {0.3,1.4}; Needs {0.3,1.4}; §1.1 occurs zero times | agrees | previous C01 repaired |
| Layer 3 dependency summary | own inputs from earlier layers | summary {0.3,1.2,1.3}; Needs {0.3,1.2,1.3}; §§1.1,1.4 occur zero times | agrees | previous C01 repaired |
| Dirichlet consumer citation | listed distribution/character inputs | head {1.1,1.2,1.3,1.4,3.1,3.2}; consumer contract same six sections; symmetric difference ∅ | agrees | previous C02 repaired |

Untouched statement checks stand as in the previous review of `c60d14a`.

The supplier references retained in the three changed Dependencies paragraphs resolve on main:

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| Layer 1 Dependencies | RestrictedPowerSeries §§7.1 and 2.1 | yes | yes | Open-disc algebra and convergent evaluation; lines 1214–1250 and 452–474. |
| Layer 1 Dependencies | PadicMeasuresIwasawaAlgebras Layer 2 and §3.1 | yes | yes | Bounded Amice operations and pseudomeasures; lines 892–924 and 1793–1869. |
| Layer 1 Dependencies | PadicFunctionalAnalysis §4.7 | yes | yes | Unbounded Amice bijection, masses and convolution; lines 1124–1171. |
| Layer 1 Dependencies | PadicLocalLanglandsForGL2Qp §0.1 | yes | yes | Strong dual, analytic pullback and convolution; lines 45–59. |
| Layer 2 Dependencies | PadicMeasuresIwasawaAlgebras Layers 0 and 2 | yes | yes | Bounded measures and Amice calculus; lines 176–200 and 892–924. |
| Layer 3 Dependencies | PhiGammaModulesAndIwasawaCohomology §§2.7 and 2.8 | yes | yes | Compact character spaces, scalar Mellin and relative Γ rings; lines 1093–1184. |
| Layer 3 Dependencies | PadicMeasuresIwasawaAlgebras §§3a.1 and 3.1 | yes | yes | Unit-character components and clearing numerators; lines 2028–2067 and 1827–1869. |
| Layer 3 Dependencies | AdicSpaces §§0.5, 5.1 and 5.3 | yes | yes | Restricted series, open subspaces and gluing; Completed/AdicSpaces/README.md, lines 233–250 and 639–666. |
| Layer 3 Dependencies | AdicSpacesPartII §§R1.1 and R1.7 | yes | yes | Rigid carriers, sections and rigid–adic comparison; lines 8484–8500 and 9793–9838. |

- Source locators checked: 0; no locator or sampled mathematical target changes. The sample was checked for intersection with the diff; the new §0.0 reference supplies the projective limit used in §1.3.
- Library declarations opened: `AbstractMeasure.amiceTransform`, Mathlib/NumberTheory/Padics/Measure/AmiceTransform.lean:77; `PadicInt.mahlerEquiv`, Mathlib/NumberTheory/Padics/MahlerBasis.lean:353; `LocallyConstant`, Mathlib/Topology/LocallyConstant/Basic.lean:217.
- Supplier references: 17 section/layer references in seven roadmaps, plus the Dirichlet consumer contract and the CompactOperators sections behind C01.
- Record and fingerprints: all 35 classified units are editorial; against the merge base and current main, only five bookkeeping paragraphs change, with no changed hypothesis, conclusion, section id or Lean declaration. `core = true` is present.
- Dependency output: `depcheck: 55 roadmaps, 189 edges, 0 problem(s)`. Section output: `sections: 0 finding(s) against d02102314ffe (CYCLE, UNRESOLVED and HELD block)`.
- Automatic gate: all folder-specific checks pass; the standalone rerun reports seven excluded sibling-folder changes, addressed below. The targeted module build succeeds (with four admitted-theorem warnings and a Mathlib module-system advisory); direct elaboration succeeds with only four `sorry` warnings.
- PR description: the title and prose describe this citation-only revision; the retained curve comparison is explicit in ProetaleCohomologyOfPAdicCurvesAndTowers §4.3, line 453. No unlisted outside change was found.

Overlap check: read CompactOperators, PadicFunctionalAnalysis and RestrictedPowerSeries on main; operator slope factors belong to CompactOperators, the unbounded Amice bijection to PadicFunctionalAnalysis, and open-disc coefficient algebra to RestrictedPowerSeries. The changed text imports these objects and adds none; the overlap listing reports no conflicting open revision.

Source independence: changed passages only: the four changed paragraphs contain section and consumer references, with no source locator or source-derived prose; 0 passages compared with 0 external sources. No layer was added, removed or reordered, so arrangement and locator shares were not re-audited.

Research link: the roadmap supplies the Amice and Mellin transforms, admissible distributions and Fredholm theory in families behind non-ordinary p-adic L-functions and eigenvarieties (Colmez 2010; Pollack–Stevens 2011; Coleman 1997; Buzzard 2006; Urban 2011); this rests on the README's summary, consumers and references.

Scope: mainstream mathematics — the change adds no section, target or source, so it passes as a revision; headline sources as the README lists them, venues not checked again: Colmez, Astérisque 330 (2010); Coleman, Invent. Math. 127 (1997); Serre, Publ. Math. IHÉS 12 (1962); Urban, Ann. of Math. 174 (2011).

## Not verifiable

- The description's transitive prerequisite counts (1,340→485 and 1,436→996) were not independently recomputed.
- Ownership against open pull requests was checked through the supplied overlap listing; no new object or ownership claim was introduced.

Automatic checks set aside as false positives: the standalone gate treats changes to ColemanIntegration, ModularSymbolsPadicLFunctions, OverconvergentAutomorphicForms, PadicDifferentialEquationsAndRigidCohomology, PadicFamilies, PhiGammaModulesAndIwasawaCohomology and VectorBundlesAndIsocrystalsPartII as extraneous supplier edits; all seven are expressly included folders of this pull request and receive separate reviews.

## Source issues

- none

## For the human reviewers

- none
