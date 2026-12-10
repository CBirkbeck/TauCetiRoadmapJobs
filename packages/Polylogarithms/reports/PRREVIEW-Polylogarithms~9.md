# Review of Polylogarithms (pull request #4811 at eda7449)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 14 changed lines since `5255483`. The change adds §2.6 at the end of Layer 2 and one Downstream consumers paragraph naming HabiroNahmSeries; both were read in full, with every supplier section §2.6 cites, and the Checks' values were recomputed (2D(w) ≈ 2.0298832; D ≈ ±0.7915833 at the complex roots of x³+x−1). Both statements of §2.6 hold for every number field and every algebraic extension, and each step of the route is stated by a section on `main`. There is no finding. There are three small corrections, one of them on untouched text, and one format note; nothing is left for a human to decide.

## C01 — The *Needs:* line of §2.6 omits K3BlochGroups §§3.13–3.15, although its last statement quantifies over the groups those sections define

The integral statement covers "the integral Bloch groups of K3BlochGroups §§3.5, 3.8 and 3.13–3.16". B_old is defined in §3.13 and B_new in §3.15, but the *Needs:* line (README line 220) lists only §§3.5, 3.8, 3.16, 4.20 and 6.6, so an implementer reading it cannot tell which carriers the statement uses. Nothing is blocked, since §3.16 rests on §§3.13–3.15 itself. Writing "K3BlochGroups §§3.5, 3.8, 3.13–3.16, 4.20 and 6.6" would make the line match the statement.

## C02 — The new Downstream consumers paragraph conflicts with pull request #5277, and no order between the two is stated

Pull request #5277 also changes this README: it adds §3.9 (decorated flags) to Layer 3 and a paragraph for Polylogarithms, Part II at the end of Downstream consumers, at the same place as the HabiroNahmSeries paragraph added here (README line 1485). Applied to this head, its §3.9 hunk lands cleanly (a different layer, a different id), but the consumers hunk has both paragraphs inserted after the same line, so the two heads conflict there. The two additions do not overlap in subject, and neither id collides. The description would say that whichever of the two merges second is rebased on the other and keeps both consumer paragraphs, one after the other.

## C03 — Untouched text: the module docstring of `Suggested.lean` says the pins lack the Bloch-group carriers, but the pinned Tau Ceti declares them

The docstring (lines 13–15) says the descent and Borel comparisons cannot be stated because "the pins lack the Bloch-group, configuration-complex and higher K-theory regulator carriers". At the pinned Tau Ceti, `TauCeti.preBloch` (`TauCeti/RingTheory/BlochGroup/PreBloch.lean`) and `TauCeti.blochGroup` (`TauCeti/RingTheory/BlochGroup/Basic.lean`) are declared. The Borel comparison still lacks the K-theory regulator carriers, so the conclusion stands, but the stated reason is partly out of date. Saying that the pre-Bloch and Bloch groups exist in Tau Ceti while the descended regulator and the K₃ comparison do not would make the sentence true. This text is outside the change and is for a separate pull request.

## N01 — The cubic-field Check of §2.6 gives D(σx), not the value of the class 2[x], unlike the Check before it

In the third Check (line 227), ±0.7915833 is D at the complex images of x; the class 2[x] has value ≈ ±1.5831667 there, whereas the ℚ(√−3) Check reports the class value 2D(w). Writing "D(σx) ≈ ±0.7915833, so the class has value ≈ ±1.5831667 on the complex pair" would remove the ambiguity.

## Verified sound

Previous review (at 2af33df, folder identical to this head): accepted with no finding, so there is no finding to repair. Its two small corrections and its format note stand unrepaired and are repeated above (C01, C03, N01); C02 is new.

| Statement | Instances tried | Values computed on each side | Result |
| --- | --- | --- | --- |
| §2.6 weightTwoRegulator_injective | F = ℚ | target ℝ⁰; B(ℚ)⊗ℚ = 0 since B(ℚ) ≅ ℤ/6 (K3BlochGroups §6.6: 0→ℤ/4→ℤ/24→ℤ/6→0) | holds, both sides zero |
| the same | F = ℚ(i), [i]₂ | r₂ = 1 = dim B(F)⊗ℚ; D(i) ≈ 0.9159656 ≠ 0 | nonzero class, nonzero value |
| the same | F = ℚ(√−3), 2[w], w = e^{iπ/3} | D(w) ≈ 1.0149416; 2D(w) ≈ 2.0298832 (Check: 2.0298832) | agrees |
| the same | F = ℚ(x), x³+x−1 = 0 | x ≈ 0.6823278; 1−x = x³ ≈ 0.3176722; ∂(2[x]) = 6·x∧x = 0; D(−0.3411639 ± 1.1615414i) ≈ ±0.7915833 | agrees; class value ±1.5831667 (N01) |
| the same, totally real F | r₂ = 0 | dim K₃(F)⊗ℚ = r₂ = 0 (§6.6), so B(F)⊗ℚ = 0; target ℝ⁰ | holds |
| "zero exactly when D vanishes under every complex embedding" | both directions | ⇒ linearity; ⇐ injectivity; real σ give D = 0, conjugate σ give the negative, so selected rows suffice | both hold |
| antisymmetric and exterior kernels agree rationally | F₅; ℚ(√−3) | §3.8: B̃/B ↪ Fˣ/Fˣ², killed by 2; B(F₅) = ℤ/3, B̃(F₅) = ℤ/6; [w] ∈ B̃∖B, 2[w] ∈ B | holds |
| route: weightTwoRegulator is a nonzero multiple of r_Bo,ℚ up to an isomorphism | n = 2 | §2.3 proportionality; G04 Thm 5.7 states the class is a nonzero rational multiple of Borel's (its constant is built from factorials only); V₂(F) = conjugation-odd vectors, dimension r₂ | supported |
| §2.6 blochRational_restriction_injective | E = ℚ(ζ₁₂) over ℚ(√−3) | ζ₁₂ ↦ ζ₁₂^k, k = 1, 7 fix ζ₁₂² = w (ζ₁₂¹⁴ = ζ₁₂²); not conjugate (conjugate of 1 is 11); value 2D(w) at both | agrees with the Check |
| the same | E = F; E infinite algebraic | σ̃ exists since ℂ is algebraically closed; σ_* = σ̃_*∘ι_*; ι_*β = 0 gives all coordinates 0, then β = 0 | holds for every algebraic E |
| integral corollary | generator of B(ℚ) ≅ ℤ/6 | finite order; regulator in ℝ⁰ is 0; image over ℚ̄ finite order | all three agree |
| the same | [w] ∈ B̃(ℚ(√−3)) | D(w) ≈ 1.0149 ≠ 0; infinite order; image over ℚ̄ of infinite order by restriction injectivity | all three agree |
| Check 1: B(ℚ) cyclic of order six | K3BlochGroups §6.6 | quotient of ℤ/24 by ℤ/4: cyclic, order 24/4 = 6 | agrees |
| Consumer paragraph (README line 1485) | HabiroNahmSeries at this head | its lines 300, 302, 308, 311, 348, 2210 cite Polylogarithms §§2.1, 2.3, 2.6 for exactly these uses | true |

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| §2.6 | Polylogarithms §2.1 | yes | yes: blochWignerDesc, weightTwoRegulator, compatibility with field embeddings | |
| §2.6 | Polylogarithms §2.3 | yes | yes: weightTwoRegulator_borel, nonzero rational proportionality | |
| §2.6 | K3BlochGroups §3.5 | yes (main) | yes: B(A) = ker(P(A) → Qₛ(A)), functorial | |
| §2.6 | K3BlochGroups §3.8 | yes (main) | yes: B̃(F), 0→B→B̃→Fˣ/Fˣ²→K₂(F) | |
| §2.6 | K3BlochGroups §§3.13–3.15 (in the text) | yes (main) | yes: B_old, Q_neg, B_new | missing from *Needs:* (C01) |
| §2.6 | K3BlochGroups §3.16 | yes (main) | yes: B→B_new→B_old isomorphisms over ℚ for \|F\| ≥ 4, natural | |
| §2.6 | K3BlochGroups §4.20 | yes (main) | yes: suslin_rational, natural, F infinite | |
| §2.6 | K3BlochGroups §6.6 | yes (main) | yes: K₃(F)⊗ℚ ≃ K₃^ind(F)⊗ℚ of dimension r₂ for number fields; sequence over ℚ | |
| §2.6 | BorelRegulators §2.3 | yes (main) | yes: r_Bo,ℚ injective, real scalar extension an isomorphism | r_Bo,ℚ is defined in its §2.2 |

- Downstream use: HabiroNahmSeries' torsion and algebraic-closure statements, 5 clauses: number field F → standing; integral class in one of the Bloch groups → K3BlochGroups §§3.5, 3.13–3.16; embedding values → §2.1; torsion iff all values vanish → §2.6, last sentence; vanishing over the algebraic closure iff over F → §2.6, blochRational_restriction_injective.
- Supplier addition: §2.6 follows §2.5, the last unit of Layer 2, before its Examples; the README at the merge base nowhere mentions 2.6 and no roadmap on `main` cites a Polylogarithms §2.6; 14 insertions, 0 deletions; no record line, gap wording, HTML comment or hidden text; Layer 2's Dependencies already name K3BlochGroups Layers 3–4 and 6 and BorelRegulators §2.3. `Suggested.lean` is unchanged; §§2.1 and 2.3 have no signatures there, so §2.6 needs none.
- Duplication: K3BlochGroups, BorelRegulators, ZagierConjecturePolylogarithms, MotivicEtaleKTheory, PolylogarithmFunctions, PadicHodgeRegulators, HabiroNumberFields and ColemanIntegration searched on `main` for injectivity of the Bloch regulator or of rational Bloch restriction: none states either.
- Overlap check: read ZagierConjecturePolylogarithms, K3BlochGroups, MotivicEtaleKTheory, PolylogarithmFunctions; nothing shared. §2.6's injectivity statements are owned here; K3BlochGroups owns the carriers, BorelRegulators the K-theory regulator. No open pull request drops an id this README cites or adds a second §2.6; #5277 changes this README (C02).
- Library declarations opened at the pin: `TauCeti.preBloch` (`TauCeti/RingTheory/BlochGroup/PreBloch.lean`), `TauCeti.blochGroup` (`TauCeti/RingTheory/BlochGroup/Basic.lean`).
- Sources: 2 passages read (Z07 §5, printed pp. 18–19, Z07 lines 843–868 and 1839–1843; G04 Theorems 5.7 and 5.11, G04 lines 1950–1957, 2152). No sampled section lies in the changed passages; §2.6 cites no source and derives from its needs.
- Automatic checks rerun at this head: all pass except the one set aside below. Dependency check: `depcheck: 30 roadmaps, 156 edges, 0 problem(s)`, no UPWARD, CYCLE or moved line; merge order K3BlochGroups (150), BorelRegulators (329), Polylogarithms (333), HabiroNahmSeries (369).
- Elaboration of `TauCetiRoadmap/Polylogarithms/Suggested.lean`: exit 0; eight warnings, all `declaration uses sorry` (lines 118, 139, 145, 150, 162, 221, 232, 262). Description: its sentence on Polylogarithms §2.6 (injectivity on `B(F)⊗ℚ`, restriction to every algebraic extension, no source line) agrees with the head.

Source independence: changed passages only; 3 passages (the two statements of §2.6 and its Checks) compared with 2 sources (Z07 §5; G04 Theorems 5.7, 5.11), no run of more than three words shared; largest share G04, 29 bracketed citations (G95 25); no layer added, removed or reordered, so the contents were not compared.

Research link: §2.6 is the rational form of Borel's theorem on K₃ of number fields read through Suslin's comparison of K₃^ind with the Bloch group, as Zagier (Z07, §5) describes; it underlies the weight-two case of Zagier's conjecture and Goncharov's weight-three theorem (G95, G04), the roadmap's headlines. Rests on the README's overview and Z07 §5.

## Not verifiable

- The description's counts of supplier and consumer roadmaps concern the other folders and were not recounted here.

Automatic checks set aside as false positives: rerun without the pull request's list of its own folders, the check that every change outside the folder is a supplier addition flags the other roadmap folders this pull request owns, each of which has a review of its own; the worker's own run, which has that list, passed.

## Source issues

- none

## For the human reviewers

- none
