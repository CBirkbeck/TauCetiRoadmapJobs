# Review of EllipticCurveModularityPartII (pull request #5277 at e299e1e)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review of the 8 lines changed since `069e2a6`, and of the pull request's title and description against this head. The change closes the roadmap's last declared supplier gap by defining, in §6.4, the prime-to-p Hecke operators on the Jacobians of the mixed curves from ModularCurvesPartII §§3.9, 5.15 and 13.1–13.2; the definition, its convention and its recursion are correct, and every cited section states what is used. One small correction (the description's list of conflicting pull requests omits one that rewrites §6.0e another way) and two format notes, none blocking; nothing for the human reviewers.

## C01 — The description's paragraph on other open pull requests does not say that #5337 conflicts with this one in this README and closes the same two declarations of §6.0e by another route

A reader of "Other open pull requests that edit these READMEs" learns that #4628 and #4629 conflict in EllipticCurveModularityPartII, and nothing about #5337, which is named only in the generated merge-order list ("Also changed by"). The two heads do not merge: a trial merge of `7c3a59e` with this head conflicts in `TauCetiRoadmap/EllipticCurveModularityPartII/README.md` and `TauCetiRoadmap/KatoEulerSystems/README.md`. They also change the same target differently. This head replaces the two labelled-class declarations of §6.0e by KatoEulerSystems §§2.0, 4.1, 5.1 and 5.3 and keeps the descent argument and the ownership of the finiteness of `A_f(ℚ)` in §6.0e; #5337 replaces them by KatoEulerSystems §§0.0, 2.0 and 3a.3–3a.4 and deduces the finiteness from KatoEulerSystems §7.9.

A sentence in that paragraph would do, for example: "#5337 conflicts with this pull request in EllipticCurveModularityPartII and KatoEulerSystems; both replace the two labelled-class declarations of §6.0e, this one by KatoEulerSystems §§2.0, 4.1, 5.1 and 5.3 with the descent kept in §6.0e, #5337 by its §§3a.3–3a.4 and §7.9; whichever merges second is rebased on the first and keeps one owner for the finiteness of `A_f(ℚ)`."

## N01 — Part (1) of Kato's Theorem 12.5 is on p. 221 alone

Lines 661 and 1072 of the README still cite "Theorem 12.5(1), pp. 221–222"; "p. 221" would match KatoEulerSystems §§5.1 and 5.3. Untouched text, carried from the previous review.

## N02 — The new paragraph of §6.4 uses the connectedness criterion of ModularCurvesPartII §5.12 without listing it

"Geometrically connected over ℚ, since the determinant is surjective on their level subgroups" (line 793) is the criterion of ModularCurvesPartII §5.12, "The cyclotomic structure of `X_H`"; the needs line of §6.4 and the contract of the mixed curves list §§3.8–3.9, 5.2–5.3, 5.10–5.11 and 5.15 but not §5.12. Adding it to the needs line would let an implementer find it.

## Previous findings

The previous report had no finding; its remarks:

- C01 — repaired: "Target §6.4 (mixed-modular-jacobians), using ModularCurvesPartII §§3.9, 5.15 and 13.1–13.2" (line 1142); §6.4 defines `T_ℓ=β_*α^*` and `T_n`; the README holds no gap token.
- N01 — not repaired: "Theorem 12.5(1), pp. 221–222" at lines 661 and 1072; N01 above.

## Verified sound

| Statement | Instances | Values on each side | Result |
|---|---|---|---|
| §6.4, legs of the correspondence (line 793) | r=5, p=11: ℓ=2 and ℓ=5 | ℓ∤r: D any of ℓ+1=3 lines, D∩C=0 automatic. ℓ|r: D≠C[5], 5 lines; π(C)≅C cyclic of order 5. π iso on E[11] | well defined |
| Both curves geometrically connected | H̄ Borel, Nsp, Nns; p=2, 5; D added | det: B₀(r) onto (ℤ/r)^×; norm 𝔽₂₅^×→𝔽₅^× onto; Nsp∋diag(a,1); p=2 target trivial; stabiliser of (C,D) contains diag(a,1) | surjective in each case (§5.12) |
| `T_ℓ=β_*α^*` is the lower convention | ModularCurvesPartII §13.2 | §13.2: lower `π₂*π₁^*`, π₁ forgets, π₂ divides; cotangent action classical. §6.7 uses `a₁(T_n f)=a_n(f)` | agree; upper would give the transpose of U_ℓ at ℓ|r |
| Recursion and powers | level 11 newform: ℓ=2, k=1; ℓ=11 | a₂=−2, a₄=2=(−2)²−2·1; a₁₁=1, a₁₂₁=1=1² | match `T_4=T_2²−2`, `T_(ℓ^k)=T_ℓ^k` for ℓ|r |
| No diamond factor | p=5 Nns (order 48), Nsp (32), Borel; p=2 | scalars 𝔽₅^× lie in all three and in B₀(r); at p=2 the only scalar is I | ⟨ℓ⟩ acts trivially; factor is ℓ, not ℓ⟨ℓ⟩ |
| Jacobian of X_(H′) is §13.1's | genus zero: r=1, p=2, Nns=GL₂(𝔽₂) | curve is X(1), J=0, every T_n=0; §13.1 has the genus-zero branch | covered |

The rows for the untouched statements stand as in the previous review, of `069e2a6`.

| section | cites | found | states what is used? | note |
|---|---|---|---|---|
| §6.4 (lines 793, 795) | ModularCurvesPartII §3.9 | yes | yes: level-H structures as sections of the frame quotient for any open H, away from the level | used over ℚ |
| §6.4 | ModularCurvesPartII §5.15 | yes | yes: `f_{H′,H}:X_{H′}→X_H` finite surjective for open `H′⊂H` | forgetful leg α |
| §6.4 | ModularCurvesPartII §9.5 | yes | yes: `X₀(p²)/w_(p²)≃X_s⁺(p)` over ℚ, order-2 subgroup at p=2 | citation unchanged; level r enters through the fibre-product description of the mixed-curves contract |
| §6.4 | ModularCurvesPartII §13.1 | yes | yes: Jacobian of any smooth proper geometrically connected coarse quotient; pullback and norm for finite flat maps, `f_*f^*=[deg f]` | |
| §6.4 | ModularCurvesPartII §13.2 | yes | yes: lower convention `π₂*π₁^*`, classical on cotangent space | its correspondences are for `Γ₁(N)` level, hence the definition here |
| §6.4 | ModularCurvesPartII §13.3 | yes | yes: the integral Hecke algebra as image in `End(J)` | unchanged use |
| contract of §6.4 (line 1142) | ModularCurvesPartII §§3.9, 5.15, 13.1–13.2 | yes | yes, as above | |

- Sources: no locator added or changed; no seeded target lies in the changed passages. Hecke operators prime to p in Lemos (Lemos2017 lines 348–364) and Darmon–Merel (DarmonMerel2001 lines 596–605) read for the comparison of wording.
- Cross-roadmap citations resolved: 6 sections of ModularCurvesPartII (§§3.9, 5.15, 9.5, 13.1, 13.2, 13.3) opened on main, which this head matches for that folder; §§9.1, 9.9, 9.10, 9.13 and 5.12 read for the description's claim and N02.
- Dependency check: `depcheck: 35 roadmaps, 172 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Automatic checks: all passed; the note on a bare `import Mathlib` is form only.
- Elaboration of `Suggested.lean`: 17 `declaration uses sorry` warnings and nothing else; the file did not change since `069e2a6`.
- Outside the folder: only the pull request's own 22 other roadmap folders (26 files: 23 READMEs and 3 Lean files).
- Title and description against the head: 31 units in 15 suppliers (table rows sum to 31); 30 closures = 23 + 2 + 1 + 4; 8 consumer roadmaps; 23 READMEs and three Lean files; this roadmap's three closures (two on KatoEulerSystems §§2.0 and 5.3, one stated in §6.4), the one docstring sentence in its `Suggested.lean`, and the reason given for §6.4 (ModularCurvesPartII states Hecke correspondences at `Γ₁(N)` level in §§9.1, 9.9–9.10 and at full prime level in §9.13) agree with the head. No section, layer or declaration removed or renumbered; one contract heading renamed to name both suppliers. One omission: C01.
- Trial merges with the three open pull requests that change this README: `f5fdcf5`, `1a9bcd5` and `7c3a59e` each conflict in it; the description names the first two.

Overlap check: read EisensteinIdealAndRationalTorsion, ErdosProgressionPowers and EllipticCurveModularity (the third list is empty), and for the changed passage ModularCurvesPartII; Hecke operators on the Jacobians of the mixed Borel and Cartan-normalizer curves: owner this roadmap §6.4, built on ModularCurvesPartII §§13.1–13.2, which states them only for `Γ₁(N)`-type and full prime level; rank zero of `A_f(ℚ)`: owner this roadmap §6.0e at this head, which another open pull request would move (C01); nothing else shared.

Source independence: changed passages only, 1 passage (the definition of `T_n` in §6.4) compared with 2 sources (Lemos2017, DarmonMerel2001), none shared; largest share Kato2004, about 20 of some 85 locators by a pattern count; arrangement not compared (no layer added, removed or reordered).

Research link: §6.0e is the weight-two, K = ℚ case of Kato's finiteness theorem (Kato 2004, Theorem 14.2(2)), used in Darmon–Merel's winding-quotient argument (DarmonMerel2001, Proposition 7.1); the roadmap serves the Kraus and Bennett–Siksek effective bounds and the Mazur, Lemos and Bilu–Parent–Rebolledo rational-point theorems. Rests on the README and Kato2004.

## Not verifiable

- None in the changed passages; Kenku1982 (uncertified) is cited only in untouched §§5.0b and 5.2.

## Source issues

- none

## For the human reviewers

- none
