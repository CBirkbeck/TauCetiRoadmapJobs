# Review of ComputationalNumberTheory (pull request #4811 at e402987)

**Verdict:** accepted

**Summary.** Accepted: an incremental re-review in which the folder is unchanged since `efa4dca`, so this round reads the pull request's title and description against the folder's change. That change is the deletion of the header that declared `gap:local-two-quotient` above the HeightsRationalPointsAndObstructions contract; the description's account of it (one of the 17 declarations that become citations of sections `main` already had) agrees with this head, and its counts (78 declarations, 77 slugs, 27 suppliers, 28 consumers) agree with the diff. No finding; one small correction, carried from the previous review and in untouched text; nothing is left for a human to decide.

## C01 — Untouched text: the scope entry for HeightsRationalPointsAndObstructions says the doubling index is supplied over "a local field", but §1.17 states it only over finite extensions of ℚ_p, ℝ and ℂ

Read literally, the entry has the supplier cover equal-characteristic local fields, where the formula fails: over a local field of characteristic 2, multiplication by two on an elliptic curve is inseparable and `E(F)/2E(F)` is infinite. HeightsRationalPointsAndObstructions §1.17 ("Local doubling indices", on `main` and unchanged by this pull request) is stated for finite `F/ℚ_p`, ℝ and ℂ; the contract under `## Exact supplier contracts` here says the same, and §§3.18–3.20 use only ℚ_p and ℝ. In `README.md`, Scope and ownership, line 2363, "an abelian variety over a local field" would read "an abelian variety over a finite extension of ℚ_p or over ℝ". The change does not touch this sentence, so the repair can go in a separate pull request; it does not block.

## Previous findings

- The previous review (of `efa4dca`, accepted) had no finding (no R item).
- C01 — not repaired: "the index of multiplication by two on the points of an abelian variety over a local field" (Scope and ownership, line 2363, unchanged); written again above as C01.

## Verified sound

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| Exact supplier contracts, "From TauCetiRoadmap.HeightsRationalPointsAndObstructions" | HeightsRationalPointsAndObstructions §1.17 | yes, on `main` (README line 897, "Local doubling indices", names `card_quotient_two_padic`); the pull request does not change that folder | yes: p-adic formula for finite `F/ℚ_p`, real order `#A(ℝ)[2]/2^g` | supplier at line 153 of the merge order, this roadmap at line 291 |

| Statement | Instances tried | Values computed (each side) | Result | Change |
| --- | --- | --- | --- | --- |
| Contract bullet, §1.17 p-adic: `#(A(F)/2A(F)) = \|2\|_F^(−g)·#A(F)[2]` | `y²=x³−x` over ℚ₂, ℚ₃; unramified quadratic `F/ℚ₂`; g=0 | ℚ₂: 2·4=8; ℚ₃: 1·4=4; quadratic: `\|2\|_F=1/4`, 4·4=16; g=0: 1=1; supplier Checks: 8, 16, 1, 1 | holds; equals §1.17 on main | none |
| Contract bullet, real: `#A(ℝ)[2]/2^g` | `A(ℝ)≅(ℝ/ℤ)^g×(ℤ/2)^k`; `y²=x³−x`; `y²=x³+1` | `2^(g+k)/2^g=2^k=#A/2A`; 4/2=2; 2/2=1; supplier Check: 1 and 2 | holds | none |
| Scope entry, line 2363 (C01) | `F=𝔽₂((t))`, E elliptic | `[2]` inseparable, `E(F)/2E(F)` infinite; §1.17 covers finite `F/ℚ_p`, ℝ, ℂ only | overstated | C01 |
| §0.15 Rabin criterion (seeded) | `X²+X+1` over 𝔽₂; `X²+1` over 𝔽₅; `X−a` | 𝔽₂: `X⁴=(X+1)²=X`, `(X²−X)+f=1`; 𝔽₅: `X²⁵=X·(−1)¹²=X`, `X⁵=X·(X²)²=X` so gcd=f, `(X−2)(X−3)=X²+1`; linear: no prime divides 1 | accepted, rejected, accepted: Checks true; Shoup Exercise 20.2(a), p.524 (Shoup line 20535) | none |
| §§1.15–1.16 Pocklington (seeded) | n=17, F=8, a=3; n=9, F∈{4,8}; n=17, F=4 | 17: `3^16≡1`, `3^8≡−1`, `gcd(−2,17)=1`, 64>17, prime; 9: `a^8≡1` forces a≡±1, `gcd(a⁴−1,9)=9`, no witness; F=4: 16<17, criterion silent | holds | none |
| Description: "56 gap declarations become ordinary citations: 39 … and 17 …", "eight … four … five … two …; three more" | sums; tokens at the merge base absent at the head, per folder | 39+17=56; 56+8+4+5+2+3=78; diff: 85 token removals in 31 folders, 7 of them in the 3 RiemannHypothesisForDirichletLFunctions folders that only describe others' gaps, leaving 78 in 28 | agrees with the title and "28 consumer roadmaps" | none |

The rows for the untouched statements stand as in the previous review, of `efa4dca`.

- Pull request text: title and full description read against this head. This folder's change (2 deleted lines: the gap header and a blank line; 0 headings, 0 Lean declarations, 6 layers kept) is covered by the sentence on stale gaps; the "New sections" table has 27 rows, matching "27 supplier roadmaps"; no sentence is contradicted by this folder at this head, and no supplier is added or dropped here (HeightsRationalPointsAndObstructions was already the supplier named in the contract).
- Source locators checked against the text (1 this round): Shoup Exercise 20.2(a), printed p.524.
- Library declarations: none opened this round (no Lean statement changed); `Suggested.lean` is byte-identical to the head the previous review read.
- Cross-roadmap citations resolved (1): HeightsRationalPointsAndObstructions §1.17 on `main`.
- Dependency check: `depcheck: 28 roadmaps, 130 edges, 0 problem(s)`; no UPWARD or CYCLE line.
- Elaboration of `Suggested.lean` at the pins: 27 `declaration uses sorry` warnings, nothing else; no `set_option`, no sorry'd data. The automatic checks all passed; their one note (bare `import Mathlib`) is form and is not raised.
- Changes outside the folder: every other file the pull request changes lies in a roadmap folder that is its own; nothing outside `TauCetiRoadmap/`.
- Overlaps: the other open pull requests that overlap this one (#4628, #4629) conflict in other roadmaps' READMEs, not in this folder; no id this README cites is dropped, and this pull request drops none of this roadmap's ids.

Overlap check: read EffectiveDiophantineMethods, EllipticLegendreCharacterInterfaces, ClassicalArithmeticCompletion (the closest on `main`; the closest open ones are revisions of roadmaps already read or of AnalyticNumberTheoryPartI, and the third list is empty). The one object the change touches, the local doubling index, is owned by HeightsRationalPointsAndObstructions §1.17; EffectiveDiophantineMethods §3.1 specialises it and this roadmap only cites it; nothing else shared.

Source independence: changed passages only; the folder's change adds no prose (2 deleted lines against `main`, 0 lines since `efa4dca`), so 0 changed passages were compared. For the seeded locator opened (Shoup Exercise 20.2(a)) the README's §0.15 shares nothing with the source beyond the formula. No layer was added, removed or reordered, so the arrangement was not compared again.

Research link: §§3.10–3.11 state the level-one nonordinary pair (38, 79) that Boxer, Calegari and Gee (2025), Corollary 3.2, use to obtain a level-one cuspidal automorphic representation of GL₇₉ over ℚ; Layer 4 states evaluation tests after Chenevier and Taïbi (2020). Rests on the README overview and BCG Theorem B, read.

## Not verifiable

- The seeded targets other than 0.15, 1.15 and 1.16 (0.13, 1.13a, 1.19, 1.23, 1.28, 2.5, 2.6, 2.20, 2.21, 3.2, 3.7, 3.17) lie in untouched text that no change affects; their locators were not opened in this incremental round.
- Mattuck, Theorem 7, p.114 (in the contract bullet): settled as waived; its text was not read.
- Thery Theorem 6.2: the extraction shows the hypothesis as `F₁ > N` with the radical sign apparently lost (the proof uses `√N < F₁`); whether the printed statement has a misprint, as the README's "corrected Theorem 6.2" suggests, could not be decided from the extraction.
- The totals of the description for the other folders (which sections each consumer now cites) were checked only by count; each of those folders has a review of its own.

## Source issues

- none

## For the human reviewers

- none
