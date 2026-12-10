# Review of Polylogarithms (pull request #4811 at 2af33df)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `5255483`. The change adds §2.6 at the end of Layer 2 and one Downstream consumers paragraph naming HabiroNahmSeries. Both statements of §2.6 are true for every number field and every algebraic extension. Each step of their route is stated by a supplier section that exists on `main`. The Checks' values are correct: 2D(w) ≈ 2.0298832, and D(σx) ≈ ±0.7915833 for x³+x−1. There is no finding. There are two small corrections, one of them on untouched text, and one format note; nothing is left for a human to decide.

## C01 — The *Needs:* line of §2.6 omits K3BlochGroups §§3.13–3.15, although its last statement quantifies over the groups those sections define

The integral statement covers "the integral Bloch groups of K3BlochGroups §§3.5, 3.8 and 3.13–3.16". B_old is defined in §3.13 and B_new in §3.15. The *Needs:* line (README line 220) lists only §§3.5, 3.8, 3.16, 4.20 and 6.6, so an implementer reading it cannot tell which carriers the statement uses. Nothing is blocked, because §3.16 itself needs §§3.13–3.15. Writing "K3BlochGroups §§3.5, 3.8, 3.13–3.16, 4.20 and 6.6" would make the line match the statement.

## C02 — Untouched text: the module docstring of `Suggested.lean` says the pins lack the Bloch-group carriers, but the pinned Tau Ceti declares them

The docstring (lines 13–14) says the descent and Borel comparisons cannot be stated because "the pins lack the Bloch-group, configuration-complex and higher K-theory regulator carriers". At the pinned Tau Ceti, `TauCeti.preBloch` (`TauCeti/RingTheory/BlochGroup/PreBloch.lean`) and `TauCeti.blochGroup`, the kernel of `TauCeti.preBloch.boundary` (`TauCeti/RingTheory/BlochGroup/Basic.lean`), are both declared. The Borel comparison still lacks the K-theory regulator carriers, so the conclusion stands, but the stated reason is partly out of date. Dropping "the Bloch-group" from the list, or saying that the pre-Bloch and Bloch groups exist in Tau Ceti but the descended regulator and the K₃ comparison do not, would make the sentence true. This text is outside the change and is for a separate pull request.

## N01 — The cubic-field Check of §2.6 gives D(σx), not the value of the class 2[x], unlike the Check before it

In the third Check (line 227), ±0.7915833 is D at the complex images of x. The class 2[x] has value ≈ ±1.5831667 there, whereas the ℚ(√−3) Check reports the class value 2D(w). Writing "D(σx) ≈ ±0.7915833, so the class has value ≈ ±1.5831667 on the complex pair" would remove the ambiguity.

## Verified sound

Previous review (of the pull request that added this folder): accepted with no open finding, so there is nothing to repair.

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §2.6 weightTwoRegulator_injective | F = ℚ | target ℝ⁰; B(ℚ)⊗ℚ = 0 (§6.6: 0→ℤ/4→ℤ/24→ℤ/6→0); r₂ = 0 | holds vacuously |
| the same | F = ℚ(i), class [i]₂ | dim B(F)⊗ℚ = r₂ = 1; value D(i) ≈ 0.9159656 ≠ 0 | nonzero class, nonzero value |
| the same | F = ℚ(√−3), 2[w], w = e^{iπ/3} | D(w) ≈ 1.0149416, so 2D(w) ≈ 2.0298832 (Check: 2.0298832) | agrees |
| the same | F = ℚ(x), x³+x−1, disc −31, r₁ = r₂ = 1 | 1−x = x³ (0.3176722 both sides); D(0.6823278) = 0; D(−0.3411639 ± 1.1615414i) ≈ ±0.7915833 | agrees; class value ±1.5831667 (N01) |
| the same, totally real F | r₂ = 0 | dim K₃(F)⊗ℚ = 0 (§6.6), so B(F)⊗ℚ = 0 | holds vacuously |
| "zero exactly when D vanishes under every complex embedding" | both directions | ⇒ trivial; ⇐ by injectivity; real σ give D(real) = 0; conjugate σ give −value | both directions hold |
| antisymmetric and exterior kernels agree rationally | F₅; ℚ(√−3) | §3.8: B ↪ B̃ with cokernel in Fˣ/Fˣ²; B(F₅) = ℤ/3, B̃(F₅) = ℤ/6, both 0 ⊗ ℚ; [w] ∈ B̃ \ B, 2[w] ∈ B | holds |
| route: §2.3 gives a nonzero scalar | G04 Thm 1.1 (p. 8), Thm 5.7 (p. 45), Thm 5.11 (p. 49) | class is a nonzero rational multiple of Borel's; Thm 5.11's constant is (n−1)!²·n(2n−2)!(2n−1)! up to sign, nonzero at n = 2 | supported |
| §2.6 blochRational_restriction_injective | E = ℚ(ζ₁₂) over ℚ(√−3) | embeddings fixing √−3 = 2ζ₆−1: ζ₁₂ ↦ ζ₁₂, ζ₁₂⁷ (not conjugate); both send w ↦ w; value 2D(w) at both | agrees with the Check |
| the same | E = F; E infinite algebraic | σ̃ exists (ℂ algebraically closed); σ_* = σ̃_*∘ι_* by map_comp; zero in B(E)⊗ℚ gives every coordinate 0 | holds for every algebraic E |
| integral corollary | β = generator of B(ℚ) ≅ ℤ/6 | finite order; regulator into ℝ⁰ is 0; image over ℚ̄ is of finite order | all three agree |
| the same | β = [w] ∈ B̃(ℚ(√−3)) | regulator D(w) ≈ 1.0149 ≠ 0, so infinite order; image over ℚ̄ nonzero by restriction injectivity | consistent |
| Check 1: B(ℚ) cyclic of order six | K3BlochGroups §6.6 | the sequence over ℚ is 0→ℤ/4→ℤ/24→ℤ/6→0; 24/4 = 6 | agrees |
| Consumer line (README line 1485) | HabiroNahmSeries at this head | lines 300, 302, 311, 348 and 2210 cite Polylogarithms §§2.1, 2.3 and 2.6 for the embedding values, Borel normalisation, torsion and algebraic-closure vanishing | agrees |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.6 | Polylogarithms §2.1 | yes | yes: blochWignerDesc, weightTwoRegulator, field-map functoriality | |
| §2.6 | Polylogarithms §2.3 | yes | yes: proportionality to Borel's regulator, nonzero per its sources | |
| §2.6 | K3BlochGroups §3.5 | yes (main) | yes: B(A) = ker(P(A) → Qₛ(A)), field maps | |
| §2.6 | K3BlochGroups §3.8 | yes (main) | yes: B̃(F) and 0→B→B̃→Fˣ/Fˣ²→K₂(F) | |
| §2.6 | K3BlochGroups §§3.13–3.15 (in text) | yes (main) | yes: B_old, Q_neg, B_new | missing from *Needs:* (C01) |
| §2.6 | K3BlochGroups §3.16 | yes (main) | yes: B→B_new→B_old isomorphisms ⊗ℚ for \|F\| ≥ 4, natural | |
| §2.6 | K3BlochGroups §4.20 | yes (main) | yes: suslin_rational K₃^ind(F)⊗ℚ ≃ B(F)⊗ℚ, F infinite, natural | |
| §2.6 | K3BlochGroups §6.6 | yes (main) | yes: K₃(F)⊗ℚ ≃ K₃^ind(F)⊗ℚ of dimension r₂ for number fields; B(ℚ) ≅ ℤ/6 | |
| §2.6 | BorelRegulators §2.3 | yes (main) | yes: r_Bo,ℚ injective; real scalar extension an isomorphism | r_Bo,ℚ is defined in §2.2 |

- Downstream use: HabiroNahmSeries nahmClass_torsion_iff_regulators_zero and nahmClass_qbar_vanishing, 5 clauses: number field F → standing; integral Nahm class in one of the integral Bloch groups → K3BlochGroups §§3.5, 3.13–3.16; embedding values → Polylogarithms §2.1; torsion iff all values vanish → §2.6 (last sentence); vanishing over the algebraic closure iff over F → §2.6, blochRational_restriction_injective.
- Supplier addition placement: §2.6 follows §2.5, the last unit of Layer 2, before its Examples; neither the README at the merge base nor any roadmap on `main` mentions a Polylogarithms §2.6; no old line changed; no record line, gap wording or HTML comment; Layer 2 Dependencies already name K3BlochGroups Layers 3–4 and 6 and BorelRegulators §2.3.
- Duplication: K3BlochGroups, BorelRegulators, PadicHodgeRegulators, HabiroNumberFields, ColemanIntegration, MotivicEtaleKTheory, ZagierConjecturePolylogarithms and PolylogarithmFunctions searched on `main` for injectivity of the Bloch regulator or of rational Bloch restriction. None states either (PadicHodgeRegulators §4.7 uses the regulator injectivity inside a proof). K3BlochGroups' Downstream consumers assigns the weight-two regulator comparisons to Polylogarithms Layer 2.
- Overlap check: read ZagierConjecturePolylogarithms, K3BlochGroups, MotivicEtaleKTheory, PolylogarithmFunctions; nothing shared. The rational injectivity statements of §2.6 are owned here; K3BlochGroups owns the carriers and BorelRegulators the K-theory regulator. No open pull request drops an id this README cites, or adds a second Polylogarithms §2.6.
- Library declarations opened at the pin: `TauCeti.preBloch` (`TauCeti/RingTheory/BlochGroup/PreBloch.lean`), `TauCeti.preBloch.boundary` and `TauCeti.blochGroup` (`TauCeti/RingTheory/BlochGroup/Basic.lean`).
- Sources checked: G04 Theorems 1.1, 5.7 and 5.11 (printed pp. 8, 45, 49), for the nonzero scalar §2.6 takes from §2.3; Z07 §5, printed pp. 18–19, for wording. No sampled section lies in the changed passages.
- Automatic checks: rerun at this head; every check passes except those set aside below. Dependency check: `depcheck: 33 roadmaps, 166 edges, 0 problem(s)`, with no UPWARD, CYCLE or moved line. Merge order: K3BlochGroups (150) and BorelRegulators (329) come before Polylogarithms (333), and HabiroNahmSeries (369) after it.
- Elaboration of `TauCetiRoadmap/Polylogarithms/Suggested.lean`: exit 0. Eight warnings, all `declaration uses sorry`, at lines 118, 139, 145, 150, 162, 221, 232 and 262. The change adds no declaration and leaves the file unchanged since the merge base.
- Description: the text quoted for this head omits Polylogarithms §2.6 from its table of new sections and counts 21 supplier roadmaps. The description now on the pull request, written for a later head whose Polylogarithms folder is identical to this one, lists §2.6 and describes it correctly. No correction is asked.

Source independence: changed passages only; 3 passages (the two statements of §2.6 and its Checks) compared with 2 sources (Z07 §5, pp. 18–19; G04 Theorems 1.1, 5.7, 5.11), longest shared run three words; largest share G95, 35 bracketed citations (G04 34); no layer added, removed or reordered, so the contents were not compared.

Research link: §2.6 is the rational form of Borel's theorem on K₃ of number fields, read through Suslin's comparison of K₃^ind with the Bloch group, as Zagier (Z07 §5) describes. It underlies the weight-two case of Zagier's conjecture and Goncharov's weight-three theorem (G95; G04), the roadmap's headlines. Based on the README's overview and Z07 §5.

## Not verifiable

- The description quoted for this head is cut off after its notes for review; the rest was read from the description now on the pull request.

Automatic checks set aside as false positives: rerun without the pull request's list of its own folders, the check that every change outside the folder is a supplier addition flagged seven folders that this pull request owns and that have reviews of their own (AlgebraicTopologyPartII, AnalyticNumberTheoryPartI, AnticyclotomicLocalUnits, ArithmeticDynamics, ArithmeticGaloisRepresentations, ArithmeticKTheory, AutomorphicPadicLFunctionsPartII). The worker's own run, which has that list, passed.

## Source issues

- none

## For the human reviewers

- none
