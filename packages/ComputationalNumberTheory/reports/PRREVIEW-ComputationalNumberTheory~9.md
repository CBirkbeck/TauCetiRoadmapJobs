# Review of ComputationalNumberTheory (pull request #4811 at dbb3079)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `7d85c93`. The change deletes the header that declared `gap:local-two-quotient` under the HeightsRationalPointsAndObstructions contract. The bullet below it is now an ordinary supplier citation. HeightsRationalPointsAndObstructions §1.17 on `main` states both the p-adic formula and the real formula the bullet uses, and it comes earlier in the merge order. Its one-dimensional case agrees with EffectiveDiophantineMethods §3.1 and with the cardinality hypotheses of §3.19 here. No finding. There is one small correction, in untouched text, for a separate pull request. Nothing is left for a human to decide.

## C01 — Untouched text: the scope entry for HeightsRationalPointsAndObstructions says the doubling index is supplied over any local field, but §1.17 states it only over finite extensions of ℚ_p, ℝ and ℂ

Read literally, the entry makes the supplier cover equal-characteristic local fields too. The formula fails there: over a local field of characteristic 2, multiplication by two on an elliptic curve is inseparable and `E(F)/2E(F)` is infinite. HeightsRationalPointsAndObstructions §1.17 ("Local doubling indices", on `main`) is stated for finite `F/ℚ_p`, for ℝ and for ℂ. The contract under `## Exact supplier contracts` here (README line 2714) says the same, and §§3.18–3.20 use only ℚ_p and ℝ. In `README.md`, Scope and ownership, line 2363, "an abelian variety over a local field" would read "an abelian variety over a finite extension of ℚ_p or over ℝ". This text is untouched by the change, so the repair belongs in a separate pull request.

## Verified sound

Previous review (of the pull request that added this folder, at `a901968`): it raised no finding left open, so nothing needed repairing.

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| Contract bullet, §1.17 p-adic: `#(A(F)/2A(F)) = \|2\|_F^(−g)·#A(F)[2]` | `y²=x³−x` over ℚ₂, ℚ₃; `F/ℚ₂` of degree d; `g=0` | ℚ₂: 2·4=8, EffectiveDiophantineMethods §3.1 Check 8; ℚ₃: 1·4=4, Check 4; degree d: `#(O_F/2)^g=2^(dg)`; g=0: 1=1 | holds; equals §1.17 on main |
| Contract bullet, real: `#A(ℝ)[2]/2^g` | `A(ℝ)≅(ℝ/ℤ)^g×(ℤ/2)^k`; `y²=x³−x`; `y²=x³+1` | `2^(g+k)/2^g=2^k=#A/2A`; 4/2=2; 2/2=1 | holds |
| Contract proof step (snake sequence) | `U≅O_F^g` open of finite index, `C=A(F)/U` | `U[2]=0`, `#C[2]=#C/2C`, so `#A/2A=#U/2U·#A[2]=\|2\|^(−g)#A[2]` | holds |
| §3.19 `localImageSpan_eq_range_of_card_padic`, `hcard` against §1.17 at g=1, F=ℚ_p | p=2, p=3 | `if p=2 then 2 else 1` gives 2, 1; `\|2\|_p^(−1)` gives 2, 1 | agree |
| §3.19 `localImageSpan_eq_range_of_card_real`, `2·#H=1+r` | `y²=x³−√2x` (r=3), `y²=x³+1` (r=1) | 2·2=4=1+3; 2·1=2=1+1; §1.17 g=1: 4/2=2, 2/2=1 | agree |
| §3.19 Check (non-rational real model) | abscissae −1/2, 2; roots `0, ±2^(1/4)≈±1.189` | `f(−1/2)=√2/2−1/8≈0.582>0`; `f(2)=8−2√2≈5.17`; signs (+,−,−), (+,+,+) | Check true |
| §3.18 Non-example at ℚ₂ | `x=1/4` on `y²=x³−x` | `f=−15/64`, `v₂=−6` even, `−15≡1 (mod 8)`: square; `N₂=8>#H≤2` | true |
| Scope entry, line 2363 (C01) | `F=𝔽₂((t))`, E elliptic | `[2]` inseparable, `E(F)/2E(F)` infinite; §1.17 covers finite `F/ℚ_p`, ℝ, ℂ only | overstated (C01) |
| §1.9 strong-liar bound (seeded) | n=9, n=15 | liars {1,8}: 4·2=8≤8; {1,14}: 8≤14 | holds, tight at 9; Shoup Thm 10.3, p.309, Shoup line 12442 |
| §1.11 AKS parameter (seeded) | n=2, n=3 | n=2: r=2 (gcd 2); n=3: r=2 has order 1≤16, r=3 has gcd 3, so 3 | in [2,n]; condition equals Shoup Fig. 21.1, p.550, Shoup lines 21541–21555 |
| §2.23 roots in ℚ_p (seeded) | `X²−2` at 7 and at 2 | `3²≡2 (mod 7)`: two roots, 7 splits; Eisenstein at 2: no root, 2 ramifies | holds; MilneANT Prop. 8.2, p.136, MilneANT line 5929 |
| §3.10 weight 38, prime 79 (seeded) | dimension and bound | dim S₃₈=2 (38≡2 mod 12); coefficients to 2·79=158; gcd(37,80)=1 | matches BCG Cor. 3.2, p.518, BCG line 453 |

- Downstream use: §3.19 (`localImageSpan_eq_range_of_card_padic`), 6 clauses: elliptic W over ℚ_p in normal form → Mathlib `WeierstrassCurve.IsElliptic`, `WeierstrassCurve.IsCharNeTwoNF`; `W.M`, `μ` → Tau Ceti `WeierstrassCurve.Affine.M`, `WeierstrassCurve.Affine.μ`; H → `localImageSpan` (3.18); `ker μ = 2W` → Tau Ceti `WeierstrassCurve.Affine.ker_μ_eq`; `#W[2]=1+r` → Tau Ceti `WeierstrassCurve.Affine.card_ker_nsmul_two`; index of 2W → EffectiveDiophantineMethods §3.1 ← HeightsRationalPointsAndObstructions §1.17.
- Record: the README at the merge base and at this head have the same 6 layers and the same items. The change deletes only the gap header line and the blank line after it, so no item, layer id or statement is removed. `Suggested.lean` is unchanged.
- Library declarations opened at the pin (5): Tau Ceti `ker_μ_eq` (`TauCeti/AlgebraicGeometry/EllipticCurve/MordellWeil/XSubT.lean:1028`), `M` (same file, 346), `μ` (same file, 861), `card_ker_nsmul_two` (`MordellWeil/TwoTorsion.lean:57`), `mem_localCondition_iff` (`MordellWeil/LocalCondition.lean:222`); Mathlib `IsCharNeTwoNF` (`AlgebraicGeometry/EllipticCurve/NormalForms.lean:107`).
- Cross-roadmap citations resolved (3): HeightsRationalPointsAndObstructions §1.17, on `main` and unchanged at this head, states both formulas. EffectiveDiophantineMethods §3.1 at this head states the one-dimensional case and cites §1.17. Single owner: ArithmeticStatisticsPartVI, HyperellipticCurves and EffectiveDiophantineMethods also cite §1.17, and none restates it. Merge order: HeightsRationalPointsAndObstructions at line 153, this roadmap at line 291.
- Dependency check: `depcheck: 48 roadmaps, 184 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: exit 0, 27 `declaration uses sorry` warnings, nothing else. The worker's gate passed every check. Its one note, the bare `import Mathlib`, is a point of form and is never raised. No files changed outside the pull request's own folders.
- Overlaps: #4628 and #4629 also change this README, at the AlgebraicModularFormsAndSerreWeights R15.x citations (lines 1099, 1112 and others), away from lines 2712–2715, and they do not conflict with this head in this file. No id this README cites is dropped, and none of its own ids is dropped.
- The board's design plan for this roadmap still lists `gap:local-two-quotient`. The README at this head no longer declares it, because the supplier on `main` states the statement.

Overlap check: read EffectiveDiophantineMethods (main, and §§3.1, 3.30–3.31 at this head), EllipticLegendreCharacterInterfaces, ClassicalArithmeticCompletion (main, #2772, #4770), EffectiveClassNumbers (#4628, #4629) and AnalyticNumberTheoryPartI (#3027, and §1.10 at this head); the third list is empty. The object the change touches is the local doubling index, owned by HeightsRationalPointsAndObstructions §1.17; EffectiveDiophantineMethods §3.1 specialises it and this roadmap only cites it. The new units this pull request adds elsewhere (the `X₁(16)` and `X₁(18)` point lists, Linnik's theorem) state nothing that this roadmap states.

Source independence: changed passages only. The change adds no prose (2 deleted lines), so 0 changed passages were compared. For the four seeded targets checked (§§1.9, 1.11, 2.23, 3.10), the wording was compared with Shoup, MilneANT and BCG: no shared runs beyond the formulas. Largest share: Shoup, 13 of 93 linked locators. No layer was added, removed or reordered, so the comparison of contents stands as in the earlier full review.

Research link: §§3.10–3.11 state the level-one nonordinary pair (k, p) = (38, 79), and Layer 3 the companion eigensystems. Boxer, Calegari and Gee (2025), Corollary 3.2, use that pair to obtain a level-one cuspidal representation of GL₇₉ over ℚ. Layer 4 states the Gram-matrix tests of Chenevier and Taïbi (2020). Based on the README overview and on BCG, Corollary 3.2, read at its locator.

## Not verifiable

- Eleven seeded targets (0.13, 2.7, 2.8, 3.2, 4.5, 4.15, 4.17, 4.18, 4.26, 4.28, 4.33) lie in unchanged text that the change does not affect; their locators were not opened this round.
- Mattuck, Theorem 7, p.114 (in the contract bullet): the citation is settled as waived, so its text was not read.

## Source issues

- none

## For the human reviewers

- none
