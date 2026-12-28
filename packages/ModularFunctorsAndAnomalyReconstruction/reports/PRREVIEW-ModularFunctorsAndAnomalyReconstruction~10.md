# Review of ModularFunctorsAndAnomalyReconstruction (pull request #6794 at 03c5028)
**Verdict:** accepted

**Summary.** Accepted: the previous finding is repaired. Section 5.4 now identifies the weight-zero Andersen–Ueno S lift with the inverse normalized categorical matrix H⁻¹, with entries S̃_(i*,j)/D, and §6.1 adds the pointed ℤ/3 computation that separates H from H⁻¹; every identity was recomputed and holds. There are two small corrections (the solid-torus core is said to run along the meridian α; the supplier-contract paragraph does not list the newly cited section) and no format note, none blocking. Nothing is left for a human to decide beyond the final approval.

## C01 — In §5.4 the core of the solid torus cannot be oriented along α, which is its meridian

The new sentence of §5.4 (line 735) defines e_i as “the solid torus whose core, oriented along α, carries the label i”. The same section fixes L=⟨α⟩, and by §0.0 a handlebody state lies in the space of the boundary-kernel Lagrangian, so α bounds a disc in that solid torus and the core is parallel to β. This is also what Z(T̂)=diag(θ_i) requires, since T, with T(β)=β+α, is the Dehn twist about α and only a twist about the meridian is diagonal on the core-label basis. A reader who takes the sentence literally obtains the solid torus with kernel ⟨β⟩, whose states are not in the space at L.

No stated result changes: reversing the core replaces e_i by e_(i*), and S̃_(i*,j*)=S̃_(i,j) leaves Z(Ŝ_AU)=H⁻¹ as it is. Write “whose meridian is α and whose core, oriented along β, carries the label i” (or along −β, whichever the parametrization of §2.2 gives).

## C02 — The supplier-contract paragraph does not list BraidedFusionAndModularData §3.2 and still names only the semion

Sections 5.4 and 6.1 now need BraidedFusionAndModularData §3.2, and §6.1 takes the pointed ℤ/3 category from ConcreteFusionCategories §§2.1–2.2. The paragraph under “From PivotalSpherical and BraidedFusionAndModularData” (lines 895–900) still lists “§§1.1, 2.1–2.2, 3.3” and cites ConcreteFusionCategories “for the semion's pointed braided category”. Add §3.2 (the cubic relation with the inverse twist, used for the comparison (H⁻¹T)³=κH⁻²) and write “the semion's and the ℤ/3 pointed braided categories”.

## Previous findings

- R01 — repaired: §5.4 now states “Z(Ŝ_AU)_(i,j)=S̃_(i*,j)/D, that is, Z(Ŝ_AU)=H⁻¹”, derives it from (ŜT̂)³=c∘Ŝ² with the forward twist, and §6.1 adds the ℤ/3 check (H⁻¹T)³=iC=κH⁻². The repair's one slip is C01.

## Verified sound

H is the normalized categorical matrix S̃/D, C the label duality, X=Z(Ŝ_AU). Pointed examples have q(a)=ζ^(m·a²) on ℤ/n.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.4 X=H⁻¹ has entries S̃_(i*,j)/D | ℤ/3, ℤ/5 (m=1,2), ℤ/7, ℤ/9 | H²=C in all five; H⁻¹=CH; ℤ/3 entry (1,1): ω/√3 for H⁻¹, ω²/√3 for H | agree | none |
| 5.4 row 0 and column 0 of H and H⁻¹ agree | ℤ/3 | both rows (1,1,1)/√3; columns equal since d_(i*)=d_i | agree | none |
| 5.4 forward twist forces the inverse | ℤ/3, ℤ/5 (m=1,2), ℤ/7, ℤ/9 | (H⁻¹T)³=κH⁻² holds in all; (HT)³=κI≠κC=κH² in all | agree | none |
| 5.4 equivalence with the supplier's cubic relation | same five; general algebra | (S̃T⁻¹)³=Δ−S̃² holds in all; inverting gives (TH⁻¹)³=κH⁻², conjugate by T, C commutes with T | agree | none |
| 5.4 "no central scalar turns H into H⁻¹" | ℤ/3 | entrywise ratio H⁻¹/H is ω⁻¹ at (1,1) and 1 at (0,0), so not a scalar | agree | none |
| 5.4 reconstruction formula with X | ℤ/3, ℤ/5, ℤ/7, ℤ/9, semion | T⁻¹(κ⁻¹XTX⁻¹)⁻¹T⁻¹=X for X=H⁻¹ in all | agree | none |
| 6.1 ℤ/3 data | q(a)=ω^(a²) | T=diag(1,ω,ω); b_q=ω^(2ab); Δ+=1+2ω=i√3, Δ−=−i√3; κ=i | agree | none |
| 6.1 ℤ/3 checks | same | (HT)³=iI; κH²=iC; (H⁻¹T)³=iC; T⁻¹(κ⁻¹HTH⁻¹)⁻¹T⁻¹=H⁻¹≠H | agree | none |
| 6.1 semion checks with X | H=2⁻¹ᐟ²[[1,1],[1,−1]], T=diag(1,i) | H⁻¹=H; (XT)³=κX²; reconstruction returns X | agree | none |
| 5.4 definition of e_i | L=⟨α⟩, T(β)=β+α | twist about α diagonal only if α is the meridian; core then parallel to β, not α | mislabel | C01 |
| 5.2 and 5.4 notes on the source | AU p. 14; AU pp. 19–20 | p. 14 prints Ṽ′=V∪{v″} beside (Σ̃″,P̃″,Ṽ″); p. 19 right side has domain Θ^β; p. 20 transports the endomorphism at Θ^α | as described | none |

The rows for untouched statements stand as in the previous review, of 59a224d.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.2 | TauCetiRoadmap.GeometricTopology §§1.7.3, 1.7.2 | this pull request's head, lines 952, 879 | yes | §1.7.3: marked points with projective tangent rays, ordered sewing and its inverse; §1.7.2: mapping classes, Dehn twists, f T_c f⁻¹ = T_{f(c)}; the diff changes only 5.2's source note |
| 5.4 | TauCetiRoadmap.GeometricTopology §9.3.8 | this pull request's head, line 9746 | yes | marked Lego–Teichmüller complex; unchanged since the previous review |
| 5.4 | TauCetiRoadmap.BraidedFusionAndModularData §3.2 | main, line 160 | yes | (ST)³=τ₋S² with T_ii=θ_i⁻¹ and S the trace of the double braiding (Conventions, lines 35–41); τ₋=Σθ_i⁻¹d_i² is this roadmap's Δ− |
| 6.1 | TauCetiRoadmap.BraidedFusionAndModularData §§2.2, 3.2 | main, lines 117, 160 | yes | Verlinde; cubic relation |
| 6.1 | TauCetiRoadmap.ConcreteFusionCategories §§2.1–2.2 | main, lines 144, 158 | yes | pointed category of any pre-metric group (A,q), twist q, S matrix b_q; covers ℤ/2 and ℤ/3 |
| 6.1 | TauCetiRoadmap.PivotalSpherical §8.1 | main, line 539 | yes | unchanged |

- Source locators checked against the text: 3 (AU p. 14, definition of Σ̃″, AU line 724; AU p. 19 composition identity, AU lines 931–933; AU p. 20, AU line 937), plus AU §3 (AU lines 495–507) and Theorem 6.1 (AU lines 817–831) for the roles of α and T. Seeded sample sections touched by the diff: 5.2 (source note only) and 6.1.
- Library declarations opened: 0; the diff changes no Lean statement and the 11 elaborated signatures are as in the previous review.
- Cross-roadmap citations resolved: 6 rows above, on main and at this pull request's head.
- Automatic checks: every worker check passed (the targeted build, the dependency check, the section check, the supplier-gap check); none set aside. Rerun here:

      depcheck: 179 roadmaps, 1067 edges, 0 problem(s)
      sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ReshetikhinTuraevSurgeryInvariants (#6675 at 25ff4f0)
      sections: 0 finding(s) against 8ef1ca21368a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

- Elaboration: `lake env lean` on TauCetiRoadmap/ModularFunctorsAndAnomalyReconstruction/Suggested.lean exited 0 with no diagnostics.
- Pull-request text: the "Latest review repair" paragraph describes this head correctly (H⁻¹, the dualized label, the ℤ/3 example, the two misprints on pp. 14 and 19); nothing outside the folder changed since 59a224d; the diff outside the pull request's own folders is empty; `core = true` is present; no unit of this folder changes a fingerprint.
- Filed text: none found.

Overlap check: the scope readings of TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, GradedCentresAndHQFTComparison, TuraevViroStateSum, TopologicalQuantumFieldTheories, DiagrammaticCoherence, BraidedFusionAndModularData and GaugeQuiltFieldTheory stand as in the previous review; the change adds no object. The categorical S and T matrices and their cubic relation stay with BraidedFusionAndModularData (§3.2 now cited), the pointed examples with ConcreteFusionCategories, and the geometric-to-categorical identification with this roadmap.

Source independence: changed passages only; 3 passages compared with 1 source (AU pp. 14, 19–20), none shared; AP retains the largest locator share as in the previous review; no layer added, removed or reordered, so the arrangement was not compared again.

Research link: AP constructs modular functors from modular tensor categories and develops duality/unitarity; AU uses genus-zero determination to compare conformal-field-theory and Reshetikhin–Turaev modular functors. These are research results in quantum topology, with BK's marking coherence and GM's central-extension geometry as inputs (AP Introduction; AU Introduction, pp. 1–5).

Scope: mainstream mathematics — AP, Travaux Mathématiques 25 (2017), verified in Aarhus's publication record; AU, Quantum Topology 3 (2012), EMS; BK, Transformation Groups 5 (2000), Bakalov's publication list; GM, Forum Mathematicum 25 (2013), arXiv journal reference. The targets concern topology and tensor categories.

## Filed text

Filed text: none found.

## Not verifiable

- The Hopf-link evaluation Z(Ŝ_AU)_(i,j)=S̃_(i*,j)/D itself is a target of §5.4 and was not derived from the surgery construction here; it was checked through the relations it must satisfy and on the pointed examples.
- The previous limitations on the published AU version, EGNO §8.27.9, Kashiwara–Schapira Theorem A.3.2, and Turaev's and Walker's proofs remain; this re-review used the cited AU arXiv v1.

## Source issues

- **Misprint** in AU at §4, the construction preceding Definition 4.1, printed p. 14: the source says the tangent-direction set of the second factorization component is Ṽ′=V∪{v″}; it should be Ṽ″=V∪{v″}, as the triple defining that component uses; affects nothing.
- **Misprint** in AU at the proof of Theorem 1.1, printed p. 19: the source says a morphism Θα→Θβ equals a composite whose domain is Θβ; it should be the endomorphism at Θα expressed as Id:Θβ→Θα after S:Θα→Θβ; affects the proof.

## For the human reviewers

- none
