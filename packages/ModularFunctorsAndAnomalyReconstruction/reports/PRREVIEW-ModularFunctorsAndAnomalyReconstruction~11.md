# Review of ModularFunctorsAndAnomalyReconstruction (pull request #6794 at 482eb31)
**Verdict:** accepted

**Summary.** Accepted: both previous small corrections are repaired, and the changes introduce no finding. There are no remaining small corrections or format notes. The fingerprint classification could not be verified because the head conflicts with its merge branch; human final approval remains separate.

## Previous findings

- R01 — repaired: the previously accepted inverse-matrix repair remains unchanged: §5.4 states Z(Ŝ_AU)=H⁻¹, and §6.1 retains the non-self-dual ℤ/3 check.
- C01 — repaired: §5.4, lines 735–739, now specifies meridian α and core oriented along β, consistent with L=⟨α⟩ and the meridional Dehn twist.
- C02 — repaired: the supplier contract, lines 896–903, includes BraidedFusionAndModularData §3.2 and both pointed categories from ConcreteFusionCategories §§2.1–2.2.

## Verified sound

Write A=S̃, H=A/D, X=H⁻¹, C(a)=−a and ω=exp(2πi/3). The matrix products below were computed exactly using ω²+ω+1=0 and i²+1=0.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| §5.4 meridian α, core β | Solid torus D²×S¹, H₁(∂M)=ℤ² | Inclusion (a,b)↦b; α↦0, β↦1; kernel=ℤα=L; Tα=α, Tβ=β+α | consistent | C01 repaired |
| §5.4 core orientation and dual labels | ℤ/3, simultaneous core reversal | CXC=X; X₁₁=ω/√3, H₁₁=ω²/√3; reversing both labels preserves X | consistent | none |
| Supplier contract: inverse-twist cubic relation | Semion; ℤ/3 | (AT⁻¹)³=Δ−A²: semion 2(1−i)I; ℤ/3 −3(1+2ω)C on both sides | agree | C02 repaired |
| Supplier contract: semion data and anomaly | q(s)=i, d=(1,1) | b(s,s)=−1; D²=2; Δ±=1±i; Δ+Δ−=2; κ=(1+i)/√2; (XT)³=κI=κX² | agree | C02 repaired |
| Supplier contract: ℤ/3 data and anomaly | q(a)=ω^(a²), d=(1,1,1) | b(a,b)=ω^(2ab); D²=3; Δ±=±(1+2ω); Δ+Δ−=3; κ=i; (XT)³=iC=κX² | agree | C02 repaired |

The rows for untouched statements stand as in the previous review, of 03c5028.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | TauCetiRoadmap.GeometricTopology §9.3.8 | this head, README.md:9746 | yes | Marking moves, their relations and coherence; unchanged. |
| 5.4 | TauCetiRoadmap.BraidedFusionAndModularData §3.2 | main, README.md:160 | yes | Cubic relation uses the inverse twist; §5.4 converts it to the forward twist. |
| Supplier contract | BraidedFusionAndModularData §§1.1, 2.1–2.2, 3.2–3.3 | main, README.md:74, 110, 117, 160, 176 | yes | Trace, square, Verlinde and modular relations; §3.3 supplies the general characteristic-zero field statements. |
| Supplier contract | ConcreteFusionCategories §§2.1–2.2 | main, README.md:144, 158 | yes | Actual pre-metric categories, dimension-one pivotal structure, twist q and S=b_q. |
| 6.1 | TauCetiRoadmap.BraidedFusionAndModularData §§2.2, 3.2 | main, README.md:117, 160 | yes | Verlinde and cubic relation in the stated conventions. |
| 6.1 | TauCetiRoadmap.ConcreteFusionCategories §§2.1–2.2 | main, README.md:144, 158 | yes | Covers both pointed examples over ℂ. |
| 6.1 | TauCetiRoadmap.PivotalSpherical §8.1 | main, README.md:542 | yes | Actual twisted graded-module category; unchanged. |

- Source locators checked: 4 — AU §3, printed pp. 10–11, and Theorem 6.1, printed p. 17; AP §§7.2.1–7.2.2, printed pp. 18–19. Seeded sample affected: §5.4; dependent §6.1 calculations checked above.
- Library declarations newly opened: 0; no Lean declaration changed. The 11 supplied elaborated signatures remain unchanged; there are no admitted theorem bodies requiring a new one-tactic probe.
- Cross-roadmap citations resolved: the seven rows above; no new supplier or object is introduced.
- Automatic checks: all worker checks passed, including the targeted build, dependency check, section check and supplier-gap check; none set aside. Independent reruns are recorded below.
- Elaboration: `lake env lean` on `TauCetiRoadmap/ModularFunctorsAndAnomalyReconstruction/Suggested.lean` exited 0 with no diagnostics.
- Pull-request text: “These are editorial corrections: the mathematical targets, Lean prototypes and open #6675 supplier dependency are unchanged” agrees with this head; its latest-repair paragraph records both edits. The outside-folder diff is empty after the authorized exclusions; `core = true` is present.
- Filed text: none found.

```text
depcheck: 165 roadmaps, 1107 edges, 0 problem(s)
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ReshetikhinTuraevSurgeryInvariants (#6675 at 25ff4f0)
sections: 0 finding(s) against 8ef1ca21368a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

Overlap check: the previous scope readings of TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, GradedCentresAndHQFTComparison, TuraevViroStateSum, TopologicalQuantumFieldTheories, DiagrammaticCoherence and GaugeQuiltFieldTheory stand. BraidedFusionAndModularData and ConcreteFusionCategories were reread: categorical matrix identities belong to the former, pointed categories to the latter, geometric identification and anomaly computations here. The changes add no object.

Source independence: changed passages only; 2 passages compared: the core/meridian passage with 2 sources (AU and AP) at the locators above, and the supplier paragraph against its two supplier roadmaps; no copied expression or reused source material found. AP retains the largest locator share from the previous review; no layer changed, so arrangement was not compared again.

Research link: AP constructs modular functors from modular tensor categories and develops duality/unitarity; AU uses genus-zero determination to compare conformal-field-theory and Reshetikhin–Turaev modular functors. These are research results in quantum topology, with BK's marking coherence and GM's central-extension geometry as inputs (AP Introduction; AU Introduction, pp. 1–5).

Scope: mainstream mathematics — AP, Travaux Mathématiques 25 (2017), verified in Aarhus's publication record; AU, Quantum Topology 3 (2012), EMS; BK, Transformation Groups 5 (2000), Bakalov's publication list; GM, Forum Mathematicum 25 (2013), arXiv journal reference. The targets concern topology and tensor categories.

## Filed text

Filed text: none found.

## Not verifiable

- Fingerprint classification: no report could be made because the head conflicts with its merge branch; the record's kinds were not assessed.
- The Hopf-link identification remains checked by its relations and examples, not independently derived from surgery in this incremental review.
- The previous limitations on the published AU version, EGNO §8.27.9, Kashiwara–Schapira Theorem A.3.2, and Turaev's and Walker's proofs remain; the source checks here used the supplied AU and AP preprints.

## Source issues

- none

## For the human reviewers

- none
