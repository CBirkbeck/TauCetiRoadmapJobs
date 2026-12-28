# Review of ModularFunctorsAndAnomalyReconstruction (pull request #6794 at b8c1963)
**Verdict:** accepted

**Summary.** Accepted: the 17 changed lines only complete the supplier contracts, and every section they add is cited by a `*Needs:*` line and exists in its supplier with the content used. There are no findings, no small corrections and no format notes; the previous review left none open. Nothing is left for a human to decide beyond the final approval.

## Previous findings

- none: the previous report (of `482eb31`) raised no finding, small correction or format note. Its one unverifiable item, the fingerprint classification, is settled at this head: no unit of this folder changes fingerprint.

## Verified sound

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| Contract "From AlgebraicTopology": surface Poincaré duality for §0.2's sewn Lagrangian | S² sewn at two points to T², L=0 | H₁(T²)=ℤ²; L_sewn=⟨seam⟩, rank 1 = ½·2; seam·seam=0, seam·dual=1, so isotropic and maximal | Lagrangian | none |
| Contract "From AlgebraicTopology": intersection form for §0.0's signature comparison | Σ=T², λ₁=⟨α⟩, λ₂=⟨β⟩, λ₃=⟨α+β⟩; and λ₁=λ₂=λ₃ | Triples a+b+c=0: x(α,β,−α−β), form x²(α·β), rank 1, signature ±1; W has H₂ of rank 1, form ⟨±1⟩. Equal case: both sides 0 | agree up to the pinned sign | none |
| Same contract: the relative form of duality is the one cited | D² | H⁰(D²)=R ≅ H₂(D²,S¹)=R, whereas H₂(D²)=0; AlgebraicTopology §6.4 states both relative isomorphisms | cited section covers the use | none |
| Contract: PivotalSpherical §8.1 for twisted pointed categories (§6.1) | semion, ℤ/3 | semion q(s)=i, q(s)²=−1≠1 forces the nontrivial class of H³(ℤ/2,ℂˣ)=ℤ/2; ℤ/3 with q(a)=ω^(a²), q(1)³=1, trivial cocycle | both are `VecTwisted` instances | none |
| Contract "From GeometricTopology" lists every cited section | all `*Needs:*` lines | Cited: 1.1, 1.7, 1.7.2, 1.7.3, 5.2, 9.1, 9.3.8 (7); listed: the same 7 | complete | none |

The rows for untouched statements stand as in the previous review, of `482eb31`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 0.0 | TauCetiRoadmap.GeometricTopology §1.7 | this head, `### 1.7 Compact smooth surfaces` | yes | Classification and smooth structures of compact surfaces. |
| 5.2, 5.3 | TauCetiRoadmap.GeometricTopology §1.7.2 | this head, `### 1.7.2 Mapping class groups of compact surfaces and Dehn twists` | yes | Mod(F) fixing the boundary pointwise, Dehn twists about two-sided circles. |
| 0.0 | TauCetiRoadmap.GeometricTopology §5.2 | this head, `### 5.2 Dehn filling and surgery` | yes | Slopes, framings, filling, and surgery on a framed sphere with integral Dehn surgery as a case. |
| 0.0, 2.2, 2.3 | TauCetiRoadmap.GeometricTopology §§1.1, 9.1 | this head, `### 1.1 Smooth collars`, `### 9.1 Handlebodies and Heegaard splittings` | yes | Unchanged citations, now also in the contract. |
| 0.0, 0.2 | TauCetiRoadmap.AlgebraicTopology §§6.3–6.4 | main, `### 6.3 Homological orientation and fundamental classes`, `### 6.4 Poincaré–Lefschetz duality` | yes | §6.4 has closed duality and both relative isomorphisms with boundary. |
| 6.1 | TauCetiRoadmap.PivotalSpherical §8.1 | main, `### 8.1 The category` | yes | `VecTwisted R G ω` for a normalized 3-cocycle. |
| 6.1 | TauCetiRoadmap.ConcreteFusionCategories §§2.1–2.2 | main, `### 2.1`, `### 2.2` | yes | Unchanged; the contract heading now names the roadmap. |

- Supplier sections opened: 9 (GeometricTopology §§1.1, 1.7, 1.7.2, 5.2, 9.1 at this head; AlgebraicTopology §§6.3, 6.4, PivotalSpherical §8.1, ConcreteFusionCategories §§2.1–2.2 on main). All `*Needs:*` lines (27) were read against the contract: every cited supplier section is listed, none is listed that is not cited.
- Source locators: none in the changed passages; the seeded sample does not fall in them.
- Library declarations newly opened: 0; no Lean statement changed, and the 11 elaborated signatures are those of the previous review.
- Automatic checks: all passed at this head (targeted build, dependency check, section check, supplier-gap check); none set aside. Reruns below.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ModularFunctorsAndAnomalyReconstruction/Suggested.lean` exited 0 with no diagnostics.
- Pull request text: the paragraph "Latest review repair" names exactly the four edits of the diff (GeometricTopology §§1.7, 1.7.2, 5.2; PivotalSpherical §8.1; the AlgebraicTopology subsection; the heading naming ConcreteFusionCategories) and agrees with the head. The diff outside the folder is empty after the pull request's own folders and record; `core = true` is present. No unit of this folder changes fingerprint.
- Filed text: none found.

```text
depcheck: 164 roadmaps, 1103 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ReshetikhinTuraevSurgeryInvariants (#6675 at 25ff4f0)
sections: 0 finding(s) (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: the previous scope readings of TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, GradedCentresAndHQFTComparison, TuraevViroStateSum, TopologicalQuantumFieldTheories, DiagrammaticCoherence, BraidedFusionAndModularData and InstantonFloerTheory stand; the change adds no object, so nothing new is shared. AlgebraicTopology owns fundamental classes and Poincaré–Lefschetz duality, GeometricTopology the surfaces, mapping class groups and surgery; this roadmap only cites them.

Source independence: changed passages only; 3 passages compared (the GeometricTopology, AlgebraicTopology and PivotalSpherical contract sentences) with 0 sources, since they cite roadmaps and no source; none shared. AP retains the largest locator share from the previous review; no layer was added, removed or reordered, so the arrangement was not compared again.

Research link: AP constructs modular functors from modular tensor categories and develops duality/unitarity; AU uses genus-zero determination to compare conformal-field-theory and Reshetikhin–Turaev modular functors. These are research results in quantum topology, with BK's marking coherence and GM's central-extension geometry as inputs (AP Introduction; AU Introduction, pp. 1–5).

Scope: mainstream mathematics — AP, Travaux Mathématiques 25 (2017), verified in Aarhus's publication record; AU, Quantum Topology 3 (2012), EMS; BK, Transformation Groups 5 (2000), Bakalov's publication list; GM, Forum Mathematicum 25 (2013), arXiv journal reference. The targets concern topology and tensor categories.

## Filed text

Filed text: none found.

## Not verifiable

- The previous limitations on the published AU version, EGNO §8.27.9, Kashiwara–Schapira Theorem A.3.2, and Turaev's and Walker's proofs remain; this incremental review opened no source.

## Source issues

- none

## For the human reviewers

- none
