# Review of ComputationalNumberTheory (pull request #4811 at efa4dca)

**Verdict:** accepted

**Summary.** A review of the change against `main`: 2 changed lines since `7d85c93`. The change deletes the header that declared `gap:local-two-quotient` above the HeightsRationalPointsAndObstructions contract, so the bullet below it is now an ordinary supplier citation; §1.17 of that roadmap on `main` states both the p-adic and the real formula the bullet uses, it is earlier in the merge order, and its one-dimensional case agrees with the cardinality hypotheses of §3.19 here. The folder is unchanged since the head the previous review read, and that review left no finding to repair. No finding; one small correction, in untouched text, for a separate pull request; nothing is left for a human to decide.

## C01 — Untouched text: the scope entry for HeightsRationalPointsAndObstructions says the doubling index is supplied over "a local field", but §1.17 states it only over finite extensions of ℚ_p, ℝ and ℂ

Read literally, the entry has the supplier cover equal-characteristic local fields, where the formula fails: over a local field of characteristic 2, multiplication by two on an elliptic curve is inseparable and `E(F)/2E(F)` is infinite. HeightsRationalPointsAndObstructions §1.17 ("Local doubling indices", on `main`) is stated for finite `F/ℚ_p`, ℝ and ℂ; the contract under `## Exact supplier contracts` here (README line 2714) says the same, and §§3.18–3.20 use only ℚ_p and ℝ. In `README.md`, Scope and ownership, line 2363, "an abelian variety over a local field" would read "an abelian variety over a finite extension of ℚ_p or over ℝ". The change does not touch or affect this sentence, so the repair belongs in a separate pull request.

## Verified sound

Previous review (at `dbb3079`, accepted): no finding, so nothing to repair; its one small correction (untouched text) is C01 again, the sentence being unchanged: "the index of multiplication by two on the points of an abelian variety over a local field".

| Statement | Instances tried | Values computed (each side) | Result |
| --- | --- | --- | --- |
| Contract bullet, §1.17 p-adic: `#(A(F)/2A(F)) = \|2\|_F^(−g)·#A(F)[2]` | `y²=x³−x` over ℚ₂, ℚ₃; unramified quadratic `F/ℚ₂`; `g=0` | ℚ₂: 2·4=8; ℚ₃: 1·4=4; quadratic: `\|2\|_F=1/4`, 4·4=16; g=0: 1=1; supplier's Checks give 8, 16, 1, 1 | holds; equals §1.17 on main |
| Contract bullet, real: `#A(ℝ)[2]/2^g` | `A(ℝ)≅(ℝ/ℤ)^g×(ℤ/2)^k`; `y²=x³−x`; `y²=x³+1` | `2^(g+k)/2^g=2^k=#A/2A`; 4/2=2; 2/2=1; supplier Check: 1 and 2 components give 1, 2 | holds |
| Contract proof step (snake sequence) | `U≅O_F^g` open of finite index, `C=A(F)/U` finite | `U[2]=0`, `#C[2]=#C/2C`, `#U/2U=\|2\|_F^(−g)`, so `#A/2A=\|2\|^(−g)·#A[2]` | holds |
| §3.19 p-adic size hypothesis `#H=(1+r)·(if p=2 then 2 else 1)` against §1.17 at g=1 | p=2, p=3, r=3 | README: 4·2=8, 4·1=4; §1.17: `\|2\|_p^(−1)·4` = 8, 4 | agree |
| §3.19 real size hypothesis `2·#H=1+r` | `y²=x³−√2x` (r=3), `y²=x³+1` (r=1) | 2·2=4=1+3; 2·1=2=1+1; §1.17 g=1: 4/2=2, 2/2=1 | agree |
| §3.19 Check (non-rational real model) | abscissae −1/2, 2; roots `0, ±2^(1/4)≈±1.189` | `f(−1/2)=√2/2−1/8≈0.582>0`; `f(2)=8−2√2≈5.17`; signs (+,−,−), (+,+,+) | Check true |
| Scope entry, line 2363 (C01) | `F=𝔽₂((t))`, E elliptic | `[2]` inseparable, `E(F)/2E(F)` infinite; §1.17 covers finite `F/ℚ_p`, ℝ, ℂ only | overstated (C01) |
| §1.10 Miller–Rabin rounds (seeded) | n=9, k=1, 2 | liars {1,8}: 4·2=8≤8; 4²·2²=64≤8²=64 | holds, tight; Shoup Thm 10.3, Shoup line 12442 |
| §1.15–1.16 Pocklington (seeded) | n=17, F=8, a=3; n=9, F=8 | 17: `3^16≡1`, `gcd(3^8−1,17)=gcd(−2,17)=1`, 64>17, prime; 9: `a^8≡1` forces a≡±1, `gcd(a^4−1,9)=9`: no witness | holds; Thery Thms 6.1, 6.2, Thery lines 248–275 |
| §3.10 weight 38, prime 79 (seeded) | dimension, bound | dim S₃₈=2 (38≡2 mod 12, ⌊38/12⌋=3, minus 1); 2·79=158; gcd(37,80)=1 | consistent with BCG Thm B / Cor. 3.2 (n=79), BCG line 64 |

- Downstream use: §3.19 (`localImageSpan_eq_range_of_card_padic`), 6 clauses: elliptic W over ℚ_p with a₁=a₃=0 → Mathlib `WeierstrassCurve.IsElliptic`, `WeierstrassCurve.IsCharNeTwoNF`; `μ` → Tau Ceti `WeierstrassCurve.Affine.μ`; H → local image presentation (3.18); `ker μ = 2W` → Tau Ceti `WeierstrassCurve.Affine.ker_μ_eq`; `#W[2]=1+r` → Tau Ceti `WeierstrassCurve.Affine.card_ker_nsmul_two`; index of 2W → EffectiveDiophantineMethods §3.1 ← HeightsRationalPointsAndObstructions §1.17.
- Record: the README at the merge base and at this head have the same 6 layers, headings and items; the change deletes only the gap header line and the blank line after it. `Suggested.lean` is unchanged (0 declarations removed, added or restated).
- Source locators checked against the text (3): Shoup Theorem 10.3; Thery Theorems 6.1 and 6.2; BCG Theorem B / Corollary 3.2.
- Cross-roadmap citations resolved (2): HeightsRationalPointsAndObstructions §1.17 on `main` (identical at this head) states the p-adic, real and complex indices; EffectiveDiophantineMethods §3.1 is cited by §3.19 for the one-dimensional case. Merge order: HeightsRationalPointsAndObstructions at line 153, this roadmap at line 291.
- Dependency check: `depcheck: 48 roadmaps, 184 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: 27 `declaration uses sorry` warnings, nothing else; no `set_option`, no sorry'd data. The automatic checks all passed; their one note (bare `import Mathlib`) is form and is not raised.
- Pull request text: the description's "47 gap declarations become ordinary citations … 15 of sections that `main` already had" covers this folder's change (§1.17 is on `main`); no sentence is contradicted by this head. The other files the pull request changes all lie in folders that are its own; nothing else changed.
- The other open pull requests that overlap this one (#4628, #4629) conflict in other roadmaps' READMEs, not in this folder; no id this README cites is dropped and it drops none. The board's design plan still lists `gap:local-two-quotient`; the README no longer declares it because the supplier on `main` states it.

Overlap check: read EffectiveDiophantineMethods, EllipticLegendreCharacterInterfaces, ClassicalArithmeticCompletion (scope sections on `main`); the third list is empty. The one object the change touches, the local doubling index, is owned by HeightsRationalPointsAndObstructions §1.17; EffectiveDiophantineMethods §3.1 specialises it and this roadmap only cites it; nothing else shared.

Source independence: changed passages only; the change adds no prose (2 deleted lines), so 0 changed passages were compared. For the three seeded locators opened (Shoup, Thery, BCG) the README's wording at §§1.10, 1.15–1.16, 3.10 shares nothing with the sources beyond formulas. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: §§3.10–3.11 state the level-one nonordinary pair (38, 79) that Boxer, Calegari and Gee (2025), Corollary 3.2, use to obtain a level-one cuspidal automorphic representation of GL₇₉ over ℚ; Layer 4 states evaluation tests after Chenevier and Taïbi (2020). Rests on the README overview and BCG Theorem B, read.

## Not verifiable

- The seeded targets other than 1.10, 1.15, 1.16 and 3.10 (1.4, 1.5, 1.21, 1.23, 2.1, 3.3a, 3.7, 3.17, 3.20, 4.9, 4.17) lie in untouched text the change does not affect; their locators were not opened this round.
- Mattuck, Theorem 7, p.114 (in the contract bullet): settled as waived; its text was not read.
- Thery Theorem 6.2: the extraction shows the hypothesis as `F₁ > N` with the radical sign apparently lost (the proof uses `√N < F₁`); whether the printed statement has a misprint, which the README's "corrected Theorem 6.2" suggests, could not be decided from the extraction.

## Source issues

- none

## For the human reviewers

- none
