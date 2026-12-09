# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `b1afaa5`. Two contracts on BunGAndNewtonStrata (weight fibres and basic Levi lifts) become citations of its new §§1.46, 1.48 and 1.49, and the invariant-comparison contract stays with one added sentence. I checked each new citation against those sections at this head, and the routes of §§1.3, 1.6, 2.3–2.5, 5.1, 5.3 and 6.1 that now rely on them. Each cited section states what the withdrawn contract asked for, with the same hypotheses, and the added sentence describes §§1.46–1.47 correctly. There are no findings; there is one small correction (a missing *Needs:* entry), one format note and one question for the author, and nothing is left for a human to decide.

## C01 — The route of §2.5 cites BunGAndNewtonStrata §§1.46 and 1.48, but its *Needs:* line does not list them

As a result, an implementer reading §2.5 alone cannot tell that it rests on these two sections. The rewritten route sentence (line 382) ends "BunGAndNewtonStrata §§1.46 and 1.48 supply its invariant fibres", while the *Needs:* line of §2.5 (line 389) lists §§1.1, 2.1, 2.3, 2.4, EndoscopicTransferAndUnitaryTraceComparison §§1.3, 1.14, 2.16 and gap:all-weight-shriek-trace only. On `main` the same sentence named gap:weight-fibre-classes, and that line did not list it either. Add "BunGAndNewtonStrata §§1.46 and 1.48" to the *Needs:* line of §2.5. Alternatively, drop the sentence, since §2.5 already receives the fibres through §2.3.

## N01 — The rewritten contract paragraphs still cite sources by line numbers of a private text extraction

The statement of §5.3 (line 549) cites "H26 line 566". The paragraph after the all-weight trace contract (line 665) cites "HKW22 line 3004 and line 3020". The rewritten BunGAndNewtonStrata contracts cite "HKW22 line 631" (line 707), "HKW22 line 649 and FU25 line 955" (line 709) and "H26 line 116 and line 566" (line 711). All of these were carried over from `main`. A reader holding the papers cannot find them, and the theorem and page locators beside them are enough on their own. The README has about 60 more such locators in untouched lines; removing those is a matter for a separate pull request.

## Questions for the author

- Does any target still need the part of gap:basic-invariant-comparison that the new sentence leaves open: that the composite of the injection H¹(E,T)→B(T) with the Kottwitz map is the cup-product isomorphism of EndoscopicTransferAndUnitaryTraceComparison §1.2(a), with its sign?
  - The contract is cited only by §§2.3–2.4 and the all-weight trace contract. The inner-form formulas of §1.6 use inv[b] directly, through BunGAndNewtonStrata §1.48.
  - The kernel C_m of §2.3 takes the same value at h and −h, because V_(μ_m) is self-dual (§2.2). So reversing the sign of the identification of R_g with H_g changes neither C_m nor the errors of §2.4(b) and §2.5.
  - If no target needs the sign, BunGAndNewtonStrata §1.47 alone would close this contract. I could not rule out a use outside the passages I read.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §1.3 route, invariant fibres from BunGAndNewtonStrata §§1.46, 1.48 (b=1) | SL₂, elliptic T, μ=α^∨ (adjoint of PGL₂), μ♯=0 so b=1 | weight images 1,0,1 in ℤ/2; stable Θ≡c: c+2c=3c=dim V·c; unstable (c,−c): −c≠3c | fibre count as §1.48 states; stability needed | none |
| Contract "Consume BunGAndNewtonStrata §1.48" against that section | GL₂/D^×, μ=(1,0), T elliptic; split diagonal T | elliptic: (1,0),(0,1)↦1,1 in ℤ, one D^×-class, mass 2; split: κ_T⁻¹((1,0)) has slopes (1,0), not over [b] | hypotheses agree (elliptic modulo centre, basic b∈B(G,μ)) | none |
| §1.6 forward and reverse formulas with §1.48 | GL₂/D^×, sign −1, value 3; reverse via §1.48 for J_b and b⁻¹ | forward −6; reversed invariant computes to t⁻¹ for t=y⁻¹bσ(y); reverse −6 | agrees with §1.6 Checks | none |
| §2.3 kernel through §§1.46, 1.48 | dual A₁, ℤ/2, m=1 and m=2 | m=1: 3/5, 2/5, sum 1; m=2: 5/9, 4/9; ℓ¹ errors 1/5, 1/9 | agrees with §2.3 Checks | none |
| Contract "Consume BunGAndNewtonStrata §1.49"; §5.1 induction | GL₄, κ(b)=2, M=D^××D^×; D^× | M*=GL₂×GL₂; over [b] only (1,1); (0,2) has slopes 0,0,1,1, not basic; ss rank 2<3; D^×: M=G | §1.49 parts 1–4 cover the contract | none |
| §5.3 statement (only reformatted) | M=G; a=0, a=1 | M*=G*, b_M=b: both composites τ_G; values 0 and 1 on both sides | agrees | none |
| Added sentence to gap:basic-invariant-comparison | T=G_m; unramified cubic norm-one T; quadratic norm-one T | G_m: H¹=0=torsion, image ι_T={0}⊂ℤ; cubic: X_*(T)_Γ=ℤ/3=H¹, ±1 differ; quadratic: ℤ/2, sign invisible | §1.47 says what the sentence says; the remainder has content | none |
| §6.1 route with §1.49 | GL₂/D^×, diagonal torus | torus is M* of no Levi of D^×, so irrelevant; both sides 0 | agrees | none |
| Headline `weightPushforward_sum_abs_sub_uniform_le` (unchanged) | A₁, ℤ/2, m=1,2; m=0; non-surjective φ | errors 1/5≤1/4, 1/9≤1/8 with C=1/4; m=0 error 1 vs C/0=0; φ(α)=0 error 1 for all m | hypotheses m≥1 and surjectivity needed and present | none |

- Previous review (pull request #4856 at 0383a67): no findings and no small corrections. Its N01 (extraction line numbers in untouched text) still stands; N01 above covers the changed lines.
- Source locators checked against the text: 12.
  - HKW22: Definition 3.2.2, p. 14 (HKW22 line 631); Remark 3.2.5, p. 14 (line 649); Theorem C.1.1, p. 75 (line 3635).
  - FU25: Lemma 4.2.7, pp. 24–25 (FU25 line 955); Lemma 3.1.2, p. 18 (line 719); Proposition 3.3.1, p. 21 (line 823, proof line 852).
  - H26: Theorem 1.4(i), p. 3 (H26 line 114–116); §2.4, pp. 11–12 (line 521–566); Proposition 2.5, pp. 7–8 (line 338); Lemma 2.6 and proof, pp. 8–9 (line 368, 393).
  - Printed pages agree with the cited ones.
- Seeded sample, where it falls in changed or affected text: §§1.3, 2.4, 5.1 and 5.3 (routes, *Needs:* lines and the §5.3 statement). The other targets are untouched and unaffected.
- Cross-roadmap citations resolved:
  - At this head: BunGAndNewtonStrata §1.46 (line 1020), §1.47 (line 1047), §1.48 (line 1066) and §1.49 (line 1089).
  - On `main`: EndoscopicTransferAndUnitaryTraceComparison §1.2(a) (cup-product isomorphism H¹(F,S)≅(X_*(S)_Γ)_tors).
  - BunGAndNewtonStrata names this roadmap only as a consumer.
  - #4629 numbers BunGAndNewtonStrata only up to §1.45, so the new numbers do not collide with it.
- Record of the roadmap:
  - The README has the same 7 layers and headings as at the merge base; no item or Lean declaration was removed.
  - gap:weight-fibre-classes and gap:basic-levi-lift no longer occur in the README. Their entries remain in the board plan, which also lacks the three EndoscopicTransferAndUnitaryTraceComparison slugs that `main` and this head still declare (elliptic-torus-representatives, bounded-elliptic-orbital-integrals, stable-orbital-inversion-duality).
- Automatic checks: all passed (one note: the Lean file imports all of Mathlib).
- Dependency check: `depcheck: 34 roadmaps, 164 edges, 0 problem(s)`.
- `lake env lean` on Suggested.lean: one warning, `declaration uses 'sorry'` at line 51. The file is unchanged and its signature keeps all its binders.
- Files outside the folder: none beyond the other roadmap folders that belong to this pull request.
- Description against the head: the description says this roadmap keeps gap:basic-invariant-comparison, with §§1.46–1.47 covering all but the cup-product sign, and that it also conflicts with #4856, with the later of the two to merge `main` in. All of this holds.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and EndoscopicTransferAndUnitaryTraceComparison (the third list is empty). The objects the change cites are the relative invariant inv[b], its weight fibres and basic Levi lifts; their only owner is BunGAndNewtonStrata §§1.46–1.49. No roadmap on `main` states inv[b] (searched for it and for HKW's Hecke transfer maps). #4856 also edits this README; the description states which of the two is rebased.

Source independence: changed passages only; 7 passages compared with 3 sources (H26 Theorem 1.4 and §2.4; HKW22 Definition 3.2.2 and Remark 3.2.5; FU25 Lemma 4.2.7); nothing shared beyond forced terms (longest run 4 words, "stably conjugate to g"); largest share H26, 107 of 185 source mentions in the README; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem that the image of the Fargues–Scholze spectral map is very stable, and its inner-form map τ_G (H26, Forum Math. Pi 2026). It uses the Hecke character formula of Hansen–Kaletha–Weinstein (HKW22), Fu's weight equidistribution (FU25) and Fargues–Scholze (FS24). Rests on the README's summary and H26 §1.1.

## Not verifiable

- Kot14 §1.3.3, cited by BunGAndNewtonStrata §1.47 (a supplier section, not this roadmap): not opened; it is not in this roadmap's sources.

## Source issues

- none

## For the human reviewers

- none
