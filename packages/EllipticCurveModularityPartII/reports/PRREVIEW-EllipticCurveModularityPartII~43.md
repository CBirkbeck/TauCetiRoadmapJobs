# Review of EllipticCurveModularityPartII (pull request #5277 at 6dc83a9)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of 0 changed lines since `5a55bde`, whose subject is the pull request's title and description. Every sentence of the description about this folder agrees with the head: the declaration on ModularCurvesPartII is closed by §6.4, the two PadicFamilies declarations are closed as on `main`, one docstring sentence of `Suggested.lean` changed, and the file counts (24 READMEs, eight Lean files) are right. No finding and no small correction; two format notes, both carried. Nothing is left for the human reviewers.

## N01 — §6.4 uses the connectedness criterion of ModularCurvesPartII §5.12 without listing it

The needs line of §6.4 (line 801) lists ModularCurvesPartII §§3.9, 5.15, 9.5 and 13.1–13.3, while the section's "geometrically connected over ℚ, since the determinant is surjective on their level subgroups" is the criterion of §5.12. Adding it would let an implementer find it. Carried from the previous three reviews.

## N02 — One contract sentence still speaks of a descent that §6.0e no longer performs

Line 1108 says that §6.0e identifies the weight-two specialization "with the Tate-module realization used for descent". §6.0e deduces finiteness from KatoEulerSystems §7.9 and runs no descent of its own; "used in KatoEulerSystems §7.9" would match. The sentence is as on `main`.

## Previous findings

The previous report had no finding and no small correction; its format notes:

- N01 — not repaired: the needs line of §6.4 (line 801) lists ModularCurvesPartII §3.9, §5.15, §9.5 and §§13.1–13.3, not §5.12; N01 above.
- N02 — not repaired: line 1108 still reads "identifies its weight-two specialization with the Tate-module realization used for descent"; N02 above.

## Verified sound

The folder did not change since `5a55bde`, so no statement changed. The row below is for §6.4, the statement the description describes for this folder.

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §6.4, operators `T_n` on the Jacobians of the mixed curves: `T_(ℓ^(k+1))=T_ℓT_(ℓ^k)−ℓT_(ℓ^(k−1))` for ℓ∤rp, `T_(ℓ^k)=(T_ℓ)^k` for ℓ∣r, no diamond factor | 11a1 at ℓ=2 and ℓ=11; r=1, p=3 with H̄ Borel and Nns; determinant on H′ | a₂=−2: a₄=(−2)²−2=2, the coefficient of q⁴; a₁₁=1: a₁₂₁=1; j-degree 48/12=4 (Borel), 48/16=3 (Nns); det onto 𝔽ₚ^× for Borel, Nsp, Nns (norm of 𝔽_(p²)); scalars lie in B₀(r) and in each H̄ | consistent; the recursion is the trivial-character one, as the description says |

The rows for the untouched statements stand as in the previous review, of `5a55bde`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.4 (line 799–801) | ModularCurvesPartII §3.9 | yes, "3.9 Level-H structures away from the level" | yes: level structures of the correspondence curves | read at this head; the pull request does not change ModularCurvesPartII |
| §6.4 | ModularCurvesPartII §5.15 | yes, "5.15 Level maps between coarse curves" | yes: finite surjective `X_{H′}→X_H` for open `H′⊂H`, degree `[±H:±H′]` | the forgetful leg α |
| §6.4 | ModularCurvesPartII §9.5 | yes, "9.5 The split Cartan normalizer quotient" | yes, as in the previous reviews | untouched use |
| §6.4 | ModularCurvesPartII §§13.1–13.3 | yes, "13.1 Modular Jacobians and norms", "13.2 Upper and lower Jacobian Hecke operators", "13.3 The geometric integral Hecke algebra" | yes: §13.1 gives the Jacobian of any smooth proper geometrically connected coarse quotient with `f^*`, `f_*`; §13.2 the lower convention | §13.3 is built on `J₁(N)`, §9.1 on `Γ₁(N;p)`: the description's reason for stating `T_n` here holds |

- Change since `5a55bde`: 0 lines in the folder. Against `main` the folder differs by 8 insertions and 6 deletions (§6.4 and its needs line, its contract, one scope clause, one docstring sentence); no heading, layer, item or declaration removed.
- Files changed outside the folder since `5a55bde`: ArithmeticKTheoryPartII, CompletedCohomologyAndLocalGlobalCompatibility, DeformationAndDerivedPatchingAlgebra and GL2ModularityLifting, all folders of this pull request; this README cites none of the four.
- Description against the head, 6 sentences about this folder checked: the closing of `gap:mixed-modular-jacobians` by §6.4 (pullback along §5.15, norm along the quotient by a subgroup of order ℓ, Jacobians of §13.1); the two PadicFamilies declarations closed on `main` through KatoEulerSystems §2.0 and §3a.4 (both cited at lines 649 and 1034); the docstring sentence of `Suggested.lean` (KatoEulerSystems §§0.0, 2.0, 3a.3–3a.4, 3.3, 7.9 and ModularIwasawaMainConjecturesPartII §8.7a); KatoEulerSystems' scope sentence on §6.0e ("in every coefficient degree and including CM forms", which §6.0e states at line 647); "README files (24) and eight Lean files" (24 and 8 in the change against `main`); 0 gap tokens in the README. The title describes the pull request as a whole and nothing in this folder contradicts it. The quoted description is cut inside "Notes for review"; what follows the cut was not checked.
- Library declarations opened: none; no Lean statement changed.
- Overlaps: #4629 conflicts with this pull request only in ComplexMultiplicationAndExplicitReciprocity; #5417 merges cleanly; SmoothRepresentationsOfLocalGroups §SR.5.4 is added by this pull request and by #4856, and the second to merge renumbers its addition and its citations. No cited id dropped.
- Dependency check: `depcheck: 29 roadmaps, 145 edges, 0 problem(s)`; no UPWARD or CYCLE line. The automatic checks all pass on this head (one note on the bare `import Mathlib`, not a remark).
- Elaboration of `Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else.

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and EllipticCurveModularity (the third list is empty); rank zero of `A_f(ℚ)`: the general theorem is owned by KatoEulerSystems §7.9, the case K = ℚ, χ = 1 with its sign and duality comparisons by this roadmap §6.0e, and KatoEulerSystems' scope says the same; Hecke operators on the Jacobians of the mixed curves: owner this roadmap §6.4; nothing else shared.

Source independence: changed passages only; the folder has no changed passage, so 0 passages compared with 0 sources; largest share Kato2004, as in the previous review; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2(2) and Corollary 14.3), used in Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek effective bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- The part of the description after the cut in the quoted text ("Notes for review" onwards): outside this check.
- Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

## Source issues

- none

## For the human reviewers

- none
