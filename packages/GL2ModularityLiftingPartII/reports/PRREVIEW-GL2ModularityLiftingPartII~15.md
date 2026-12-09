# Review of GL2ModularityLiftingPartII (pull request #4856 at cb1d41f)

**Verdict:** accepted

**Summary.** An incremental re-review of the 42 lines changed since `1d53fcf`. All of them come from merging `main` into the branch: three contracts that `main` has closed (Taylor–Wiles sets, the residual-clause selected-root comparison, and the generator counts, now cited as GlobalGaloisDeformations §§5.13–5.14, AutomorphyLiftingBeyondTaylorWiles §3.9 and LocalGaloisDeformationRings §2.34) and the four lines where both sides had edits, each of which keeps both. The cited sections exist on `main` and state what this README says of them, and the previous small correction (the description's account of #4867) is repaired. Accepted with no finding, one small correction and two format notes; nothing is left for a human to decide.

## C01 — The remaining part of `gap:rational-minimal-conditions` names a case in which CG18 Definition 3.1 imposes no condition beyond the determinant, and does not say so

A supplier reading the contract in the LocalGaloisDeformationRings subsection of Exact supplier contracts (line 1320) is told that it "is for the rest: the case of a ramified absolutely irreducible restriction to G_ℓ that is not vexing", and cannot tell what condition is wanted there. CG18 Definition 3.1 (p. 310–311; cg18 line 590) has four clauses: Teichmüller determinant, unramified outside Q ∪ S(ρ̄), the vexing clause (3), and the invariant-summand clause (4) for reducible ρ̄|G_x. For x in S(ρ̄) − T(ρ̄) with ρ̄|G_x irreducible it imposes only the determinant. LocalGaloisDeformationRings §2.34, moreover, states its second paragraph for every absolutely irreducible ρ̄ with reducible inertia, with no congruence on q, so only irreducible inertia is left over.

The sentence would be exact as: "this contract is for the rest: at a ramified prime where ρ̄|I_ℓ is absolutely irreducible, the Teichmüller-determinant lifts as a local deformation problem, with the statement that reduction is injective on ρ(I_ℓ)."

## N01 — Untouched text: the README carries 67 locators of the form "cg18 line N" (for example §0.5, §5.2 line 839)

These are line numbers of a private text extraction that no reader can resolve. Each stands beside the theorem number and printed page, which suffice; the clauses could be dropped in a separate pull request.

## N02 — In the route of §5.2 (line 839), "rather than the stronger supplier statement" calls §3.5 stronger; it has the stronger hypothesis and is the weaker theorem

AutomorphyLiftingBeyondTaylorWiles §3.9 ends "When clause (ii) also holds this is §3.5". Wording such as "rather than §3.5, which also assumes clause (ii)" would say it.

## Previous findings

- The previous report (of `1d53fcf`) had no finding (no R01).
- Its C01 (the description's account of #4867) — repaired: the description no longer mentions #4867; the head contains `main` up to `b1afaa5`, and the four lines (§3.6 *Needs:*, Layer 3 and Layer 5 Dependencies, Scope and ownership) keep both edits. No new problem.
- Its N01 ("cg18 line N" locators) — not repaired, untouched text: written again as N01.

## Verified sound

| Statement | Instances tried | Values computed (each side) | Result | Change |
|---|---|---|---|---|
| §6.1 route and *Needs:* (lines 899, 914): GlobalGaloisDeformations §5.14 with Σδ_v = 0 gives CG18 Prop. 3.3's count | F = ℚ, a_F = 1, dual Selmer 0, \|Q\| = q; q = 0 | §5.14: 0 + q − 1 + 0 = q − 1; CG18 Prop. 3.3: q − 1. q = 0 would give −1, so q ≥ 1 on both sides | holds | none |
| §6.5 route and *Needs:* (lines 970, 985): §5.14 with Σδ_v ≤ 2 gives CG18 Props 5.1–5.2 | F imaginary quadratic, a_F = 3; real-place value 1 as wrong model | §5.14: ≤ 0 + q − 3 + 2 = q − 1; CG18 Prop. 5.2: at most q − 1; with a_F = 1 the bound would be q + 1 | holds | none |
| `gap:defect-one-presentations` (line 1324), now on LocalGaloisDeformationRings | CG18 proofs of Props 3.2, 5.1 | ℚ: every finite x ∉ Q contributes 0 (cg18 line 625), sum 0; F: only v ∣ p contribute, at most 2 (cg18 line 2968); pp. 311, 370 from 297 + 14, 297 + 73 | holds | none |
| Contract sentences for §§5.13, 5.14 (lines 1330, 1332) | supplier text at this head | §5.13: \|Q_N\| = q, p = 3 included, hypothesis ρ̄ on G_(F(ζ_p)) absolutely irreducible, p unramified in F; §5.14: δ_v, a_ℚ = 1, a_F = 3, q − 1 variables, augmentation quotient | agrees | none |
| §5.2 (seeded sample; lines 839, 848): AutomorphyLiftingBeyondTaylorWiles §3.9 under clause (i) only | p = 7, N(x) = 29, roots 2, 4; equal roots 1, 1 | T_x ≡ 6; (N+1)² − T_x² ≡ 4 − 36 ≡ 3; −(2−4)² ≡ 3, a unit; roots 1, 1: 4 − 4 = 0, excluded by the hypothesis | holds | N02 (wording) |
| §5.2 locator, CG18 Lemma 5.8, p. 376 | source at cg18 line 3205 | N(x) ≡ 1 mod p, distinct roots, H₁(Y₀(Q),O)_m ≅ H₁(Y,O)_(m_∅); file page 80, printed 297 + 79 = 376 | holds | none |
| §6.5 locators (seeded sample): CG18 Props 5.1–5.2, pp. 370–371; proof of Thm 5.11, pp. 379–380 | cg18 lines 2960, 2986, 3324 | file pages 74, 75, 83 give 370, 371, 379; hypothesis ρ̄ on G_(F(ζ_p)) absolutely irreducible kept in §4.1 | holds | none |
| `gap:rational-minimal-conditions` sentence (line 1320) against CG18 Def. 3.1 and LocalGaloisDeformationRings §2.34 | the four cases at x ∈ S(ρ̄) | reducible with ρ̄^I ≠ 0: §2.34 first paragraph; irreducible with reducible inertia: §2.34 second paragraph (any q); irreducible inertia: determinant only in Def. 3.1 | true, underspecified | C01 |
| The four lines with edits from both sides (664, 672, 889, 1245) | each side's citation present | §R16.3.10 and §2.34; §ALS.4.15 and §§3.5, 3.9; §ALS.4.15 and "§3.9 its residual-clause form" | both kept | none |
| `minimal_weight_one_modularity`, `minimal_lift_finite_image` (unchanged; §7.1's *Needs:* line changed) | elaboration at the pins | `Suggested.lean` unchanged since `1d53fcf`; `sorry` warnings at lines 142 and 180 only | holds | none |

The rows for untouched statements stand as in the previous review, of `1d53fcf`.

- Changed passages: 42 README lines (21 removed, 21 added), all the text of `main` or the union of both sides on four lines; against its merge base (`b1afaa5`) the pull request changes 25 lines of this README, as at the previous head. A trial merge of the present `main` into this head is clean.
- Seeded sample: §5.2 and §6.5 lie in changed passages and were checked against CG18 (Lemma 5.8; Props 5.1–5.2; Theorem 5.11) and their suppliers; the other thirteen targets neither lie in nor cite a changed passage.
- Source locators checked against the text: 7 (CG18 Def. 3.1, Props 3.2, 3.3, 5.1, 5.2, Lemma 5.8, Theorems 3.26 and 5.11 for pages).
- Cross-roadmap citations resolved at this head and on `main`: LocalGaloisDeformationRings §2.34; GlobalGaloisDeformations §§5.13, 5.14; AutomorphyLiftingBeyondTaylorWiles §§3.5, 3.9 (all on `main`); ArithmeticLocallySymmetricSpaces §ALS.4.15 and GL2AutomorphicRepresentationsAndTransfer §§R16.3.10–R16.3.11 (new units of this pull request). Each supplier names this roadmap only as a consumer.
- Overlap check: read GL2ModularityLifting, SerreWeightAndLevelOptimisation, AutomorphyLiftingBeyondTaylorWiles, GSp4NonregularModularityLifting; the objects the change hands over have one owner each (Taylor–Wiles sets and generator counts: GlobalGaloisDeformations §§5.13–5.14; residual-clause comparison: AutomorphyLiftingBeyondTaylorWiles §3.9; invariant-summand and vexing conditions: LocalGaloisDeformationRings §2.34); nothing else shared. No cited id is dropped by an open pull request and this one drops none; #4628 and #4629 are not reported as conflicting in this folder.
- Dependency check: `depcheck: 34 roadmaps, 171 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the bare `import Mathlib` is noted and is never a finding. Elaboration of `Suggested.lean`: two `sorry` warnings only. No gap slug that the README dropped is still mentioned in it.
- Pull request text: the title and the sentences on this folder (`gap:principal-local-selectors` stays declared and gains a sentence; new units §ALS.4.15, §R16.3.10, §R16.3.11; README only) agree with the head. No file outside the roadmap folders of this pull request is changed.

Source independence: changed passages only; 6 changed passages compared with 1 source (CG18 §§3.1, 5.1, Lemma 5.8), none shared (the passages are supplier citations and contract sentences in the roadmap's own notation); largest share cg18, as in the previous review; contents not compared (no layer added, removed or reordered).

Research link: Layers 6–7 state the minimal weight-one R = T, modularity and finite-image theorems and the conditional Bianchi R = T of Calegari–Geraghty 2018 (CG18 Theorems 1.3–1.4 and corollaries); rests on the README summary and on CG18 §1, read in an earlier review.

## Not verifiable

- none

## Source issues

- none

## For the human reviewers

- none
