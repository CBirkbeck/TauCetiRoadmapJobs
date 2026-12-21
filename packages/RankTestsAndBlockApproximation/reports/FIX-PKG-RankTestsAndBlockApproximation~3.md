# Repair report: FIX-PKG-RankTestsAndBlockApproximation~3

Review settled: `REV-PKG-RankTestsAndBlockApproximation~2`, with one finding, F01 (P2). The review's table of computed instances calls the same finding R01. It lists no small corrections or format notes. Only `packages/RankTestsAndBlockApproximation/README.md` changed, in one bullet of the Checks of 3.1. `Suggested.lean`, `metadata.toml`, `sources.toml`, `additions.json` and `design/plan.json` are unchanged.

## F01 (P2) — applied

The finding is right. In general, φ ∘ E_(x·c)(α) and E_c(α) ∘ φ differ by (u, v) ↦ ((x² − 1)·c_α(v), 0). Over 𝔽₃ with x = 2, x² − 1 = 0, so the old Check's "not a map E_(x·c) → E_c" was false there: (4, 0) = (1, 0).
Old: "*Direction of φ.* On one loop with U = V = k, …". New: "*Direction of φ.* Over k = ℚ, on one loop …", plus: "Over any field, φ is also a map E_(x·c) → E_c exactly when (x² − 1)·c_α = 0 for every arrow α. Over 𝔽₂ and 𝔽₃ every nonzero x has x² = 1, so there no choice of x tells the two directions apart."

The theorem 3.1(a), its route and the other two Checks of 3.1 hold over every field and are unchanged. The added sentence names 𝔽₂ and 𝔽₃, not characteristics 2 and 3, because 𝔽₄ already separates the two directions (x = ω gives x² − 1 = ω ≠ 0).

**Same pattern elsewhere.** I went through every Check and Examples paragraph for numeric witnesses that are true only over some fields, as Conventions leave k arbitrary. None needed a change:

- 1.5: the four-identity-block matrix has rank 2 and the all-ones 2 × 2 matrix rank 1 over every field. In the non-example, diag(1, 0) + diag(−1, 0) = 0 holds in characteristic 2 too (−1 = 1, 1 + 1 = 0). The ranks are 1, 1 and 2 in every characteristic.
- 2.3 (𝔽₄), 3.5 (an infinite field, 𝔽₂), 7.1 (𝔽₄) and 8.4 (ℝ, ℂ) already name their field.
- 4.2 (all-ones rank 1) and 4.3 (rank of 1_X = #X) hold over every field.
- 5.3 acts on maps of finite sets and over ℤ.
- 8.2 sums in ℤ.
- 4.1, 5.1–5.4, 6.1, 7.2, 8.6 and 8.7 are real arithmetic or dimension counts.

The Scope sentence "the scaling isomorphism E_(x·c) ≅ E_c" names only the isomorphism class, which is symmetric and correct. `Suggested.lean` does not state 3.1.

## Adversarial pass on the changed text

| Statement | Instances tried | Values computed | Result | Change |
| --- | --- | --- | --- | --- |
| 3.1 Check, forward direction (over ℚ) | One loop, U = V = ℚ, zero operators, c = 1, x = 2, input (0, 1) | φ(E_1(0,1)) = φ(1,0) = (2,0); E_2(φ(0,1)) = E_2(0,1) = (2,0) | Equal, so φ : E_1 → E_2 | Field stated |
| 3.1 Check, reverse direction (over ℚ) | Same instance | φ(E_2(0,1)) = φ(2,0) = (4,0); E_1(φ(0,1)) = E_1(0,1) = (1,0); 4 ≠ 1 in ℚ | φ is not a map E_2 → E_1 over ℚ | none |
| 3.1 Check, reverse direction (over 𝔽₃) | The review's instance | (4,0) = (1,0) in 𝔽₃ | The old Check without a field is false; the new one is scoped to ℚ | Restricted to ℚ |
| 3.1 Check, inverse map | ψ(u,v) = (u/2, v), over ℚ | ψ(E_2(0,1)) = ψ(2,0) = (1,0); E_1(ψ(0,1)) = E_1(0,1) = (1,0) | ψ : E_2 → E_1, as stated | none |
| New sentence: criterion (x² − 1)·c_α = 0 | General arrow: φ∘E_(xc)(α)(u,v) = (x·U_α u + x²·c_α v, V_α v), E_c(α)∘φ(u,v) = (x·U_α u + c_α v, V_α v) | The difference is ((x² − 1)·c_α v, 0) | Equal for all (u, v) exactly when (x² − 1)·c_α = 0 | Added |
| Criterion with U_α ≠ 0 | ℚ, U_α = 2, V_α = 0, c = 1, x = 5 | φ(E_5(u,v)) = (10u + 25v, 0); E_1(φ(u,v)) = (10u + v, 0); difference 24v = (25 − 1)v | Matches (x² − 1)·c | none |
| Criterion, x = −1 | ℚ, c = 1 | φ(E_(−1)(0,1)) = φ(−1,0) = (1,0) = E_1(φ(0,1)) = E_1(0,1) = (1,0) | x² = 1, both directions, as the criterion says | none |
| Criterion, c = 0 | Any x ≠ 0 | φ∘E_0 = (x·U u, V v) = E_0∘φ | Both directions, as (x² − 1)·0 = 0 | none |
| "Over 𝔽₂ and 𝔽₃ every nonzero x has x² = 1" | 𝔽₂: x = 1; 𝔽₃: x = 1, 2 | 1² = 1; 1² = 1, 2² = 4 = 1 | True | Added |
| Control: characteristic is not enough | 𝔽₄ = 𝔽₂[ω], ω² = ω + 1, x = ω, c = 1 | x² − 1 = ω + 1 + 1 = ω ≠ 0 | Directions differ over 𝔽₄, so the sentence names fields, not characteristics | none |
| 3.1 first Check (recomputed) | E_1 in the basis b₁ = (0,1), b₂ = (1,0), any field | E_1 b₁ = (1,0) = b₂, E_1 b₂ = (0,0) | J_2 e₁ = e₂, J_2 e₂ = 0 (1.2): agrees | none |
| 3.1 Non-example (recomputed) | J_2 and E_0 on k², any field | rank J_2 = 1, rank E_0 = 0 | (a) cannot extend to x = 0 | none |

## Checks

- **Elaboration.** I ran `lake env lean packages/RankTestsAndBlockApproximation/Suggested.lean` from the content checkout. It exited 0, with exactly ten `declaration uses 'sorry'` warnings (lines 222, 230, 365, 370, 376, 390, 434, 605, 619, 630) and no errors. No build was needed: the Tau Ceti imports already had object files.
- **Signature check.** I elaborated once a scratch copy of the file with `#check @name` for all 60 declarations. It exited 0 and printed 60 signatures, with the same ten warnings and no errors. The file is unchanged this round, so the elaborated types are those in the worker's signature list, which the review compared with the README. Nothing changed.
- **Dependency check** (`gate --depcheck … --movable`):

```text
depcheck: 60 roadmaps, 214 edges, 0 problem(s)
```

- **Section check** (`gate --sections`):

```text
sections: citations of roadmaps not on main read against the head of the open pull request that adds each: SpectralPointsOfPlacedTensors (#6836 at 811058e); ArithmeticTensorPricesPartII (#6991 at 571f6d5)
sections: 0 finding(s) against a47988c64e2e (CYCLE, UNRESOLVED and HELD, NO-NEEDS and UNSECTIONED (a roadmap new to main) block)
```

This round listed no gate failures.

## Citations and ownership

The changed section 3.1 gains no `*Needs:*` item and no supplier citation. Its only cross-roadmap mention is unchanged prose:

| section | cites | found | states what is used? | note |
| --- | --- | --- | --- | --- |
| 3.1 | QuiverRepresentations §1.1 | yes, on main (TauCetiRoadmap/RepresentationTheory/QuiverRepresentations, "1.1 Vertex spaces and elementary representations") | yes | Prose context only. The extension inputs are the pinned Tau Ceti declarations on the Needs line, for example `TauCeti.QuiverRep.arrowExtension` (ArrowExtension/Basic.lean), whose arrow map (n, m) ↦ (N_α n + c_α m, M_α m) is the convention used above |

The repair adds no carrier, construction or target, so ownership is as the review found it. The overlaps listing shows no open pull request that changes this roadmap and no dropped id.

## For the maintainer

- No names changed and no section was renumbered. No other roadmap is affected.
- The review's question for the human reviewers is about attribution: `Slot` and `Vault` are adapted from OAI26lib, which is Apache-2.0. It needs a human decision, and this round changes nothing for it.
- The review text contains no instructions aimed at the repairer.
