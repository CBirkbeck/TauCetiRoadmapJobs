# Review of ModularFunctorsAndAnomalyReconstruction (pull request #6794 at 51ce149)

**Verdict:** needs changes

**Summary.** Changes are needed for one new false statement: the torus-lift paragraph added to §5.4, and the semion Check added to §6.1 for it, assert a central weight-one adapter between the Andersen–Ueno lift of S and the categorical S, and the README's own composition law of §0.1 shows there is none (the missing κ sits in the weight-zero lift of T′, not in S). The previous finding on the dual-label Hermitian factor of §4.3 is repaired, and its new Check is correct. There is one format note; nothing is left for a human to decide.

## R01 (P1) — The weight-zero lift of T′ is not ŜT̂Ŝ⁻¹, so the Andersen–Ueno lift of S needs no weight-one adapter and the semion Check of §6.1 is false

An implementer who follows the new paragraph of §5.4 (README lines 720–731) is asked to prove Ŝ_AU=([S],0) and also that the categorical S-matrix is Z([S],1)=κ·Z(Ŝ_AU), and to carry that κ through the coordinate formula of Andersen–Ueno Theorem 1.2. The first claim is right; the second contradicts it. The Check of §6.1 (lines 780–786) gets its κ⁻¹ by writing Z(T̂′)=HTH⁻¹ for the weight-zero lift T̂′=([T′],0), and that is where the error is.

Computation, in the README's own conventions: the composition law of §0.1, `(g,t)∘(f,s)=(gf,t+s−μ((gf)*L,g*L,L))`, with μ normalised by the Check of §0.0 (for a·b=1 the triple a,b,a+b gives −1), L=⟨α⟩, α·β=1, S(α)=β, S(β)=−α, T(β)=β+α, T′=STS⁻¹ (so T′(α)=α−β and T⁻¹T′⁻¹T⁻¹=S).

- T̂⁻¹(T̂′)⁻¹T̂⁻¹=([S],0): every Maslov term has a repeated line because T fixes L. This is the README's claim and it holds.
- ([S],0)∘([T],0)∘([S],0)⁻¹=([T′],+1): the last composition contributes −μ(⟨α−β⟩,⟨β⟩,⟨α⟩)=+1, three distinct lines. So T̂′=c⁻¹∘ŜT̂Ŝ⁻¹ for any lift Ŝ of S (the central part of Ŝ cancels), and Z(T̂′)=κ⁻¹·HTH⁻¹, not HTH⁻¹.
- (([S],0)∘([T],0))³=([S²],+1) while ([S],0)²=([S²],0); with Z([T],0)=T=diag(1,i) and (HT)³=κH² this forces Z([S],0)=H exactly.

Hence for the semion Z(Ŝ_AU)=T⁻¹(κ⁻¹HTH⁻¹)⁻¹T⁻¹=κ·κ⁻¹H=H: the Andersen–Ueno lift already is the categorical normalized S, and Ŝ_cat=Ŝ_AU=([S],0). The displayed matrix identity T⁻¹(HTH⁻¹)⁻¹T⁻¹=κ⁻¹H is true, but its left side is not Z(Ŝ_AU). The conclusion does not depend on sign conventions in the way that would rescue an odd adapter: if the Maslov term is u=±1 and Z(T̂)=T^e with e=±1, then Z([S],0)=κ^(u−e)H, an even power of κ in every case, never κ⁻¹H.

Smallest change. In §5.4 keep "prove Ŝ_AU=([S],0)", replace the two sentences on Ŝ_cat and the adapter by the statement that ŜT̂Ŝ⁻¹=c∘T̂′ (the Maslov term of the conjugation is +1), so that Z(T̂′)=κ⁻¹Z(Ŝ)Z(T̂)Z(Ŝ)⁻¹ and Z(Ŝ_AU) is the normalized categorical S with no adapter. In §6.1 replace the two displayed lines by `T⁻¹(κ⁻¹HTH⁻¹)⁻¹T⁻¹=H=Z(Ŝ_AU)` and the closing sentence by one saying that the κ of (HT)³=κH² is carried by T̂′≠ŜT̂Ŝ⁻¹. If the intended orientation of α·β or of the twist differs from the one above, state it and the resulting even power; the source defines S(λ) through the weight-zero morphism (Andersen–Ueno Remark 2.2 and the proof of Theorem 1.1, pp. 19–20), so no odd weight can enter.

## N01 — §5.4 now uses the composition law and the central weight-one morphism without listing them

The new paragraph of §5.4 computes Maslov terms with the law of §0.1 and uses its central weight-one identity, but the `*Needs:*` line of §5.4 lists only §§1.3, 5.2–5.3 and GeometricTopology §9.3.8; §0.1 is reached only transitively through §5.2. Adding §0.1 would make the need explicit.

## Previous findings

- R01 — repaired: §4.3 now reads "the product of (λ_(i*) μ_i)⁻¹ over marks", which is σ(i)=λ_(i*)μ(i) of Andersen–Petersen (39); the added ℤ/3 Check gives 1/8 against 1/512 as computed in the previous report.

The previous report's question on the integer lifts of §5.4 is answered by R01 above: the text added in reply to it is the subject of that finding.

## Verified sound

| statement | instances tried | values computed on the two sides | result | change |
|---|---|---|---|---|
| 4.3 comparison scalar | AP proof of Thm 13.0.1 (AP line 1675–1681); p. 44 (AP line 1958) | source σ(i)=λ_(i*)μ(i), ρ=∏σ⁻¹; README ∏(λ_(i*)μ_i)⁻¹ | agree | none |
| 4.3 Check, ℤ/3 | q₁→2q₁, sphere (1,1,1) | (36): λ=(4,1); (46): μ=(2/1,1/2); (λ₂μ₁)⁻³=1/8; same-label (λ₁μ₁)⁻³=1/512 | correct, distinguishes | none |
| 5.4 Ŝ_AU=([S],0) | L=⟨α⟩, integer matrices S,T,T′ | weights of T̂⁻¹T̂′⁻¹: 0; then ∘T̂⁻¹: 0; result ([S],0); associativity tested on 500 random triples | correct | none |
| 5.4 Ŝ_cat=([S],1), Z(Ŝ_cat)=κZ(Ŝ_AU) | same; semion | ŜT̂Ŝ⁻¹=([T′],1); (ŜT̂)³=([S²],1), Ŝ²=([S²],0); Z([S],0)=κ^(u−e)H=H | false | R01 |
| 6.1 semion lift Check | H, T=diag(1,i), κ=e^(2πi/8) | T⁻¹(HTH⁻¹)⁻¹T⁻¹=κ⁻¹H (true identity); with Z(T̂′)=κ⁻¹HTH⁻¹: Z(Ŝ_AU)=H; u=−1 variant gives κ⁻²H | false as labelled | R01 |
| 6.1 (HT)³ | semion | (HT)³/κ=identity matrix | consistent with κ=Δ+/D | none |

The rows for untouched statements stand as in the previous review, of `793ff6f`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| 5.4 | TauCetiRoadmap.GeometricTopology §9.3.8 | PR head | yes | marked Lego–Teichmüller complex with S, T moves and boundary twist; the Maslov weights are this roadmap's §0.1 |
| 6.1 | TauCetiRoadmap.BraidedFusionAndModularData §2.2 | main | yes | Verlinde and fusion diagonalization |
| 6.1 | TauCetiRoadmap.ConcreteFusionCategories §§2.1–2.2 | main | yes | pointed braided category of a metric group, twist and S |
| 6.1 | TauCetiRoadmap.PivotalSpherical §8.1 | main | yes | pointed category over a commutative ring |

§4.3 cites no other roadmap.

- Source locators checked against the text: AP (36), (39), (46), proof of Theorem 13.0.1 (p. 38) and the recall on p. 44; AU Definitions 2.4–2.5, Remark 2.2, equation (2), §6 relation S=T⁻¹(T′)⁻¹T⁻¹ (p. 17) and proof of Theorem 1.1 (pp. 19–20). Seeded sections touched by the diff: 4.3 and 5.4.
- Library declarations opened: none new; the diff changes no Lean statement.
- Cross-roadmap citations resolved: 4 (table above).
- Automatic checks: every worker check passed at this head, including the targeted build, the dependency check, the section check and the supplier-gap check. Own reruns: `depcheck: 179 roadmaps, 1067 edges, 0 problem(s)`; `sections: 0 finding(s) against 8ef1ca21368a (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)`, with ReshetikhinTuraevSurgeryInvariants read at #6675, 25ff4f0. The diff outside the folder, after the brief's exclusions, is empty.
- Elaboration: `Suggested.lean` elaborates with no diagnostics; it is unchanged since `793ff6f`.
- Pull request text: the "Latest review repair" paragraph describes both changes; its sentence on the integer-lift adapter describes the passage R01 is about and needs rewording once that is repaired. `metadata.toml` has `core = true`. No fingerprint of a unit on the base changes in this folder.
- Overlap check: read TuraevViroCentreComparison, ReshetikhinTuraevSurgeryInvariants, GradedCentresAndHQFTComparison, TuraevViroStateSum, TopologicalQuantumFieldTheories, DiagrammaticCoherence, BraidedFusionAndModularData and GaugeQuiltFieldTheory as in the previous review; the diff adds no object, nothing shared.
- Filed text: none found.

Source independence: changed passages only; 3 passages compared with 2 sources (AP, AU), none shared; largest share AP, as in the previous review; the diff adds, removes or reorders no layer, so the arrangement was not compared again.

Research link: AP constructs modular functors from modular tensor categories and develops duality/unitarity; AU uses genus-zero determination to compare conformal-field-theory and Reshetikhin–Turaev modular functors. These are research results in quantum topology, with BK's marking coherence and GM's central-extension geometry as inputs (AP Introduction; AU Introduction, pp. 1–5).

Scope: mainstream mathematics — AP, Travaux Mathématiques 25 (2017), verified in Aarhus's publication record; AU, Quantum Topology 3 (2012), EMS; BK, Transformation Groups 5 (2000), Bakalov's publication list; GM, Forum Mathematicum 25 (2013), arXiv journal reference. The targets concern topology and tensor categories.

## Filed text

Filed text: none found.

## Not verifiable

- The orientation convention α·β=±1 and the direction of T on the one-holed torus are not fixed by §5.4; R01 was computed for α·β=1, T(β)=β+α, and its parity argument covers the other choices.
- The published version of AU could not be fetched; arXiv v1 was read, as cited.
- The items of the previous report (EGNO §8.27.9, Kashiwara–Schapira Theorem A.3.2, Turaev's and Walker's proofs) stand as there; the diff does not touch them.

## Source issues

- none

## For the human reviewers

- none
