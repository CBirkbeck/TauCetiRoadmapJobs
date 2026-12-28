# Review of ModularFunctorsAndAnomalyReconstruction (pull request #6794 at 59a224d)

**Verdict:** needs changes

**Summary.** One finding remains in the replacement categorical comparison: with forward twists, the geometric S lift cannot act by the supplied categorical S matrix on non-self-dual labels. The previous weight correction is repaired, and the semion identities pass, but a pointed ℤ/3 example distinguishes S from S⁻¹. There are no small corrections or format notes, and no question requiring a human decision.

## R01 (P1) — The forward-twist convention requires the inverse normalized categorical S matrix for the geometric S lift

The identification in §5.4, README lines 733–735, asks for incompatible matrices for the same weighted mapping-class action. It says to identify “Z(Ŝ_AU) with the normalized categorical S-matrix”, immediately after requiring (ŜT̂)³=c∘Ŝ². With the forward twist used by Conventions and §6.1, these assertions disagree outside the self-dual-label examples.

Take the actual pointed category supplied by ConcreteFusionCategories §§2.1–2.2, with group ℤ/3 and q(a)=ω^(a²), where ω=exp(2πi/3). Its §2.2, lines 165–168, supplies dimensions 1, twist q and categorical matrix b_q. Thus D=√3, κ=(1+2ω)/√3=i, T=diag(1,ω,ω), and the normalized categorical matrix is H_ab=ω^(2ab)/√3. Exact multiplication using ω²+ω+1=0 gives

    H²=C,    (HT)³=iI,    κH²=iC,

where C sends a to −a. At entry (1,1), the two sides of the required cubic relation are i and 0. The same computation in the repaired reconstruction formula gives

    T⁻¹(κ⁻¹HTH⁻¹)⁻¹T⁻¹=H⁻¹ ≠ H.

Their (1,1) entries are respectively ω/√3 and ω²/√3. This is also why BraidedFusionAndModularData explicitly uses inverse twists with its categorical S (Conventions, lines 35–41; §3.2). The semion test cannot detect the distinction: its H equals H⁻¹.

Keep the geometric weight calculations and the forward-twist convention. Replace the categorical identification by the inverse normalized categorical S, equivalently H_(i*,j), and specify which Hopf-link label is dualized by the boundary parametrizations. Then (H⁻¹T)³=κ(H⁻¹)², and the source's subsequent inverse sewing identification is consistent. Add the ℤ/3 computation beside the semion Check so that the categorical S and the geometric S lift cannot again be conflated. No central scalar adapter repairs this label-duality error.

## Previous findings

- R01 — repaired: §5.4 now gives Ŝ_AU=([S],0), ŜT̂Ŝ⁻¹=c∘T̂′ and Z(T̂′)=κ⁻¹Z(Ŝ)Z(T̂)Z(Ŝ)⁻¹; §6.1 reconstructs H correctly for the semion. The replacement's general categorical identification has the distinct defect above.

The previous N01 is repaired: §5.4 now explicitly needs §0.1.

## Verified sound

Here H denotes the normalized categorical matrix; C is label duality. Matrix indices in the ℤ/3 rows are 0,1,2.

| statement | instances tried | values computed on each side | result | change |
|---|---|---|---|---|
| 5.4 underlying S and T′ relations | α=(1,0), β=(0,1) | T′=[[1,0],[−1,1]]; T⁻¹T′⁻¹T⁻¹=[[0,−1],[1,0]]=S | agree | none |
| 5.4 zero-weight reconstruction | same homology action, L=⟨α⟩ | both composition corrections 0; product=(S,0)=Ŝ | agree | none |
| 5.4 conjugation correction | lines α−β, β, α | μ=−1; conjugation=(T′,1)=c∘T̂′ | agree | none |
| 5.4 weighted cubic relation | same S,T,L | (ŜT̂)³=(−I,1); Ŝ²=(−I,0); c∘Ŝ²=(−I,1) | agree | none |
| 5.4 categorical S identification | pointed ℤ/3, q(a)=ω^(a²) | H²=C; (HT)³=iI versus iC; entry (1,1): i versus 0 | false | R01 |
| 5.4 categorical reconstruction | same pointed ℤ/3 | reconstruction=H⁻¹; entry (1,1): ω/√3 versus ω²/√3 | false identification | R01 |
| 5.4 inverse sewing transport | AU proof of Theorem 1.1; order-three linear comparison Q=[[0,−1],[1,−1]] | A⁻¹EA=Q⁻¹=[[-1,1],[-1,0]]; inversion returns Q, not Q⁻¹ | inverse retained correctly | none |
| 5.4 Hopf vacuum row | pointed ℤ/3; semion | H_0i=(H⁻¹)_0i=1/√3; semion row=(1/√2,1/√2) | row does not distinguish inverses | R01 |
| 6.1 corrected semion second twist | H=2⁻¹ᐟ²[[1,1],[1,−1]], T=diag(1,i) | κ⁻¹HTH⁻¹=2⁻¹ᐟ²[[1,−i],[−i,1]]; reconstruction=H | agree | none |
| 6.1 semion cubic and central weight | same H,T, κ=(1+i)/√2 | (HT)³=κI=κH²; conjugated twist carries weight +1 | agree | none |
| 5.4–6.1 trivial specialization | Vec, D=1 | κ=H=T=T′=1; reconstruction=1 and cubic=1 | agree | none |

The rows for untouched statements stand as in the previous review, of 51ce149.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | TauCetiRoadmap.GeometricTopology §9.3.8 | PR head, line 9746 | yes | marking moves and boundary relations; weights belong to this roadmap's §0.1 |
| 6.1 | TauCetiRoadmap.BraidedFusionAndModularData §2.2 | main, line 117 | yes | Verlinde and fusion diagonalization |
| 6.1 | TauCetiRoadmap.ConcreteFusionCategories §§2.1–2.2 | main, lines 144, 158 | yes | actual pointed categories, q, b_q, dimensions and twists |
| 6.1 | TauCetiRoadmap.PivotalSpherical §8.1 | main, line 539 | yes | pointed category over a commutative ring |

- Sources reopened: AU Remark 2.2, Definition 2.5 (p. 6), equation (2) (p. 11), Theorem 6.1 and proof (p. 17), proof of Theorem 1.1 (pp. 19–20), and Theorem 3.1; AP §7.2.2 (pp. 18–19). Seeded sections affected: 5.4 and 6.1.
- Library declarations newly opened: 0; all 11 elaborated signatures were read against the unchanged Lean file. No Lean statement or binder changed; no admitted declaration requires a new one-tactic probe.
- Cross-roadmap citations resolved: 4 groups in the table; the inverse-twist convention was also read in BraidedFusionAndModularData Conventions and §3.2. Internal needs §§0.1 and 3.3–3.4 supply composition and the weight action; §5.5 still consumes reconstructed sewing maps.
- Automatic checks: all worker checks passed, including the targeted build, dependency, section and supplier-gap checks; none set aside. Independent dependency and section outputs appear below.
- Elaboration: lake env lean on TauCetiRoadmap/ModularFunctorsAndAnomalyReconstruction/Suggested.lean exited 0 with no diagnostics. Exact rational/cyclotomic probes verified the lift and pointed-category calculations.
- Pull-request text: the latest-repair paragraph accurately describes the semion repair and inverse sewing identification. Outside-folder diff after the authorized exclusions is empty; the worktree remains unchanged; core = true is present; this folder changes no base-unit fingerprint.
- Filed text: none found.

    depcheck: 179 roadmaps, 1067 edges, 0 problem(s)
    sections: citations of roadmaps not on main read against the head of the open pull request that adds each: ReshetikhinTuraevSurgeryInvariants (#6675 at 25ff4f0)
    sections: 0 finding(s) against 8ef1ca21368a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)

Overlap check: the scope readings of TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, GradedCentresAndHQFTComparison, TuraevViroStateSum, TopologicalQuantumFieldTheories, DiagrammaticCoherence, BraidedFusionAndModularData and GaugeQuiltFieldTheory stand as in the previous review. The repair adds no ownership boundary: categorical matrices remain BraidedFusionAndModularData's, pointed examples ConcreteFusionCategories', and the geometric/categorical adapter this roadmap's. ReshetikhinTuraevSurgeryInvariants was reopened at #6675; it retains closed-link invariants.

Source independence: changed passages only; 5 passages compared with 2 sources (AU and AP), with no copied prose found. AP retains the largest locator share as in the previous review. No layer was added, removed or reordered, so arrangement was not compared again.

Research link: AP constructs modular functors from modular tensor categories and develops duality/unitarity; AU uses genus-zero determination to compare conformal-field-theory and Reshetikhin–Turaev modular functors. These are research results in quantum topology, with BK's marking coherence and GM's central-extension geometry as inputs (AP Introduction; AU Introduction, pp. 1–5).

Scope: mainstream mathematics — AP, Travaux Mathématiques 25 (2017), verified in Aarhus's publication record; AU, Quantum Topology 3 (2012), EMS; BK, Transformation Groups 5 (2000), Bakalov's publication list; GM, Forum Mathematicum 25 (2013), arXiv journal reference. The targets concern topology and tensor categories.

## Filed text

Filed text: none found.

## Not verifiable

- The previous limitations on the published AU version, EGNO §8.27.9, Kashiwara–Schapira Theorem A.3.2, and Turaev's and Walker's proofs remain; this re-review used the cited AU arXiv v1 and AP arXiv text.

## Source issues

- **Misprint** in AU at the proof of Theorem 1.1, printed p. 19: the source says a morphism Θα→Θβ equals a composite whose domain is Θβ; it should be the endomorphism at Θα expressed as Id:Θβ→Θα after S:Θα→Θβ; affects the proof.

## For the human reviewers

- none

