# Review of EllipticCurveModularityPartII (pull request #5277 at e68a414)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `6dc83a9`, whose subject is the pull request's title and description as they stand now. Every sentence of the description about this folder agrees with the head, and its counts hold (45 declarations closed, 35 new units in 16 suppliers, 8 consumers, 24 READMEs and eight Lean files). No finding and no small correction; two format notes, both carried. Nothing is left for the human reviewers.

## N01 — §6.4 uses the connectedness criterion of ModularCurvesPartII §5.12 without listing it

The needs line of §6.4 (line 801) lists ModularCurvesPartII §§3.9, 5.15, 9.5 and 13.1–13.3, while the section's "geometrically connected over ℚ, since the determinant is surjective on their level subgroups" is the criterion of §5.12 (the map `det` to `Spec O_H`, with `O_H = ℤ` when `det(H̄)` is everything). Adding §5.12 would let an implementer find it. Carried from the previous reviews.

## N02 — One contract sentence still speaks of a descent that §6.0e no longer performs

Line 1108 says that §6.0e identifies the weight-two specialization "with the Tate-module realization used for descent". §6.0e deduces finiteness from KatoEulerSystems §7.9 and runs no descent of its own; "used in KatoEulerSystems §7.9" would match. The sentence is as on `main`.

## Previous findings

The previous report had no finding and no small correction; its format notes:

- N01 — not repaired: the needs line of §6.4 (line 801) lists ModularCurvesPartII §3.9, §5.15, §9.5 and §§13.1–13.3, not §5.12; N01 above.
- N02 — not repaired: line 1108 still reads "identifies its weight-two specialization with the Tate-module realization used for descent"; N02 above.

## Verified sound

The folder did not change since `6dc83a9`, so no statement changed. The row below is for §6.4, the statement the description describes for this folder, with values computed afresh.

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §6.4, `T_ℓ=β_*α^*` on the Jacobians of the mixed curves; `T_(ℓ^(k+1))=T_ℓT_(ℓ^k)−ℓT_(ℓ^(k−1))` for ℓ∤rp, `T_(ℓ^k)=(T_ℓ)^k` for ℓ∣r; Chen's permutation identity | 11a1 at ℓ=3; 14a1 at ℓ=2; degree of α; p=2, 3 in the identity; r=2, p=3 j-degrees | a₃=−1: a₉=1−3=−2, the q⁹ coefficient; a₂=−1: a₄=1; deg α = ℓ+1 (ℓ∤r), ℓ (ℓ∣r); p=3: 6+1=3+4; p=2: 3+1=1+3; degrees 12, 18, 9 | consistent; trivial-character recursion, as the description says |

The rows for the untouched statements stand as in the previous review, of `6dc83a9`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.4 (lines 799–801) | ModularCurvesPartII §3.9 | yes, "3.9 Level-H structures away from the level" | yes: level structures of the correspondence curves | read at this head; the pull request does not change ModularCurvesPartII |
| §6.4 | ModularCurvesPartII §5.15 | yes, "5.15 Level maps between coarse curves" | yes: the forgetful leg α | unchanged since `6dc83a9` |
| §6.4 | ModularCurvesPartII §9.5 | yes, "9.5 The split Cartan normalizer quotient" | yes, as in the previous reviews | untouched use |
| §6.4 | ModularCurvesPartII §§13.1–13.3 | yes, "13.1 Modular Jacobians and norms", "13.2 Upper and lower Jacobian Hecke operators", "13.3 The geometric integral Hecke algebra" | yes: Jacobians with pullback and norm, the lower convention | §13.3 is on `J₁(N)`, §9.1 on `Γ₁(N;p)`, the prime-level correspondence on `X(p)`: the description's reason for stating `T_n` here holds |

- Change since `6dc83a9`: 0 lines in the folder. Against `main` (merge base `72435ad`) the folder differs by 8 insertions and 6 deletions (§6.4 and its needs line, its contract, one scope clause, one docstring sentence); no heading, layer, item or declaration removed.
- Files changed outside the folder since `6dc83a9`: a merge of `main` and a repair of AnticyclotomicLocalUnits (a folder of this pull request). Of the roadmaps this README cites, only ModularCurves and FiniteFlatGroupsAndIntegralPadicHodgeTheory changed, both through `main`; ModularCurves Layer 1 and FiniteFlatGroupsAndIntegralPadicHodgeTheory §R07.P3 are still there under their ids.
- Description against the head, 7 sentences about this folder checked: the declaration on ModularCurvesPartII closed (0 gap tokens and no "must provide" in the README); §6.4 defining `T_n` by pullback along §5.15 and norm along the quotient by a subgroup of order ℓ on the Jacobians of §13.1; the two PadicFamilies declarations closed on `main` through KatoEulerSystems §2.0 and §3a.4 (both sections exist, cited at lines 649, 661, 1034); the docstring sentence of `Suggested.lean` (KatoEulerSystems §§0.0, 2.0, 3a.3–3a.4, 3.3, 7.9; ModularIwasawaMainConjecturesPartII §8.7a; all seven headings found); KatoEulerSystems' added scope words "in every coefficient degree and including CM forms", which §6.0e states at line 647; "README files (24) and eight Lean files" (24 and 8 of 32 files changed against `main`); "no other declaration's statement changes" (0 declarations of this folder removed, added or restated).
- Description's counts recomputed: 25+2+1+17 = 45, the title's number; 17 = 3+1+2+1+10; the table of new units has 16 suppliers and 35 units; 8 consumer folders. The quoted description is cut inside the paragraph after the table of declarations that are not closed; what follows was not checked.
- Library declarations opened: none; no Lean statement changed. No seeded target lies in a changed passage.
- Overlaps: #4629 conflicts with this pull request only in ComplexMultiplicationAndExplicitReciprocity; #5417 merges cleanly; SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856, and the second to merge renumbers its addition and its citations. No cited id dropped.
- Dependency check: `depcheck: 27 roadmaps, 137 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass on this head (one note on the bare `import Mathlib`, not a remark).
- Elaboration of `Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else.

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and EllipticCurveModularity (the third list is empty); rank zero of `A_f(ℚ)`: the general theorem is owned by KatoEulerSystems §7.9, the case K = ℚ, χ = 1 with its sign and duality comparisons by this roadmap §6.0e, and KatoEulerSystems' scope says the same; Hecke operators on the Jacobians of the mixed curves: owner this roadmap §6.4; nothing else shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share Kato2004, as in the previous review; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2(2) and Corollary 14.3), used in Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek effective bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- The part of the description after the cut in the quoted text: outside this check.
- "The eight files build": only this folder's `Suggested.lean` was elaborated here; the other seven belong to the reviews of their folders.
- Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

## Source issues

- none

## For the human reviewers

- none
