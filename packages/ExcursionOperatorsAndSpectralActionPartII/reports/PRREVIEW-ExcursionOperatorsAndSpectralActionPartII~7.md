# Review of ExcursionOperatorsAndSpectralActionPartII (pull request #5059 at 55cb48f)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 44 changed lines since `b1afaa5`. The change turns two contracts on BunGAndNewtonStrata (weight fibres, basic Levi lifts) into citations of its new §§1.46, 1.48 and 1.49, and adds one sentence to the invariant-comparison contract, which stays. I read each cited section at this head against the withdrawn contract and against the routes of §§1.3, 1.6, 2.3–2.5, 5.1, 5.3 and 6.1 that now rest on them: each section states what the contract asked for, under the same hypotheses, and the added sentence describes §§1.46–1.47 correctly. No findings; one small correction (a missing *Needs:* entry), one format note and one question for the author. Nothing is left for a human to decide.

## C01 — The route of §2.5 cites BunGAndNewtonStrata §§1.46 and 1.48, but its *Needs:* line does not list them

An implementer who reads the *Needs:* line of §2.5 alone does not learn that the target rests on these two sections. The rewritten last sentence of the route (line 382) reads "BunGAndNewtonStrata §§1.46 and 1.48 supply its invariant fibres"; the *Needs:* line (line 389) lists §§1.1, 2.1, 2.3, 2.4, EndoscopicTransferAndUnitaryTraceComparison §§1.3, 1.14, 2.16 and gap:all-weight-shriek-trace. In §§1.3, 1.6, 2.3 and 2.4 the same replacement was made in both places. Add "BunGAndNewtonStrata §§1.46 and 1.48" to the *Needs:* line of §2.5; or drop the sentence, since §2.5 receives the fibres through §2.3.

## N01 — The rewritten contract paragraphs keep line numbers of a private text extraction as source locators

The changed lines still carry "H26 line 566" (§5.3, line 549), "HKW22 line 631" (line 707), "HKW22 line 649 and FU25 line 955" (line 709) and "H26 line 116 and line 566" (line 711). A reader holding the papers cannot resolve them; the theorem and printed-page locators beside each are correct and suffice. The same form occurs in about 65 untouched lines, which are for a separate pull request.

## Questions for the author

- Does any target use the part of gap:basic-invariant-comparison that the added sentence leaves open, the cup-product sign? The contract is cited by §§2.3–2.4 and the all-weight trace contract only. The kernel C_m of §2.3 is invariant under h↦−h, because V_(μ_m) is self-dual (−w₀ fixes 2ρ), so the sign changes neither C_m nor the errors of §2.4(b) and §2.5; §1.6 uses inv[b] directly. If nothing needs the sign, BunGAndNewtonStrata §1.47 alone would close the contract. I could not exclude a use by a consumer outside this README.

## Verified sound

| Statement | Instances tried | Values on each side | Result | Change |
|---|---|---|---|---|
| §1.3 route with BunGAndNewtonStrata §§1.46, 1.48 (b=1) | SL₂, elliptic T, μ=α^∨, V=adjoint of PGL₂ | weights α^∨,0,−α^∨ ↦ 1,0,1 in ℤ/2; stable Θ≡c: c+2c=3c=dim V·c; (c,−c): c−2c=−c≠3c | one class per weight; stability needed | none |
| Contract "Consume §1.48" against that section | GL₂/D^×, μ=(1,0), elliptic T; split diagonal T | elliptic: (1,0),(0,1)↦1,1 in ℤ, one D^×-class, mass 1+1=2; split: slopes (1,0)≠(1/2,1/2), fibre empty | hypotheses agree (elliptic g, basic b∈B(G,μ), λ a weight) | none |
| §1.6 formulas with §1.48 | GL₂/D^×, e(G)e(G_b)=−1, dim V=2, stable value 3 | forward −1·2·3=−6; reverse −6; without sign +6 | agrees with the Checks of §1.6 | none |
| §2.3 kernel through §§1.46, 1.48 | dual A₁, ℤ/2, m=1, 2; torus | m=1: 3/5+2/5=1; m=2: 5/9+4/9=1; torus: H_g=0, mass 1 | fibre over [1] is ker(X_*(T)_Γ→π₁(G)_Γ)=H_g, as §1.46 `3` with §1.38 gives | none |
| §2.4(b) and §2.5 with the same citations | A₁, values (2,6), m=1, 2 | ℓ¹ errors 1/5, 1/9; means 18/5, 34/9 against 4; errors 2/5, 2/9 | agrees with the Checks | C01 |
| Contract "Consume §1.49"; §5.1 induction | GL₄, κ(b)=2, M=D^××D^×; GL₂, κ(b)=1 | M*=GL₂×GL₂; basic (κ₁,κ₂) over [b] only (1,1), since (0,2) has slopes 0,0,1,1; D^×: only M=G, M*=GL₂ | §1.49 `1`–`4` cover M*, b_M, M≃(M*)_(b_M) and the L-group compatibility | none |
| §5.3 statement (code spans only) | M=G; a=0, 1 | M*=G*, b_M=b; both composites τ_G; values 0, 1 on each side | unchanged in content | none |
| Sentence added to gap:basic-invariant-comparison | T=G_m; quadratic norm-one T; unramified cubic norm-one T | G_m: H¹=0, torsion of ℤ is 0, image {0}⊂B(T)=ℤ; quadratic: ℤ/2, sign invisible; cubic: ℤ/3, x↦−x a different isomorphism | §1.47 `1`–`2` say what the sentence says; the remainder has content | none |
| §6.1 route with §1.49 | GL₂/D^×, diagonal torus of GL₂ | no Levi of D^× has it as M*: irrelevant, both sides 0 | agrees | none |
| Headline `weightPushforward_sum_abs_sub_uniform_le` (unchanged) | A₁, ℤ/2, m=1, 2; m=0; φ(α)=0 | 1/5≤1/4, 1/9≤1/8 for C=1/4; m=0: error 1 against C/0=0; φ=0: masses (1,0), error 1 for all m | m≥1 and surjectivity needed, both present | none |

- Previous review (same head): no findings to repair. Its C01 and N01 stand unrepaired, since the head is the same, and are C01 and N01 above; its question is kept.
- Source locators checked against the text, 11, all with the printed pages as cited: HKW22 Definition 3.2.2 and Remark 3.2.5, p. 14 (HKW22 line 631, line 649), Theorem C.1.1, p. 75 (line 3635); FU25 Lemma 4.2.7, pp. 24–25 (FU25 line 955), Lemma 3.1.2, p. 18 (line 719), Proposition 3.3.1, p. 21 (line 823); H26 Theorem 1.4(i), p. 3 (H26 line 114), §2.4, pp. 11–12 (line 521, line 566), Proposition 2.5, pp. 7–8 (line 338), Lemma 2.6, pp. 8–9 (line 368), Proposition 2.7, p. 9 (line 413).
- Seeded sample where it falls in changed or affected text: §§1.3, 1.6, 2.4, 2.5 and 5.1. The other sampled targets (§§0.2–0.5, 1.1, 1.2, 1.4, 1.5, 2.2, 4.3) are untouched and cite none of the changed sections.
- Cross-roadmap citations resolved: BunGAndNewtonStrata §§1.46, 1.47, 1.48, 1.49 at this head (`main` and #4628/#4629 number that layer up to §1.45 only, so no id collides); EndoscopicTransferAndUnitaryTraceComparison §1.2(a) (cup-product isomorphism) and §1.14(a) on `main`, whose conjugator convention δ′=x⁻¹δx is the one §1.47 converts.
- Record: 7 layers and all headings as at the merge base; no item and no Lean declaration removed. The two closed slugs no longer occur in the README. The folder's generated `STATUS.md` (not part of this change) still names gap:weight-fibre-classes in its frontier list, and the board plan still lists both closed slugs.
- Automatic checks: all passed (one note of form: the Lean file imports all of Mathlib). Dependency check output: `depcheck: 34 roadmaps, 164 edges, 0 problem(s)`. `lake env lean` on `Suggested.lean`: one warning, `declaration uses 'sorry'` (line 51); the file is unchanged, its one theorem keeps every binder, and it is not closed by one tactic (an existential constant with a bound for all m).
- Files outside the folder: the pull request changes 23 README files, all in the folders it names as its own.
- Description against the head: it says this roadmap keeps gap:basic-invariant-comparison, with §§1.46–1.47 covering all but the cup-product isomorphism and its sign, and that this README is also edited by #4856, the later of the two taking `main` in. Both hold: #4856 still carries the two closed slugs in this README.

Overlap check: read HeckeStacksAndLocalShtukas, IgusaVarietiesAndTorsionConcentration and EndoscopicTransferAndUnitaryTraceComparison (the third list is empty). The objects the change cites, the relative invariant inv[b], its weight fibres and the basic Levi lifts, have one owner, BunGAndNewtonStrata §§1.46–1.49 at this head; a search of `main` and the open heads finds inv[b] in no other roadmap than this one. #4856 edits this README too, and the description states the order.

Source independence: changed passages only; 7 passages compared with 3 sources (HKW22 Definition 3.2.2 and Remark 3.2.5; FU25 Lemma 4.2.7; H26 Theorem 1.4, §2.4, Proposition 2.5 and Lemma 2.6), none shared beyond forced terms (longest common run 4 words); largest share H26, 110 of 194 source mentions; no layer added, removed or reordered, so the contents were not compared.

Research link: The roadmap plans Hansen's theorem that the image of the Fargues–Scholze spectral map is very stable, with the inner-form map τ_G (H26, 2026), using the Hecke character formula of Hansen–Kaletha–Weinstein (HKW22, 2022), Fu's weight equidistribution (FU25) and Fargues–Scholze (FS24). Rests on the README's summary and H26 §1.

## Not verifiable

- Kot14 §1.3.3, cited by BunGAndNewtonStrata §1.47 (a supplier section with its own review): not among this roadmap's sources and not opened.
- Ownership against open pull requests was checked by search of their heads only; no checkout of #4856 or #4629 was read file by file.

## Source issues

- none

## For the human reviewers

- none
